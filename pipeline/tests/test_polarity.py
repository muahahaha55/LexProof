# -*- coding: utf-8 -*-
"""polarity.py flags norms that kept the polarity of a list whose unit negates it («Không…», «Chấm dứt…»)."""
import json
import os
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import polarity as PO     # noqa: E402
import translate as T     # noqa: E402
from test_outschema import ACCEPTED, ROOT   # noqa: E402


def norm(nid, source, modality, act):
    return {"id": nid, "source": source, "modality": modality, "act": act, "condition": "true", "exceptions": []}


def doc(doc_id, article, norms):
    return {"doc_id": doc_id, "article": article, "norms": norms}


class Polarity(unittest.TestCase):
    def test_prohibited_not_doing_kept_as_prohibition(self):
        # 26/2023/QH15 Điều 7 (hành vi bị nghiêm cấm) khoản 5: «Không thực hiện thủ tục cấp thẻ căn cước …»
        d = doc("26/2023/QH15", 7, [norm("7.5", "Điều 7 khoản 5", "prohibition", "lam_thu_tuc_cap_the_can_cuoc")])
        self.assertEqual([w[0] for w in PO.warnings(d)], ["7.5"])

    def test_flipped_reading_is_not_flagged(self):
        d = doc("26/2023/QH15", 7, [norm("7.5", "Điều 7 khoản 5", "obligation", "lam_thu_tuc_cap_the_can_cuoc")])
        self.assertEqual(PO.warnings(d), [])

    def test_duty_to_stop_kept_as_obligation(self):
        # 13/2022/QH15 Điều 10 khoản 1 điểm a: «Chấm dứt hành vi bạo lực gia đình» (trách nhiệm)
        d = doc("13/2022/QH15", 10, [norm("10.1.a", "Điều 10 khoản 1 điểm a", "obligation",
                                           "thuc_hien_hanh_vi_bao_luc_gia_dinh")])
        self.assertEqual(len(PO.warnings(d)), 1)
        d["norms"][0]["modality"] = "prohibition"
        self.assertEqual(PO.warnings(d), [])

    def test_plain_prohibition_unit_is_not_flagged(self):
        # 26/2023/QH15 Điều 7 khoản 1 starts with «Cấp, cấp đổi…», no negation
        d = doc("26/2023/QH15", 7, [norm("7.1", "Điều 7 khoản 1", "prohibition", "cap_thu_hoi_the_can_cuoc")])
        self.assertEqual(PO.warnings(d), [])

    def test_cue_inside_the_sentence_is_not_a_flip(self):
        # 44/2019/QH14 Điều 33 khoản 3 điểm a: «Nhắc nhở, yêu cầu chấm dứt hành vi vi phạm …» is the duty itself
        ref = T.parse_ref("Điều 33 khoản 3 điểm a")
        self.assertEqual(PO.expected_flip(T.load_segmented("44/2019/QH14"), ref), (None, None))

    def test_no_warning_on_reviewed_translations(self):
        seg = T.load_segmented("44/2019/QH14")
        for n, f in ACCEPTED.items():
            d = json.load(open(os.path.join(ROOT, "eval", "translate", f + ".llm.json"), encoding="utf-8"))
            self.assertEqual(PO.warnings(d, seg), [], n)


if __name__ == "__main__":
    unittest.main()
