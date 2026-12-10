# -*- coding: utf-8 -*-
"""The answer schema (outschema.py) must accept every translation the reviewer accepted: it may only rule out what
`translate.check` would refuse by form."""
import json
import os
import re
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import translate as T     # noqa: E402
import outschema as OS    # noqa: E402

ROOT = os.path.dirname(os.path.dirname(HERE))
ACCEPTED = {5: "article5.glossary-3", 10: "article10.glossary", 12: "article12.glossary", 13: "article13.glossary",
            14: "article14.glossary", 15: "article15.glossary-2", 16: "article16.glossary", 17: "article17.glossary",
            18: "article18.glossary", 19: "article19.glossary", 20: "article20.glossary", 21: "article21.glossary",
            32: "article32.glossary-2", 33: "article33.glossary", 34: "article34.glossary"}


def errors(v, s, root, path="$"):
    """Validator for the subset of JSON Schema outschema.py uses."""
    if "$ref" in s:
        return errors(v, root["$defs"][s["$ref"].split("/")[-1]], root, path)
    if "anyOf" in s:
        return [] if any(not errors(v, x, root, path) for x in s["anyOf"]) else ["%s: no anyOf branch" % path]
    out = []
    if "const" in s and v != s["const"]:
        out.append("%s: %r != %r" % (path, v, s["const"]))
    if "enum" in s and v not in s["enum"]:
        out.append("%s: %r not in enum" % (path, v))
    t = s.get("type")
    if t == "string":
        if not isinstance(v, str):
            return out + ["%s: not a string" % path]
        if "pattern" in s and not re.search(s["pattern"], v):
            out.append("%s: %r !~ %s" % (path, v, s["pattern"]))
    if t == "array":
        if not isinstance(v, list):
            return out + ["%s: not an array" % path]
        if len(v) < s.get("minItems", 0) or len(v) > s.get("maxItems", 10 ** 9):
            out.append("%s: bad length %d" % (path, len(v)))
        for i, x in enumerate(v):
            out += errors(x, s.get("items", {}), root, "%s[%d]" % (path, i))
    if t == "object":
        if not isinstance(v, dict):
            return out + ["%s: not an object" % path]
        out += ["%s: missing %s" % (path, k) for k in s.get("required", []) if k not in v]
        for k, x in v.items():
            if k in s.get("properties", {}):
                out += errors(x, s["properties"][k], root, "%s.%s" % (path, k))
            elif s.get("additionalProperties") is False:
                out.append("%s: extra key %s" % (path, k))
    return out


class OutSchemaTests(unittest.TestCase):
    def test_accepted_translations_fit(self):
        seg = T.load_segmented("44/2019/QH14")
        _, _, rel = T.load_glossary("44/2019/QH14")
        for n, name in ACCEPTED.items():
            with open(os.path.join(ROOT, "eval", "translate", name + ".llm.json"), encoding="utf-8") as f:
                d = json.load(f)
            d.setdefault("glossary_proposals", {"acts": [], "atoms": []})
            d["glossary_proposals"].setdefault("acts", [])
            d["glossary_proposals"].setdefault("atoms", [])
            s = OS.schema(seg, n, "44/2019/QH14", "law", rel)
            self.assertEqual(errors(d, s, s), [], "Điều %d" % n)

    def test_rules_out_form_errors(self):
        seg = T.load_segmented("44/2019/QH14")
        _, _, rel = T.load_glossary("44/2019/QH14")
        s = OS.schema(seg, 14, "44/2019/QH14", "law", rel)
        bad_act = {"id": "14.1", "modality": "prohibition", "act": "tài_trợ", "condition": "true", "exceptions": [],
                   "source": "Điều 14 khoản 1", "quote": "x", "references": []}
        self.assertTrue(errors(bad_act, s["properties"]["norms"]["items"], s))
        bad_unit = dict(bad_act, act="tai_tro", source="Điều 14 khoản 9")
        self.assertTrue(errors(bad_unit, s["properties"]["norms"]["items"], s))
        bad_ref = dict(bad_act, act="tai_tro", source="Điều 14", references=["Điều 5 khoản 9 nhánh (ii)"])
        self.assertTrue(errors(bad_ref, s["properties"]["norms"]["items"], s))
        self.assertLessEqual(s["properties"]["norms"]["maxItems"], 30)
        ghost = dict(bad_act, act="tai_tro", source="Điều 14 khoản 1 điểm b nhánh (ii)")   # run 3: a point that does not exist
        self.assertTrue(errors(ghost, s["properties"]["norms"]["items"], s))
        ok = dict(bad_act, act="tai_tro", source="Điều 14")
        self.assertEqual(errors(ok, s["properties"]["norms"]["items"], s), [])



class ClosedV4(unittest.TestCase):
    """v4: terms closed to the glossary, quote = text of the source unit."""

    @classmethod
    def setUpClass(cls):
        cls.seg = T.load_segmented("44/2019/QH14")
        cls.G, cls.g, cls.rel = T.load_glossary("44/2019/QH14")

    def v4(self, n):
        return OS.schema(self.seg, n, "44/2019/QH14", "law", self.rel, closed=True)

    def accepted_v4(self, n):
        d = json.load(open(os.path.join(ROOT, "eval", "translate", ACCEPTED[n] + ".llm.json"), encoding="utf-8"))
        for x in d["norms"]:
            x["quote"] = OS.unit_quote(self.seg, x["source"])
        d["glossary_proposals"] = {"acts": [], "atoms": []}    # their proposals are now glossary entries
        return d

    def test_accepted_translations_fit_with_unit_quotes_and_still_pass_check(self):
        for n in ACCEPTED:
            d = self.accepted_v4(n)
            self.assertEqual(errors(d, self.v4(n), self.v4(n)), [], n)
            self.assertEqual(T.check(d), [], n)

    def bad(self, n, mutate):
        d = self.accepted_v4(n)
        mutate(d)
        return errors(d, self.v4(n), self.v4(n))

    def test_rejects_what_runs_4_and_5_got_wrong(self):
        par = next(e["id"] for e in self.g["atoms"] if e["kind"] == "parameter" and e["status"] != "rejected")
        self.assertTrue(self.bad(18, lambda d: d["norms"][0].update(condition={"sit": par})))             # parameter as sit
        self.assertTrue(self.bad(18, lambda d: d["norms"][0].update(condition={"sit": "atom_tu_dat"})))     # invented atom
        self.assertTrue(self.bad(18, lambda d: d["norms"][0].update(condition={"sit": "true"})))           # «true» as atom
        self.assertTrue(self.bad(18, lambda d: d["norms"][0].update(act="hanh_vi_tu_dat")))                # invented act
        self.assertTrue(self.bad(18, lambda d: d["norms"][0].update(quote="Rượu, bia … phải bảo đảm")))     # not verbatim
        self.assertTrue(self.bad(18, lambda d: d["glossary_proposals"]["atoms"].append(
            {"id": "moi", "kind": "situation", "domain": "bool", "gloss": "x", "sources": ["Điều 18"]})))    # new term
        enum_id, labs = next((e["id"], e["domain"]) for e in self.g["atoms"] if e["kind"] == "situation" and e["domain"] != "bool")
        self.assertTrue(self.bad(18, lambda d: d["norms"][0].update(condition={"sit": enum_id, "value": "nhãn bịa"})))
        self.assertFalse(self.bad(18, lambda d: d["norms"][0].update(condition={"sit": enum_id, "value": labs[0]["label"]})))


if __name__ == "__main__":
    unittest.main()
