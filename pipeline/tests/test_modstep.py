# -*- coding: utf-8 -*-
"""Step 1 of run 9 (modstep.py) and the schema it locks (outschema.schema(..., locked=...))."""
import json
import os
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import translate as T     # noqa: E402
import outschema as OS    # noqa: E402
import modstep as MS      # noqa: E402
from test_outschema import ACCEPTED, ROOT, ClosedV4, errors   # noqa: E402

DOC = "44/2019/QH14"


class ModStep(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.seg = T.load_segmented(DOC)
        cls.G, cls.g, cls.rel = T.load_glossary(DOC)

    accepted_v4 = ClosedV4.accepted_v4

    def gold(self, n):
        """Labels a perfect step 1 would give: from the reviewed norms (prohibition → «cấm»), «không mã hóa» elsewhere."""
        ref = {}
        for x in json.load(open(os.path.join(ROOT, "eval", "translate", ACCEPTED[n] + ".llm.json"), encoding="utf-8"))["norms"]:
            ref.setdefault(x["source"], set()).add(x["modality"])
        by = {frozenset(v): k for k, v in MS.MODALITIES.items() if k not in (MS.COND,)}
        labels = {u: MS.NONE for u in MS.units(self.seg, n)}
        for u, mods in ref.items():
            base = u.split(" nhánh ")[0]
            if labels[base] not in (MS.NONE, by[frozenset(mods)]):
                return None   # branches of one unit with different kinds (Điều 32 khoản 5): one label cannot say it
            labels[base] = by[frozenset(mods)]
        return labels

    def test_units_prompt_schema_parse(self):
        us = MS.units(self.seg, 12)
        self.assertIn("Điều 12 khoản 2 điểm a", us)
        self.assertNotIn("Điều 12", us)                       # no lead-in
        self.assertIn("Điều 14", MS.units(self.seg, 14))      # lead-in only
        p = MS.prompt(self.seg, 12)
        self.assertTrue(all("[%s]" % u in p for u in us))
        s = MS.schema(self.seg, 12)
        self.assertEqual(sorted(s["required"]), sorted(us))
        ans = json.dumps({u: {"ly_do": "x", "loai": MS.FORBID} for u in us}, ensure_ascii=False)
        self.assertEqual(set(MS.parse(ans, self.seg, 12).values()), {MS.FORBID})
        bad = json.loads(ans)
        bad[us[0]]["loai"] = "bắt buộc"
        with self.assertRaises(ValueError):
            MS.parse(json.dumps(bad, ensure_ascii=False), self.seg, 12)

    def test_examples_do_not_quote_luat_44(self):
        text = " ".join(T.norm_ws(c["text"]) for a in self.seg["articles"] for c in a["clauses"])
        for ex in ("Chủ cơ sở phải báo cáo số liệu hằng năm", "Hàng hóa được bày bán phải có nhãn",
                   "Xe chở hàng quá khổ phải có giấy phép lưu hành", "Không đỗ xe trong các trường hợp sau đây"):
            self.assertIn(ex, MS.GUIDE)
            self.assertNotIn(ex, text)

    def test_label_of_branch_and_heading(self):
        labels = {"Điều 12 khoản 3 điểm c": MS.FORBID}
        self.assertEqual(MS.label_of(labels, "Điều 12 khoản 3 điểm c nhánh (ii)"), MS.FORBID)
        self.assertIsNone(MS.label_of(labels, "Điều 12 tiêu đề"))

    def locked(self, n, labels):
        return OS.schema(self.seg, n, DOC, "law", self.rel, closed=True, requirement=True, locked=labels)

    def test_gold_labels_admit_the_reviewed_translation(self):
        for n in ACCEPTED:
            labels = self.gold(n)
            if labels is None or MS.COND_PERMIT in labels.values():
                continue   # Điều 15, 32: the reviewed form there is two plain norms, the locked form a requirement item
            d = self.accepted_v4(n)
            s = self.locked(n, labels)
            self.assertEqual(errors(d, s, s), [], n)

    def test_lock_rules_out_other_kinds(self):
        labels = self.gold(18)
        s = self.locked(18, labels)
        d = self.accepted_v4(18)
        d["norms"][0]["modality"] = "obligation"
        self.assertTrue(errors(d, s, s))
        none = {u: MS.NONE for u in labels}
        s = self.locked(18, none)
        self.assertTrue(errors(self.accepted_v4(18), s, s))
        d = self.accepted_v4(18)
        d["norms"] = []
        self.assertEqual(errors(d, s, s), [])
        cond = {u: MS.COND for u in labels}
        s = self.locked(18, cond)
        import localmodel as LM
        d["norms"] = [dict(x, quote=OS.unit_quote(self.seg, x["source"])) for x in LM.V5_EXAMPLE_18]
        self.assertEqual(errors(d, s, s), [])
        d["norms"][0]["also_permits"] = True
        self.assertTrue(errors(d, s, s))


if __name__ == "__main__":
    unittest.main()
