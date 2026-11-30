#!/usr/bin/env python3

import argparse
import csv
import hashlib
from datetime import datetime, timezone
from pathlib import Path


def sha256_file(path):
    digest = hashlib.sha256()

    with Path(path).open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)

    return digest.hexdigest()


def build_manifest(root, output):
    root = Path(root).resolve()
    output = Path(output).resolve()

    files = sorted(
        path for path in root.rglob("*")
        if path.is_file() and path.resolve() != output
    )

    output.parent.mkdir(parents=True, exist_ok=True)

    with output.open("w", newline="", encoding="utf-8") as csvfile:
        writer = csv.writer(csvfile)

        writer.writerow([
            "relative_path",
            "size_bytes",
            "modified_utc",
            "sha256",
        ])

        for path in files:
            stat = path.stat()

            modified = datetime.fromtimestamp(
                stat.st_mtime,
                timezone.utc
            ).isoformat()

            writer.writerow([
                path.relative_to(root).as_posix(),
                stat.st_size,
                modified,
                sha256_file(path),
            ])

    return len(files)


def main():
    parser = argparse.ArgumentParser(
        description="Generate SHA-256 evidence manifest"
    )

    parser.add_argument(
        "directory",
        help="Evidence directory to scan"
    )

    parser.add_argument(
        "-o",
        "--output",
        default="evidence-manifest.csv",
        help="Output CSV file"
    )

    args = parser.parse_args()

    count = build_manifest(
        args.directory,
        args.output
    )

    print(f"Manifest created: {args.output}")
    print(f"Files inventoried: {count}")


if __name__ == "__main__":
    main()
