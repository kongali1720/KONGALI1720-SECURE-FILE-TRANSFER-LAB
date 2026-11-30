import hashlib
import json
import tempfile
import unittest
from pathlib import Path

from scripts.evidence_audit_report import audit, render_html


class EvidenceAuditTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.base = Path(self.temp.name)
        self.root = self.base / "evidence"
        self.root.mkdir()
        self.output = self.base / "reports"
        self.file = self.root / "sample.txt"
        self.file.write_text("original evidence", encoding="utf-8")
        self.manifest = self.root / "manifest.json"
        self.write_manifest()

    def tearDown(self):
        self.temp.cleanup()

    def write_manifest(self):
        digest = hashlib.sha256(self.file.read_bytes()).hexdigest()
        self.manifest.write_text(
            json.dumps({
                "files": [{"path": "sample.txt", "sha256": digest}]
            }),
            encoding="utf-8",
        )

    def test_clean_audit_passes(self):
        report = audit(self.manifest, self.root, self.output)
        self.assertEqual(report["result"], "PASS")
        self.assertEqual(report["counts"]["verified"], 1)

    def test_modified_file_fails(self):
        self.file.write_text("tampered", encoding="utf-8")
        report = audit(self.manifest, self.root, self.output)
        self.assertEqual(report["result"], "FAIL")
        self.assertEqual(report["counts"]["modified"], 1)

    def test_missing_file_fails(self):
        self.file.unlink()
        report = audit(self.manifest, self.root, self.output)
        self.assertEqual(report["result"], "FAIL")
        self.assertEqual(report["counts"]["missing"], 1)

    def test_unexpected_file_fails(self):
        (self.root / "extra.txt").write_text("extra", encoding="utf-8")
        report = audit(self.manifest, self.root, self.output)
        self.assertEqual(report["result"], "FAIL")
        self.assertEqual(report["counts"]["unexpected"], 1)

    def test_html_report_contains_summary(self):
        report = audit(self.manifest, self.root, self.output)
        rendered = render_html(report)
        self.assertIn("Evidence Audit Report", rendered)
        self.assertIn("PASS", rendered)
        self.assertIn("sample.txt", rendered)


if __name__ == "__main__":
    unittest.main()
