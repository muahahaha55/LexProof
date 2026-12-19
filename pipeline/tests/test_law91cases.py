# -*- coding: utf-8 -*-
"""Tests for the Law 91 case-set tools: eval/baseline/{labels,stats,score}.py and eval/law91-cases/build.py.

Run: python -m unittest discover -s pipeline/tests -v   (from the repo root). Synthetic cases in a temp dir; nothing
under eval/ or docs/ is written.
"""
import contextlib
import importlib.util
import io
import json
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "eval" / "baseline"))
import labels as LB  # noqa: E402
import stats as ST  # noqa: E402
import score as SC  # noqa: E402

B = SC.law91_build()

FILL = "một hai ba bốn năm sáu bảy tám chín mười " * 4


def case_md(cid, group, typ, pair=None, label="cấm", source="tự soạn", text=None):
    lines = ["## " + cid, "- nhóm: " + group, "- loại: " + typ]
    if pair:
        lines += ["- cặp: " + pair, "- khác biệt: sự kiện khác của " + cid]
    lines += ["- nguồn: " + source, "- thời hạn: không",
              "- tình huống: Công ty Mờ làm việc số %s. %s" % (cid[1:], text or FILL),
              "- câu hỏi: Việc này có địa vị pháp lý gì?", "- nhãn người soạn: " + label,
              "- căn cứ người soạn: căncứbímật-" + cid, "- sự kiện quyết định: a; b; c", ""]
    return "\n".join(lines)


def full_set():
    out, n = [], 0
    for g, types in B.GRID.items():
        pi = 0
        for t in types:
            n += 1
            pair = None
            if t == "P":
                pair = "P%s" % g
                pi += 1
            out.append(case_md("C%02d" % n, g, t, pair, source="thật" if n <= 24 else "tự soạn",
                               label="cấm" if pi != 2 else "được phép"))
    return "\n".join(out)


README_OK = "# x\n\n## Giả định chung (đề xuất)\n\n- Dữ liệu là dữ liệu thường.\n- Chủ thể đã thành niên.\n\n" \
            "Đã xác nhận: Người Duyệt, 2027-01-05\n\n## Gán nhãn\n"


class Stats(unittest.TestCase):
    def test_wilson_known_value(self):
        lo, hi = ST.wilson(45, 60)
        self.assertAlmostEqual(lo, 0.6276, places=3)
        self.assertAlmostEqual(hi, 0.8422, places=3)
        self.assertEqual(ST.wilson(0, 0), (0.0, 1.0))

    def test_mcnemar_exact(self):
        self.assertEqual(ST.mcnemar_exact(0, 0), 1.0)
        self.assertAlmostEqual(ST.mcnemar_exact(10, 3), 0.0923, places=4)
        self.assertAlmostEqual(ST.mcnemar_exact(0, 6), 0.03125)
        self.assertEqual(ST.mcnemar_exact(3, 3), 1.0)

    def test_kappas(self):
        self.assertAlmostEqual(ST.cohen_kappa(list("aabb"), list("abbb")), 0.5)
        self.assertIsNone(ST.cohen_kappa(list("aa"), list("aa")))
        self.assertAlmostEqual(ST.fleiss_kappa([list("aaa"), list("bba"), list("bbb")]), 0.55, places=6)
        with self.assertRaises(ValueError):
            ST.fleiss_kappa([list("aa"), list("aaa")])

    def test_majority(self):
        self.assertEqual(ST.majority(list("aba")), "a")
        self.assertIsNone(ST.majority(list("abc")))
        self.assertIsNone(ST.majority(list("ab")))


class Labels(unittest.TestCase):
    def test_table_from_guide(self):
        t = LB.table()
        self.assertEqual([x[0] for x in t], list(LB.LABELS))
        self.assertIn("Chỉ vì không thấy lệnh cấm", dict((x[0], x[2]) for x in t)["được phép"])

    def test_law_name_substituted_and_same_words(self):
        md, pl = LB.markdown("Luật X"), LB.plain("Luật X")
        self.assertNotIn("Luật 44", md + pl)
        for lab, use, nouse in LB.table():
            self.assertIn(use.replace("Luật 44", "Luật X"), md)
            self.assertIn(use.replace("Luật 44", "Luật X").replace("**", ""), pl)

    def test_missing_label_fails_closed(self):
        with self.assertRaises(SystemExit):
            LB.table("| **cấm** | x | |\n")


