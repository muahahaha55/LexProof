# -*- coding: utf-8 -*-
"""ADR-0040: the model only fills act and facts from the table; ungrounded facts are dropped; the answer is the runner's."""
import json
import os
import sys
import unittest
from unittest import mock

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
import askwords as AW   # noqa: E402

MENU = {"acts": [{"act": "uong_ruou_bia", "norms": [], "atoms": [
    {"kind": "situation", "name": "tuoi_nguoi_uong", "labels": ["chưa đủ 18 tuổi", "từ đủ 18 tuổi trở lên"], "source": "x"},
    {"kind": "situation", "name": "trong_gio_lam_viec_hoc_tap", "labels": ["đúng", "sai"], "source": "x"},
    {"kind": "parameter", "name": "danh_cho_nguoi_chua_du_18", "labels": ["đúng", "sai"], "source": "x"}]}]}
Q = "Em tôi 16 tuổi uống bia ở nhà tối thứ Bảy có sao không?"


def fake(answers):
    it = iter(answers)
    seen = []

    def gen(model, prompt, **kw):
        seen.append((prompt, kw))
        return json.dumps(next(it), ensure_ascii=False)
    return gen, seen


class AskWords(unittest.TestCase):
    def test_grounded_facts_kept_others_dropped(self):
        gen, seen = fake([{"acts": ["uong_ruou_bia"], "evidence": "uống bia"},
                          {"facts": {"tuoi_nguoi_uong": {"value": "chưa đủ 18 tuổi", "evidence": "16 tuổi"},
                                     "trong_gio_lam_viec_hoc_tap": {"value": "sai", "evidence": "ngoài giờ làm"},
                                     "danh_cho_nguoi_chua_du_18": {"value": "không rõ", "evidence": ""}}}])
        with mock.patch.object(AW.LM, "generate", gen):
            ex = AW.extract(MENU, Q)
        self.assertEqual(ex["act"], "uong_ruou_bia")
        self.assertEqual(ex["facts"], {"tuoi_nguoi_uong": {"value": "chưa đủ 18 tuổi", "evidence": "16 tuổi"}})
        self.assertEqual(ex["dropped"], ["trong_gio_lam_viec_hoc_tap"])   # «ngoài giờ làm» is not in the question
        schema = seen[1][1]["fmt"]["properties"]["facts"]["properties"]
        self.assertEqual(schema["tuoi_nguoi_uong"]["properties"]["value"]["enum"],
                         ["chưa đủ 18 tuổi", "từ đủ 18 tuổi trở lên", "không rõ"])
        self.assertEqual(seen[0][1]["fmt"]["properties"]["acts"]["items"]["enum"], ["uong_ruou_bia", "khong_ro"])
        self.assertIs(seen[0][1]["think"], False)

    def test_v3_restates_first_and_has_no_example_from_the_question_set(self):
        s = AW.act_schema_v3(["ban_ruou_bia"])
        self.assertEqual(list(s["properties"])[0], "dien_giai")
        self.assertEqual(s["required"][0], "dien_giai")
        qs = json.load(open(os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))), "eval", "askwords", "questions.json"),
                            encoding="utf-8"))
        extra = AW.ACT_PROMPT_V3.replace(AW.ACT_PROMPT.split("Trả về JSON")[0], "")
        for q in qs:
            for w in ("quán nhậu", "nhậu", "căng tin", "tạp hóa"):
                if w in q["q"].lower():
                    self.assertNotIn(w, extra.lower())

    def test_no_act(self):
        gen, _ = fake([{"acts": ["khong_ro"], "evidence": ""}])
        with mock.patch.object(AW.LM, "generate", gen):
            self.assertIsNone(AW.extract(MENU, "Thời tiết hôm nay thế nào?")["act"])

    def test_web_fills_form_but_does_not_answer(self):
        import web as W
        gen, _ = fake([{"acts": ["uong_ruou_bia"], "evidence": "uống bia"},
                       {"facts": {"tuoi_nguoi_uong": {"value": "chưa đủ 18 tuổi", "evidence": "16 tuổi"}}}])
        with mock.patch.object(AW.LM, "generate", gen):
            html_ = W.ask_words("law44", {"question": "Em 16 tuổi uống bia ở nhà", "model": "m"})
        self.assertIn("Model đọc câu hỏi như sau", html_)
        self.assertIn("<option selected>chưa đủ 18 tuổi</option>", html_)
        self.assertNotIn("KẾT QUẢ:", html_)


    def test_sai_kept_only_when_the_evidence_says_not_and_alternatives_returned(self):
        q = "Quảng cáo rượu trên báo giấy, không phải ngoài trời"
        menu = {"acts": [{"act": "quang_cao", "norms": [], "atoms": [
            {"kind": "situation", "name": "bao_giay", "labels": ["đúng", "sai"], "source": "x"},
            {"kind": "situation", "name": "ngoai_troi", "labels": ["đúng", "sai"], "source": "x"},
            {"kind": "situation", "name": "truyen_hinh", "labels": ["đúng", "sai"], "source": "x"}]},
            {"act": "khac", "norms": [], "atoms": []}]}
        gen, _ = fake([{"acts": ["quang_cao", "khac", "quang_cao"], "evidence": "Quảng cáo"},
                       {"facts": {"bao_giay": {"value": "đúng", "evidence": "báo giấy"},
                                  "ngoai_troi": {"value": "sai", "evidence": "không phải ngoài trời"},
                                  "truyen_hinh": {"value": "sai", "evidence": "báo giấy"}}}])
        with mock.patch.object(AW.LM, "generate", gen):
            ex = AW.extract(menu, q)
        self.assertEqual(ex["alternatives"], ["khac"])
        self.assertEqual(set(ex["facts"]), {"bao_giay", "ngoai_troi"})
        self.assertEqual(ex["dropped"], ["truyen_hinh"])


if __name__ == "__main__":
    unittest.main()
