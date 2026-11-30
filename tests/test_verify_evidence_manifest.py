import hashlib
import json
import tempfile
import unittest
from pathlib import Path

from scripts.verify_evidence_manifest import verify


class EvidenceVerifierTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = Path(self.tmp.name)
        self.evidence = self.root / "evidence"
        self.evidence.mkdir()
        self.file = self.evidence / "sample.txt"
        self.file.write_text("original evidence", encoding="utf-8")
        self.manifest = self.evidence / "manifest.json"
        self.write_manifest()

    def tearDown(self):
        self.tmp.cleanup()

    def write_manifest(self):
        digest = hashlib.sha256(
            self.file.read_bytes()
        ).hexdigest()
        self.manifest.write_text(
            json.dumps({"files": [{"path": "sample.txt", "sha256": digest}]}),
            encoding="utf-8",
        )

    def test_valid_file_passes(self):
        self.assertEqual(verify(self.manifest, self.evidence), 0)

    def test_modified_file_fails(self):
        self.file.write_text("tampered evidence", encoding="utf-8")
        self.assertEqual(verify(self.manifest, self.evidence), 1)

    def test_missing_file_fails(self):
        self.file.unlink()
        self.assertEqual(verify(self.manifest, self.evidence), 1)

    def test_unexpected_file_fails(self):
        (self.evidence / "new.txt").write_text("unexpected", encoding="utf-8")
        self.assertEqual(verify(self.manifest, self.evidence), 1)


if __name__ == "__main__":
    unittest.main()
