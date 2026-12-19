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
        self.old_store = W.STORE
        self.dbdir = tempfile.mkdtemp(prefix="_testdb-", dir=self.old)   # kept apart: tests list self.tmp
        W.STORE = W.ST.Store(os.path.join(self.dbdir, "lexproof.db"))

    def tearDown(self):
        W.STORE.close()
        W.STORE = self.old_store
        W.WORK = self.old
        shutil.rmtree(self.tmp, ignore_errors=True)
        shutil.rmtree(self.dbdir, ignore_errors=True)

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

    def test_model_job_schema_and_repair(self):
        """The model button uses the run-4 setting: a JSON Schema for this article and the repair loop fed with the
        findings the reviewer would see; the saved answer is the last one, still a draft."""
        slug = self.upload("luat.txt", LAW.encode("utf-8"))
        good = {"doc_id": "1/2027/QH99", "doc_type": "law", "effective": "2027-01-01", "article": 3,
                "atoms": {"situation": [], "parameters": []}, "norms": [],
                "not_encoded": [{"clause": "Điều 3", "reason": "hiệu lực, không có norm"}], "assumptions": []}
        bad = dict(good, effective="2020-01-01")
        calls = []

        def fake(model, prompt, **kw):
            calls.append((prompt, kw))
            return json.dumps(bad if len(calls) == 1 else good, ensure_ascii=False)
        old = W.LM.generate
        W.LM.generate = fake
        try:
            res = W.model_job(slug, 3, "fake")
        finally:
            W.LM.generate = old
        self.assertEqual(len(calls), 2)
        self.assertEqual(calls[0][1]["fmt"]["properties"]["article"], {"const": 3})
        self.assertIs(calls[0][1]["think"], False)
        self.assertIn("effective", calls[1][0])           # the second prompt shows the finding
        self.assertEqual(res["findings"], [])
        self.assertEqual(W.article_status(slug, 3)["findings"], [])

    def test_ask_pages(self):
        """B1 on the web: the form lists the act's atoms, a post gives the case runner's answer and the assumptions."""
        self.assertIn("/ask/law44", W.ask_home())
        html_ = W.ask_page("law44", "uong_ruou_bia")
        self.assertIn('name="s:tuoi_nguoi_uong"', html_)
        out = W.ask_post("law44", {"act": "uong_ruou_bia", "s:tuoi_nguoi_uong": "chưa đủ 18 tuổi", "assume_normal": "1",
                                   "clause": "Điều 5 khoản 2"})
        self.assertIn("KẾT QUẢ: BỊ CẤM", out)
        self.assertIn("GIẢ ĐỊNH ĐÃ DÙNG", out)
        out = W.ask_post("law44", {"act": "uong_ruou_bia", "s:tuoi_nguoi_uong": "chưa đủ 18 tuổi"})
        self.assertIn("KẾT QUẢ: KHÔNG BIẾT", out)
        again = W.ask_post("law44", {"act": "uong_ruou_bia", "s:tuoi_nguoi_uong": "chưa đủ 18 tuổi"})
        self.assertIn("KẾT QUẢ: KHÔNG BIẾT", again)
        self.assertIn("Lấy lại kết quả đã tính", again)   # same Lean sources, same question: served from the cache
        asks = W.STORE.recent_asks()[1:]   # all questions logged, newest first, with the answer that was shown
        self.assertEqual([a["answer_kind"] for a in asks][:2], ["unknown", "status"])
        self.assertIn("uong ruou bia", W.history_page())

    def translated(self):
        slug = self.upload("luat.txt", LAW.encode("utf-8"))
        tr = {"doc_id": "1/2027/QH99", "doc_type": "law", "effective": "2027-01-01", "article": 2,
              "atoms": {"situation": [{"name": "nguoi_mua_chua_du_18", "source": "Điều 2 khoản 1", "domain": "bool"}],
                        "parameters": []},
              "norms": [{"id": "2.1", "modality": "prohibition", "act": "ban_hang", "condition": {"sit": "nguoi_mua_chua_du_18"},
                         "exceptions": [], "source": "Điều 2 khoản 1", "quote": "Bán hàng cho người chưa đủ 18 tuổi.",
                         "references": []}],
              "not_encoded": [{"clause": "Điều 2 khoản 2", "reason": "thử"}], "assumptions": ["thử"]}
        findings, _ = W.save_translation(slug, 2, json.dumps(tr, ensure_ascii=False), "test")
        self.assertEqual(findings, [])
        return slug

    def test_review_complete_and_incomplete(self):
        slug = self.translated()
        form = {"reviewer": "Người thử", "date": "2026-12-09", "N:2.1": "1", "why:N:2.1": "", "A:1": "0", "X:1": "0"}
        problems = W.save_review(slug, 2, form)
        self.assertTrue(any("lý do" in p for p in problems), problems)   # rejected without a reason
        form["why:N:2.1"] = "đọc sai | chủ thể"
        self.assertEqual(W.save_review(slug, 2, form), ["không có norm nào được chấp nhận"])   # reason ok, nothing left
        self.assertIn(r"đọc sai \| chủ thể", open(W.review_path(slug, 2), encoding="utf-8").read())
        form["N:2.1"] = "0"
        self.assertEqual(W.save_review(slug, 2, form), [])
        self.assertEqual(W.review_status(slug, 2)["problems"], [])
        form["A:1"] = "1"                                                # a rejected assumption voids the sheet
        self.assertTrue(W.save_review(slug, 2, form))
        del form["X:1"]                                                  # a row left open is reported
        self.assertTrue(any("X:1" in p for p in W.save_review(slug, 2, form)))

    def test_sheet_void_after_new_translation(self):
        slug = self.translated()
        form = {"reviewer": "Người thử", "date": "2026-12-09", "N:2.1": "0", "A:1": "0", "X:1": "0"}
        self.assertEqual(W.save_review(slug, 2, form), [])
        with open(W.translation_path(slug, 2), encoding="utf-8") as f:
            d = json.load(f)
        d["assumptions"] = ["thử", "thêm"]
        W.save_translation(slug, 2, json.dumps(d, ensure_ascii=False), "test")
        sheet = W.P.parse_sheet(open(W.review_path(slug, 2), encoding="utf-8").read())
        self.assertTrue(W.P.sheet_problems(d, W.translation_path(slug, 2), sheet)[0])   # sha256 no longer matches

    def test_module_name_is_lean_ident(self):
        self.assertRegex(W.module_name("105-2017-ND-CP"), r"^[A-Z][A-Za-z0-9]*$")

    def test_markdown_escapes_html(self):
        self.assertNotIn("<script>", W.md_to_html("# <script>x</script>\n| a | <b> |"))

    def test_luat44_segmentation_unchanged(self):
        # the generic options must not change the pinned Luật 44 path
        sha, lines = SEG.read_lines(SEG.DEFAULT_IN)
        a = SEG.to_json(SEG.segment(lines), sha, len(lines), "x")
        with open(SEG.DEFAULT_OUT, encoding="utf-8") as f:
            pinned = json.load(f)
        self.assertEqual(json.loads(a)["articles"], pinned["articles"])