class Build(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp())
        self.saved = {k: getattr(B, k) for k in ("CASES", "README", "RECORD", "OUT", "PROMPT", "HERE", "ROOT")}
        B.CASES, B.README, B.RECORD = self.tmp / "cases.md", self.tmp / "README.md", self.tmp / "RECORD.md"
        B.OUT, B.PROMPT, B.HERE, B.ROOT = self.tmp / "phieu", self.tmp / "prompt-law91.txt", self.tmp, self.tmp
        B.README.write_text(README_OK, encoding="utf-8")

    def tearDown(self):
        for k, v in self.saved.items():
            setattr(B, k, v)
        shutil.rmtree(self.tmp, ignore_errors=True)

    def run_main(self, *argv):
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            try:
                rc = B.main(list(argv))
            except SystemExit as e:
                rc = e.code if isinstance(e.code, int) else 2
        return rc, buf.getvalue()

    def test_check_flags_leaks_words_and_pairs(self):
        bad = case_md("X1", "G1", "A", text="Theo Điều 9 thì " + FILL) + "\n" + case_md("X2", "G1", "P", "Q") + \
            "\n" + case_md("X3", "G1", "A", text="ngắn")
        cases, perr = B.parse(bad)
        errs, _ = B.check(cases, perr)
        joined = "\n".join(errs)
        self.assertIn("X1: lộ số điều", joined)
        self.assertIn("cặp Q có 1 ca", joined)
        self.assertIn("X3:", joined)

    def test_comment_block_is_ignored(self):
        cases, perr = B.parse("<!--\n## <x>\n- nhóm: G1 … G10\n-->\n" + case_md("C1", "G1", "A"))
        self.assertEqual([c["id"] for c in cases], ["C1"])
        self.assertEqual(B.check(cases, perr)[0], [])

    def test_freeze_refuses_incomplete_or_unconfirmed(self):
        B.CASES.write_text(case_md("C1", "G1", "A"), encoding="utf-8")
        rc, out = self.run_main("freeze")
        self.assertNotEqual(rc, 0)
        self.assertIn("có 1 ca, cần 60", out)
        B.CASES.write_text(full_set(), encoding="utf-8")
        B.README.write_text(README_OK.replace("Đã xác nhận: Người Duyệt, 2027-01-05\n", ""), encoding="utf-8")
        rc, out = self.run_main("freeze")
        self.assertNotEqual(rc, 0)
        self.assertIn("chưa xác nhận", out)
        self.assertFalse(B.RECORD.exists())

    def test_freeze_outputs_blind_spread_and_locked(self):
        B.CASES.write_text(full_set(), encoding="utf-8")
        rc, out = self.run_main("check")
        self.assertEqual(rc, 0, out)
        rc, out = self.run_main("freeze", "thử")
        self.assertEqual(rc, 0, out)
        codes = json.loads((B.OUT / "codes.json").read_text(encoding="utf-8"))
        self.assertEqual(len(codes), 60)
        prompt = B.PROMPT.read_text(encoding="utf-8")
        for name in ("P1", "P2"):
            sheet = (B.OUT / (name + ".md")).read_text(encoding="utf-8")
            self.assertNotIn("căncứbímật", sheet)
            self.assertNotIn("sự kiện khác", sheet)
            self.assertIn("Chủ thể đã thành niên.", sheet)
            rows = [ln.split("|")[2].strip() for ln in sheet.splitlines() if ln.startswith("| ") and ln[2].isdigit()]
            self.assertEqual(sorted(rows), sorted(codes))
            pos = {codes[q]: i for i, q in enumerate(rows)}
            for g in B.GRID:
                a, b = [c for c in pos if c in self.pair_ids(g)]
                self.assertGreaterEqual(abs(pos[a] - pos[b]), B.PAIR_GAP)
            for lab, use, _ in LB.table():
                self.assertIn(use.replace("Luật 44", B.LAW_SHORT), sheet)
                self.assertIn(use.replace("Luật 44", B.LAW_SHORT).replace("**", ""), prompt)
        self.assertNotIn("căncứbímật", prompt)
        self.assertNotIn("nhãn người soạn", prompt)
        rec = B.RECORD.read_text(encoding="utf-8")
        self.assertEqual(rec.count("cases.md sha256"), 1)
        # same cases: re-freeze is reproducible and adds no line
        rc, _ = self.run_main("freeze")
        self.assertEqual(rc, 0)
        self.assertEqual(B.RECORD.read_text(encoding="utf-8"), rec)
        # any edit after freeze is refused
        B.CASES.write_text(full_set().replace("việc số 01.", "việc số 01 khác."), encoding="utf-8")
        rc, out = self.run_main("check")
        self.assertNotEqual(rc, 0)
        self.assertIn("đã khác bản đóng băng", out)

    def pair_ids(self, g):
        cases, _ = B.parse(full_set())
        return {c["id"] for c in cases if c.get("group") == g and c.get("type") == "P"}

    def test_score_law91(self):
        B.CASES.write_text(full_set(), encoding="utf-8")
        self.assertEqual(self.run_main("freeze")[0], 0)
        codes = json.loads((B.OUT / "codes.json").read_text(encoding="utf-8"))
        cases = {c["id"]: c for c in B.parse(full_set())[0]}
        gold = {cid: {"p1": c["w_label"], "p2": c["w_label"], "chuan": c["w_label"]} for cid, c in cases.items()}
        gold["C01"] = {"p1": "cấm", "p2": "tùy cách hiểu", "chuan": None}              # unresolved: scored apart
        gold["C02"] = {"p1": "được phép", "p2": "không điều chỉnh", "chuan": "không điều chỉnh"}
        (B.HERE / "gold.json").write_text(json.dumps(gold, ensure_ascii=False), encoding="utf-8")
        ans = [{"ma": q, "nhan": cases[cid]["w_label"]} for q, cid in codes.items()]
        inv = {cid: q for q, cid in codes.items()}
        for a in ans:
            if a["ma"] == inv["C02"]:
                a["nhan"] = "được phép"                       # wrong strictly, right when merged
        ans = [a for a in ans if a["ma"] != inv["C03"]]       # missing counts wrong
        by, bad = SC.answers91(ans, codes)
        self.assertEqual(bad, [])
        m, ok = SC.metrics91(by, codes, cases, gold)
        self.assertEqual(m["chính (7 nhãn, chặt)"], (57, 59))
        self.assertEqual(m["phụ (a) gộp được phép + không điều chỉnh"], (58, 59))
        self.assertEqual(m["phụ (b) ca hai người thống nhất ngay"], (57, 58))
        self.assertEqual(m["cặp P đúng cả hai (cặp có hai nhãn chuẩn khác nhau)"], (9, 10))   # C03 (pair PG1) has no answer
        self.assertEqual(sum(n for k, (_, n) in m.items() if k.startswith("loại ")), 59)
        a_path, b_path = self.tmp / "a-law91-run1.json", self.tmp / "b-law91-run1.json"
        a_path.write_text(json.dumps(ans, ensure_ascii=False), encoding="utf-8")
        b_path.write_text(json.dumps([dict(x, nhan="không biết") for x in ans], ensure_ascii=False), encoding="utf-8")
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            SC.main([str(a_path), str(a_path), str(b_path)])
            SC.main(["--compare", str(a_path), str(b_path)])
        out = buf.getvalue()
        self.assertIn("Cohen kappa", out)
        self.assertIn("phụ (c) nhãn đa số", out)
        self.assertIn("A đúng B sai 57, A sai B đúng 0", out)

    def test_score_refuses_changed_cases(self):
        B.CASES.write_text(full_set(), encoding="utf-8")
        self.assertEqual(self.run_main("freeze")[0], 0)
        B.CASES.write_text(full_set() + "\n", encoding="utf-8")
        with self.assertRaises(SystemExit):
            SC.law91_set()


if __name__ == "__main__":
    unittest.main()
