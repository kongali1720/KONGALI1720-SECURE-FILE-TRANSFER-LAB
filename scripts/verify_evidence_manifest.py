#!/usr/bin/env python3
"""Verify evidence files against a SHA-256 manifest."""

import argparse
import hashlib
import json
import sys
from pathlib import Path

PATH_KEYS = {"file", "path", "filename", "file_path", "relative_path"}
HASH_KEYS = {"sha256", "sha_256", "hash", "checksum"}


def sha256_file(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def extract_entries(data):
    """Extract file/hash records from common JSON manifest structures."""
    found = []

    def walk(obj):
        if isinstance(obj, dict):
            path_value = next(
                (obj[k] for k in PATH_KEYS if isinstance(obj.get(k), str)),
                None,
            )
            hash_value = next(
                (obj[k] for k in HASH_KEYS if isinstance(obj.get(k), str)),
                None,
            )

            if path_value and hash_value and len(hash_value) == 64:
                found.append((path_value, hash_value.lower()))

            for value in obj.values():
                if isinstance(value, (dict, list)):
                    walk(value)

        elif isinstance(obj, list):
            for item in obj:
                walk(item)

    walk(data)

    # Remove duplicate records while preserving order.
    return list(dict.fromkeys(found))


def verify(manifest_path, root):
    manifest_path = manifest_path.resolve()
    root = root.resolve()

    try:
        data = json.loads(manifest_path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"ERROR: Cannot read manifest: {exc}")
        return 2

    entries = extract_entries(data)
    if not entries:
        print("ERROR: No recognized file/SHA-256 entries found.")
        print("Supported entry fields: file/path/filename + sha256/hash/checksum")
        return 2

    expected = {}
    for rel_path, digest in entries:
        target = (root / rel_path).resolve()

        # Reject manifest entries escaping the evidence root.
        if target != root and root not in target.parents:
            print(f"[REJECTED] Path outside root: {rel_path}")
            return 2

        expected[rel_path] = digest

    passed = modified = missing = 0

    print("=== EVIDENCE INTEGRITY VERIFICATION ===")
    print(f"Manifest : {manifest_path}")
    print(f"Root    : {root}")
    print(f"Entries : {len(expected)}")
    print()

    for rel_path, expected_hash in sorted(expected.items()):
        target = root / rel_path

        if not target.is_file():
            print(f"[MISSING]   {rel_path}")
            missing += 1
            continue

        actual_hash = sha256_file(target)

        if actual_hash == expected_hash:
            print(f"[PASS]      {rel_path}")
            passed += 1
        else:
            print(f"[MODIFIED]  {rel_path}")
            print(f"  expected: {expected_hash}")
            print(f"  actual  : {actual_hash}")
            modified += 1

    unexpected = []
    for item in root.rglob("*"):
        if not item.is_file():
            continue
        if ".git" in item.parts:
            continue
        if item.resolve() == manifest_path:
            continue

        rel = item.relative_to(root).as_posix()
        if rel not in expected:
            unexpected.append(rel)

    for rel in sorted(unexpected):
        print(f"[UNEXPECTED] {rel}")

    print()
    print("=== SUMMARY ===")
    print(f"Verified   : {passed}")
    print(f"Modified   : {modified}")
    print(f"Missing   : {missing}")
    print(f"Unexpected : {len(unexpected)}")

    clean = modified == 0 and missing == 0 and len(unexpected) == 0
    print(f"RESULT     : {'PASS' if clean else 'FAIL'}")

    return 0 if clean else 1


def main():
    parser = argparse.ArgumentParser(
        description="Verify files against a SHA-256 evidence manifest."
    )
    parser.add_argument("--manifest", required=True, help="Manifest JSON file")
    parser.add_argument("--root", default=None, help="Evidence root directory")
    args = parser.parse_args()

    manifest = Path(args.manifest)
    root = Path(args.root) if args.root else manifest.parent

    return verify(manifest, root)


if __name__ == "__main__":
    sys.exit(main())