class RequestGuardTests(unittest.TestCase):
    """Host and Origin checks, body size limit, and a 500 page without a traceback."""

    def refused(self, headers, post):
        try:
            W.check_request(headers, post)
        except W.RequestRefused as e:
            return e.code
        return None

    def test_local_requests_pass(self):
        self.assertIsNone(self.refused({"Host": "127.0.0.1:8765"}, False))
        self.assertIsNone(self.refused({"Host": "localhost:8765", "Origin": "http://localhost:8765"}, True))
        self.assertIsNone(self.refused({"Host": "127.0.0.1:8765"}, True))   # no Origin: curl, scripts

    def test_foreign_host_and_origin_refused(self):
        self.assertEqual(self.refused({"Host": "evil.example:8765"}, False), 403)
        self.assertEqual(self.refused({"Host": "127.0.0.1:8765", "Origin": "https://evil.example"}, True), 403)
        self.assertEqual(self.refused({"Host": "127.0.0.1:8765", "Origin": "null"}, True), 403)
        self.assertEqual(self.refused({"Host": "127.0.0.1:8765", "Origin": "null", "Sec-Fetch-Site": "cross-site"}, True), 403)
        self.assertIsNone(self.refused({"Host": "127.0.0.1:8765", "Origin": "null", "Sec-Fetch-Site": "same-origin"}, True))

    def handler(self, method, headers, body=b""):
        h = W.Handler.__new__(W.Handler)
        h.command, h.path, h.headers = method, "/ask", headers
        h.rfile, h.wfile = io.BytesIO(body), io.BytesIO()
        h.request_version = "HTTP/1.1"
        h.requestline = "%s /ask HTTP/1.1" % method
        h.client_address = ("127.0.0.1", 0)
        return h

    def test_body_too_large_is_413(self):
        h = self.handler("POST", {"Host": "127.0.0.1:8765", "Content-Length": str(W.MAX_BODY + 1)})
        h.do_POST()
        self.assertIn(b" 413 ", h.wfile.getvalue().split(b"\r\n", 1)[0] + b" ")

    def test_500_page_hides_traceback(self):
        h = self.handler("GET", {"Host": "127.0.0.1:8765"})
        h.route_get = lambda u: 1 / 0
        err = io.StringIO()
        old, sys.stderr = sys.stderr, err
        try:
            h.do_GET()
        finally:
            sys.stderr = old
        out = h.wfile.getvalue()
        self.assertIn(b" 500 ", out.split(b"\r\n", 1)[0] + b" ")
        self.assertNotIn(b"Traceback", out)
        self.assertIn("ZeroDivisionError", err.getvalue())


