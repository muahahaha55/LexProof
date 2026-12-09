# -*- coding: utf-8 -*-
"""Tests for the local web system (pipeline/web.py, ADR-0039): extraction, generic segmentation, form checks."""
import io
import json
import os
import shutil
import sys
import tempfile
import unittest
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import web as W           # noqa: E402
import segment as SEG     # noqa: E402

LAW = """CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM
Căn cứ Hiến pháp nước Cộng hòa xã hội chủ nghĩa Việt Nam;
Điều 1. Phạm vi điều chỉnh
Luật này quy định về việc thử nghiệm hệ thống.
Mục 1
QUY ĐỊNH CHUNG
Điều 2. Hành vi bị nghiêm cấm
1. Bán hàng cho người chưa đủ 18 tuổi.
2. Bán hàng qua mạng khi không có giấy phép:
a) Không có giấy phép kinh doanh;
b) Giấy phép đã hết hạn.
Điều 3. Hiệu lực thi hành
Luật này có hiệu lực từ ngày 01 tháng 01 năm 2027.
Nơi nhận:
- Như trên.
""" + ("Đoạn văn đủ dài để không bị coi là ảnh quét. " * 20)


def docx_bytes(paras):
    xml = ('<?xml version="1.0" encoding="UTF-8"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
           "<w:body>%s</w:body></w:document>" % "".join("<w:p><w:r><w:t>%s</w:t></w:r></w:p>" % p for p in paras))
    b = io.BytesIO()
    with zipfile.ZipFile(b, "w") as z:
        z.writestr("word/document.xml", xml)
    return b.getvalue()


class WebTests(unittest.TestCase):
    def setUp(self):
        # inside the repo (ignored by git): work paths are stored relative to the repo root
        os.makedirs(W.WORK, exist_ok=True)
        self.tmp = tempfile.mkdtemp(prefix="_test-", dir=W.WORK)
        self.old = W.WORK
        W.WORK = self.tmp

    def tearDown(self):
        W.WORK = self.old
        shutil.rmtree(self.tmp, ignore_errors=True)

    def upload(self, name, data, doc_id="1/2027/QH99"):
        return W.create_doc({"file": {"filename": name, "data": data}, "doc_id": doc_id, "title": "Luật thử",
                             "doc_type": "law", "effective": "2027-01-01"})

    def test_txt_segments_without_chapters(self):
        slug = self.upload("luat.txt", LAW.encode("utf-8"))
        seg = W.load_seg(slug)
        self.assertEqual([a["number"] for a in seg["articles"]], [1, 2, 3])
        a2 = seg["articles"][1]
        self.assertEqual([c["number"] for c in a2["clauses"]], [1, 2])
        self.assertEqual([p["letter"] for p in a2["clauses"][1]["points"]], ["a", "b"])
        checks = json.load(open(os.path.join(W.doc_dir(slug), "segment-checks.json"), encoding="utf-8"))
        self.assertTrue(checks["S1"]["ok"], checks["S1"])
        self.assertTrue(checks["S2"]["ok"], checks["S2"])   # «Mục 1» and its title are section headings, not unclassified

    def test_docx_same_as_txt(self):
        slug = self.upload("luat.docx", docx_bytes(LAW.splitlines()))
        self.assertEqual([a["number"] for a in W.load_seg(slug)["articles"]], [1, 2, 3])

    def test_scanned_refused_and_nothing_left(self):
        with self.assertRaises(ValueError) as e:
            self.upload("scan.txt", "Điều 1. Ngắn".encode("utf-8"))
        self.assertIn("ảnh quét", str(e.exception))
        self.assertEqual(os.listdir(self.tmp), [])

    def test_repo_document_id_refused(self):
        with self.assertRaises(ValueError):
            self.upload("luat.txt", LAW.encode("utf-8"), doc_id="44/2019/QH14")

    def test_translation_fields_owned_by_form(self):
        slug = self.upload("luat.txt", LAW.encode("utf-8"))
        bad = {"doc_id": "khac", "doc_type": "law", "effective": "2027-01-01", "article": 2, "atoms": {}, "norms": [],
               "not_encoded": [], "assumptions": []}
        findings, _ = W.save_translation(slug, 2, json.dumps(bad), "test")
        self.assertTrue(any("doc_id" in f for f in findings))
        findings, _ = W.save_translation(slug, 2, "không phải JSON", "test")
        self.assertTrue(findings)

    def test_markdown_escapes_html(self):
        self.assertNotIn("<script>", W.md_to_html("# <script>x</script>\n| a | <b> |"))

    def test_luat44_segmentation_unchanged(self):
        # the generic options must not change the pinned Luật 44 path
        sha, lines = SEG.read_lines(SEG.DEFAULT_IN)
        a = SEG.to_json(SEG.segment(lines), sha, len(lines), "x")
        with open(SEG.DEFAULT_OUT, encoding="utf-8") as f:
            pinned = json.load(f)
        self.assertEqual(json.loads(a)["articles"], pinned["articles"])


if __name__ == "__main__":
    unittest.main()
