# -*- coding: utf-8 -*-
import os
import re
import shutil
import sys
import tempfile
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
import gate as GT    # noqa: E402

ART18 = os.path.join(GT.LAWS, "Article18.lean")


class Gate(unittest.TestCase):
    """B5 / G2.1: a module that says «reviewed» must point at complete sheets that match its translations."""

    def setUp(self):
        self.tmp = tempfile.mkdtemp()

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def write(self, name, text):
        with open(os.path.join(self.tmp, name), "w", encoding="utf-8") as f:
            f.write(text)

    def test_repo_passes(self):
        reviewed, drafts, findings = GT.audit()
        self.assertEqual(findings, [])
        self.assertIn("Article18.lean", reviewed)

    def test_reviewed_without_sheets_refused(self):
        self.write("Hand.lean", 'def status : ReviewStatus := .reviewed "Ai đó" ⟨2026, 12, 10⟩\n')
        self.write("Draft.lean", "def status : ReviewStatus := .draft\n")
        reviewed, drafts, findings = GT.audit(self.tmp)
        self.assertEqual((reviewed, drafts), (["Hand.lean"], ["Draft.lean"]))
        self.assertEqual(len(findings), 1)
        self.assertIn("không liệt kê phiếu", findings[0])

    def test_changed_translation_or_reviewer_refused(self):
        text = open(ART18, encoding="utf-8").read()
        sha = re.search(r"\(sha256 `([0-9a-f]{64})`\), sheet", text).group(1)
        self.write("A.lean", text.replace(sha, "0" * 64))
        self.write("B.lean", text.replace('.reviewed "Vũ Đức Phong"', '.reviewed "Người khác"'))
        _, _, findings = GT.audit(self.tmp)
        self.assertTrue(any(f.startswith("A.lean") and "bản dịch" in f for f in findings), findings)
        self.assertTrue(any(f.startswith("B.lean") and "người duyệt" in f for f in findings), findings)


if __name__ == "__main__":
    unittest.main()