class HardeningTests(unittest.TestCase):
    """ADR-0041: upload type checks, Lean timeout gives «không biết», busy slots give 503, security headers."""

    def test_upload_type_checks(self):
        with tempfile.TemporaryDirectory() as d:
            out = os.path.join(d, "x.txt")
            for name, data, why in (("a.pdf", b"not a pdf", "%PDF-"), ("a.docx", b"plain text", "zip"),
                                    ("a.txt", b"\xff\xfe\x00bad", "UTF-8"), ("a.docx", b"PK\x03\x04junk", "hỏng")):
                with self.assertRaises(ValueError) as e:
                    W.extract(name, data, out)
                self.assertIn(why, str(e.exception))

    def test_lean_timeout_is_unknown_not_an_answer(self):
        old_store, old_ask = W.STORE, W.ASK.ask_many
        d = tempfile.mkdtemp()
        W.STORE = W.ST.Store(os.path.join(d, "t.db"))

        def hang(mod, qs):
            raise W.ASK.LeanTimeout("Lean không trả lời trong 120 giây")
        W.ASK.ask_many = hang
        try:
            out = W.ask_post("law44", {"act": "uong_ruou_bia", "s:tuoi_nguoi_uong": "chưa đủ 18 tuổi", "clause": "Điều 5 khoản 9"})
            self.assertIn("KHÔNG BIẾT: Lean không trả lời", out)
            self.assertNotIn("KẾT QUẢ:", out)
            self.assertEqual(W.STORE.recent_asks(), [])      # nothing answered, nothing logged
        finally:
            W.ASK.ask_many = old_ask
            W.STORE.close()
            W.STORE = old_store
            shutil.rmtree(d, ignore_errors=True)

    def test_busy_slot_refuses(self):
        old = W.SLOT_WAIT
        W.SLOT_WAIT = 0.1
        sem = __import__("threading").BoundedSemaphore(1)
        try:
            with W.slot(sem, "Lean"):
                with self.assertRaises(W.ST.QueueFull):
                    with W.slot(sem, "Lean"):
                        pass
        finally:
            W.SLOT_WAIT = old

    def test_bad_question_refused_before_lean(self):
        old = W.ASK.ask_many

        def no_lean(mod, qs):
            raise AssertionError("Lean must not run for an invalid question")
        W.ASK.ask_many = no_lean
        try:
            for form in ({"act": "uong_ruou_bia", "s:khong_co_that": "x"},
                         {"act": "uong_ruou_bia", "s:tuoi_nguoi_uong": "200 tuổi"},
                         {"act": "uong_ruou_bia", "clause": "x\" ++ IO.Process.run"}):
                out = W.ask_post("law44", form)
                self.assertIn("Câu hỏi không hợp lệ, chưa chạy Lean", out)
            with self.assertRaises(W.RequestRefused):
                W.ask_post("law44", {"act": "khong_co_hanh_vi"})
        finally:
            W.ASK.ask_many = old

    def test_new_questions_are_rate_limited_per_account(self):
        old = (W.AUTH_REQUIRED, W.ASK_RATE, W.ASK_LIMITER, W.STORE, W.ASK.ask_many)
        d = tempfile.mkdtemp()
        W.STORE = W.ST.Store(os.path.join(d, "t.db"))
        W.AUTH_REQUIRED, W.ASK_RATE, W.ASK_LIMITER = True, 2, W.AU.LoginLimiter(max_fails=2, window=60)
        W.ASK.ask_many = lambda mod, qs: [{"answer": {"kind": "unknown", "missing": []}, "scope": {"kind": "inScope"}}]
        W.CTX.user = {"name": "an", "display": "An", "role": "ask"}
        try:
            for i in range(2):
                W.answer("law44", {"act": "a", "situation": {"x": str(i)}, "params": {}, "clause": None})
            W.answer("law44", {"act": "a", "situation": {"x": "0"}, "params": {}, "clause": None})   # cached: not counted
            with self.assertRaises(W.RateLimited):
                W.answer("law44", {"act": "a", "situation": {"x": "9"}, "params": {}, "clause": None})
        finally:
            W.CTX.user = None
            W.STORE.close()
            W.AUTH_REQUIRED, W.ASK_RATE, W.ASK_LIMITER, W.STORE, W.ASK.ask_many = old
            shutil.rmtree(d, ignore_errors=True)

    def test_connection_cap_and_timeout(self):
        import socket
        self.assertEqual(W.Handler.timeout, W.CONN_TIMEOUT)
        srv = W.Server(("127.0.0.1", 0), W.Handler, max_connections=1)
        th = __import__("threading").Thread(target=srv.serve_forever, daemon=True)
        th.start()
        try:
            hold = socket.create_connection(srv.server_address)     # holds the only slot (sends nothing)
            __import__("time").sleep(0.3)
            other = socket.create_connection(srv.server_address)
            other.settimeout(5)
            self.assertIn(b"503", other.recv(200))
            other.close()
            hold.close()
        finally:
            srv.shutdown()
            srv.server_close()

    def test_security_headers(self):
        h = W.Handler.__new__(W.Handler)
        h.wfile, h.request_version, h.requestline = io.BytesIO(), "HTTP/1.1", "GET / HTTP/1.1"
        h.command, h.path, h.client_address = "GET", "/", ("127.0.0.1", 0)
        h.send_html("<p>x</p>")
        head = h.wfile.getvalue().split(b"\r\n\r\n", 1)[0].decode()
        for k in ("X-Content-Type-Options: nosniff", "X-Frame-Options: DENY", "Content-Security-Policy: default-src 'self'"):
            self.assertIn(k, head)


if __name__ == "__main__":
    unittest.main()
