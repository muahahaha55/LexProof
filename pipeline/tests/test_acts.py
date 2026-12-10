# -*- coding: utf-8 -*-
"""B3: first use of an act in a clause, near pairs."""
import copy
import json
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
import acts as AC       # noqa: E402
import promote as P     # noqa: E402

ART18 = os.path.join(P.ROOT, "eval", "translate", "article18.glossary.llm.json")


class Acts(unittest.TestCase):
    def test_covers(self):
        self.assertTrue(AC.covers("Điều 19 tiêu đề", "Điều 19 khoản 2"))
        self.assertFalse(AC.covers("Điều 19 tiêu đề", "Điều 5 khoản 2"))
        self.assertTrue(AC.covers("Điều 5 khoản 9", "Điều 5 khoản 9 nhánh (ii)"))
        self.assertTrue(AC.covers("Điều 5 khoản 9 nhánh (ii)", "Điều 5 khoản 9"))
        self.assertFalse(AC.covers("Điều 5 khoản 1", "Điều 5 khoản 11"))

    def test_reviewed_translation_has_no_first_use_and_a_swapped_act_has_one(self):
        d = json.load(open(ART18, encoding="utf-8"))
        self.assertEqual(AC.first_uses(d), [])
        m = copy.deepcopy(d)
        m["norms"][0]["act"] = "khuyen_mai_ruou_bia"
        fu = AC.first_uses(m)
        self.assertEqual([(x[0], x[1], x[2]) for x in fu], [("18.1", "khuyen_mai_ruou_bia", "Điều 18")])
        sheet = P.make_sheet(ART18, m)
        self.assertIn("⚠ **Lần đầu** hành vi `khuyen_mai_ruou_bia`", sheet)
        self.assertNotIn("Lần đầu", P.make_sheet(ART18, d))

    def test_near_pairs_use_two_syllable_words(self):
        self.assertEqual(AC.words("cung_cap_ruou_bia"), {"cung_cap", "cap_ruou"})
        pairs = {(a, b): es for a, b, _, es in AC.near_pairs("91/2025/QH15")}
        self.assertIn(("khoi_phuc_du_lieu_da_xoa_huy", "xoa_huy_du_lieu_ca_nhan"), pairs)
        self.assertNotIn(("thu_thap_du_lieu_ca_nhan", "xoa_huy_du_lieu_ca_nhan"), pairs)   # «du_lieu», «ca_nhan» are stop words


if __name__ == "__main__":
    unittest.main()
