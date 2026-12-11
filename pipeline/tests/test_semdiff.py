# -*- coding: utf-8 -*-
"""semdiff.py compares translations by what they decide."""
import copy
import json
import os
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import semdiff as SD      # noqa: E402
import outschema as OS    # noqa: E402
import localmodel as LM   # noqa: E402
from test_outschema import ACCEPTED, ROOT   # noqa: E402


def reviewed(n):
    return json.load(open(os.path.join(ROOT, "eval", "translate", ACCEPTED[n] + ".llm.json"), encoding="utf-8"))["norms"]


class SemDiff(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.dom = SD.domains("44/2019/QH14")

    def test_every_reviewed_article_agrees_with_itself(self):
        for n in ACCEPTED:
            r = SD.diff(reviewed(n), copy.deepcopy(reviewed(n)), self.dom)
            self.assertTrue(all(x["agree"] in (True, None) for x in r.values()), n)

    def test_same_decisions_written_differently_agree(self):
        compiled = OS.compile_requirements({"norms": [dict(x, quote="") for x in LM.V5_EXAMPLE_18]})["norms"]
        mine = [dict(compiled[0], condition={"not": {"and": [{"not": c} for c in reviewed(18)[0]["condition"]["or"]]}})]
        self.assertTrue(SD.diff(reviewed(18), mine, self.dom)["kinh_doanh_ruou_bia"]["agree"])

    def test_dropped_context_is_found_with_an_example(self):
        mine = copy.deepcopy(reviewed(16))
        mine[0]["condition"] = mine[0]["condition"]["and"][1]          # «bán qua TMĐT» dropped
        r = SD.diff(reviewed(16), mine, self.dom)["ban_ruou_bia"]
        self.assertFalse(r["agree"])
        v, a, b = r["examples"][0]
        self.assertIs(v["ban_theo_hinh_thuc_thuong_mai_dien_tu"], False)
        self.assertEqual((a, b), ([], ["prohibition"]))

    def test_unknown_atom_is_not_compared(self):
        mine = copy.deepcopy(reviewed(18))
        mine[0]["condition"] = {"sit": "khong_co_trong_bang"}
        self.assertIsNone(SD.diff(reviewed(18), mine, self.dom)["kinh_doanh_ruou_bia"]["agree"])


if __name__ == "__main__":
    unittest.main()
