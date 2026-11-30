import csv
import tempfile
import unittest
from pathlib import Path

from scripts.evidence_manifest import build_manifest


class EvidenceManifestTests(unittest.TestCase):
    def test_manifest_hash_and_metadata(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp) / "evidence"
            root.mkdir()
            sample = root / "sample.txt"
            sample.write_text("synthetic evidence", encoding="utf-8")

            output = Path(temp) / "manifest.csv"
            count = build_manifest(root, output)

            self.assertEqual(count, 1)

            with output.open(newline="", encoding="utf-8") as handle:
                rows = list(csv.DictReader(handle))

            self.assertEqual(len(rows), 1)
            self.assertEqual(rows[0]["relative_path"], "sample.txt")
            self.assertEqual(rows[0]["size_bytes"], str(len("synthetic evidence")))
            self.assertEqual(len(rows[0]["sha256"]), 64)
            self.assertTrue(rows[0]["modified_utc"])

    def test_empty_directory(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp) / "empty"
            root.mkdir()
            output = Path(temp) / "empty.csv"

            count = build_manifest(root, output)

            self.assertEqual(count, 0)
            with output.open(newline="", encoding="utf-8") as handle:
                rows = list(csv.DictReader(handle))
            self.assertEqual(rows, [])


if __name__ == "__main__":
    unittest.main()
