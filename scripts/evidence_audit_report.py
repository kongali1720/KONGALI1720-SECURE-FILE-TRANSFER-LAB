#!/usr/bin/env python3
"""Generate JSON and offline HTML reports from SHA-256 evidence manifests."""

import argparse
import hashlib
import html
import json
from datetime import datetime, timezone
from pathlib import Path

PATH_KEYS = ("file", "path", "filename", "file_path", "relative_path")
HASH_KEYS = ("sha256", "sha_256", "hash", "checksum")


def sha256_file(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def extract_entries(data):
    entries = []

    def walk(obj):
        if isinstance(obj, dict):
            path = next(
                (obj[k] for k in PATH_KEYS if isinstance(obj.get(k), str)),
                None,
            )
            digest = next(
                (obj[k] for k in HASH_KEYS if isinstance(obj.get(k), str)),
                None,
            )

            if path and digest and len(digest) == 64:
                entries.append({"path": path, "sha256": digest.lower()})

            for value in obj.values():
                if isinstance(value, (dict, list)):
                    walk(value)

        elif isinstance(obj, list):
            for value in obj:
                walk(value)

    walk(data)

    unique = {}
    for entry in entries:
        unique[entry["path"]] = entry["sha256"]

    return [{"path": p, "sha256": h} for p, h in unique.items()]


def audit(manifest, root, report_dir):
    manifest = manifest.resolve()
    root = root.resolve()
    report_dir = report_dir.resolve()

    data = json.loads(manifest.read_text(encoding="utf-8"))
    entries = extract_entries(data)

    if not entries:
        raise ValueError("No recognizable file/SHA-256 entries in manifest")

    results = []
    expected_paths = set()

    for entry in entries:
        rel = entry["path"]
        target = (root / rel).resolve()

        if target != root and root not in target.parents:
            raise ValueError(f"Path escapes evidence root: {rel}")

        expected_paths.add(rel)

        if not target.is_file():
            status = "MISSING"
            actual = None
        else:
            actual = sha256_file(target)
            status = "VERIFIED" if actual == entry["sha256"] else "MODIFIED"

        results.append({
            "path": rel,
            "expected_sha256": entry["sha256"],
            "actual_sha256": actual,
            "status": status,
        })

    unexpected = []
    for item in root.rglob("*"):
        if not item.is_file():
            continue

        resolved = item.resolve()

        if resolved == manifest:
            continue
        if report_dir == resolved or report_dir in resolved.parents:
            continue
        if root not in resolved.parents and resolved != root:
            continue

        rel = item.relative_to(root).as_posix()
        if rel not in expected_paths:
            unexpected.append(rel)

    unexpected.sort()

    counts = {
        "verified": sum(r["status"] == "VERIFIED" for r in results),
        "modified": sum(r["status"] == "MODIFIED" for r in results),
        "missing": sum(r["status"] == "MISSING" for r in results),
        "unexpected": len(unexpected),
        "total": len(results),
    }

    passed = (
        counts["modified"] == 0
        and counts["missing"] == 0
        and counts["unexpected"] == 0
    )

    return {
        "generated_utc": datetime.now(timezone.utc).isoformat(),
        "manifest": str(manifest),
        "evidence_root": str(root),
        "result": "PASS" if passed else "FAIL",
        "counts": counts,
        "files": results,
        "unexpected_files": unexpected,
    }


def render_html(report):
    counts = report["counts"]
    rows = []

    for item in report["files"]:
        rows.append(
            "<tr>"
            f"<td>{html.escape(item['path'])}</td>"
            f"<td>{html.escape(item['status'])}</td>"
            f"<td><code>{html.escape(item['expected_sha256'])}</code></td>"
            f"<td><code>{html.escape(item['actual_sha256'] or '-')}</code></td>"
            "</tr>"
        )

    unexpected_rows = [
        f"<li>{html.escape(path)}</li>"
        for path in report["unexpected_files"]
    ]

    status = report["result"]
    color = "#16803c" if status == "PASS" else "#c62828"

    return f"""<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Evidence Audit Report</title>
<style>
body{{font-family:system-ui,sans-serif;background:#101418;color:#e7ecef;
margin:0;padding:24px}}
main{{max-width:1200px;margin:auto}}
h1{{margin-bottom:8px}}
.status{{padding:14px;border-radius:10px;background:{color};color:white;
font-size:1.3rem;font-weight:bold}}
.cards{{display:flex;flex-wrap:wrap;gap:12px;margin:20px 0}}
.card{{background:#1b2226;padding:16px;border-radius:10px;min-width:130px}}
.card strong{{font-size:1.6rem;display:block}}
table{{border-collapse:collapse;width:100%;margin-top:20px;background:#1b2226}}
th,td{{padding:10px;border-bottom:1px solid #333;text-align:left;
vertical-align:top;overflow-wrap:anywhere}}
th{{background:#222b30}}
code{{font-size:.82rem;overflow-wrap:anywhere}}
small{{color:#aab5bd}}
</style>
</head>
<body>
<main>
<h1>Evidence Audit Report</h1>
<div class="status">RESULT: {status}</div>
<p><small>Generated UTC: {html.escape(report['generated_utc'])}</small></p>
<p><small>Manifest: {html.escape(report['manifest'])}</small></p>
<p><small>Evidence root: {html.escape(report['evidence_root'])}</small></p>

<div class="cards">
<div class="card"><strong>{counts['total']}</strong>Total</div>
<div class="card"><strong>{counts['verified']}</strong>Verified</div>
<div class="card"><strong>{counts['modified']}</strong>Modified</div>
<div class="card"><strong>{counts['missing']}</strong>Missing</div>
<div class="card"><strong>{counts['unexpected']}</strong>Unexpected</div>
</div>

<h2>Evidence Files</h2>
<table>
<thead><tr><th>File</th><th>Status</th><th>Expected SHA-256</th>
<th>Actual SHA-256</th></tr></thead>
<tbody>{''.join(rows)}</tbody>
</table>

<h2>Unexpected Files</h2>
<ul>{''.join(unexpected_rows) or '<li>None</li>'}</ul>
</main>
</body>
</html>
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", required=True)
    parser.add_argument("--root", default=None)
    parser.add_argument("--output-dir", default="audit-report")
    args = parser.parse_args()

    manifest = Path(args.manifest)
    root = Path(args.root) if args.root else manifest.parent
    output_dir = Path(args.output_dir)

    report = audit(manifest, root, output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    json_path = output_dir / "evidence-audit.json"
    html_path = output_dir / "evidence-audit.html"

    json_path.write_text(
        json.dumps(report, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    html_path.write_text(render_html(report), encoding="utf-8")

    print(f"Result: {report['result']}")
    print(f"Verified: {report['counts']['verified']}")
    print(f"Modified: {report['counts']['modified']}")
    print(f"Missing: {report['counts']['missing']}")
    print(f"Unexpected: {report['counts']['unexpected']}")
    print(f"JSON: {json_path}")
    print(f"HTML: {html_path}")


if __name__ == "__main__":
    main()
