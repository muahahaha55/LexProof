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
    if t == "boolean" and not isinstance(v, bool):
        return out + ["%s: not a boolean" % path]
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


class RequirementV5(unittest.TestCase):
    """v5: «X requires Y» items, compiled to the project convention (prohibition when not Y, permission when Y)."""

    @classmethod
    def setUpClass(cls):
        cls.seg = T.load_segmented("44/2019/QH14")
        cls.G, cls.g, cls.rel = T.load_glossary("44/2019/QH14")

    def v5(self, n):
        return OS.schema(self.seg, n, "44/2019/QH14", "law", self.rel, closed=True, requirement=True)

    def reviewed(self, n):
        return json.load(open(os.path.join(ROOT, "eval", "translate", ACCEPTED[n] + ".llm.json"), encoding="utf-8"))

    def req(self, rid, act, context, requirement, also, source, exceptions=()):
        return {"id": rid, "modality": "requirement", "act": act, "context": context, "requirement": requirement,
                "also_permits": also, "exceptions": list(exceptions), "source": source,
                "quote": OS.unit_quote(self.seg, source), "references": []}

    def strip(self, norms):
        return [{k: v for k, v in x.items() if k not in ("quote", "references")} for x in norms]

    def test_v4_answers_still_fit_v5(self):
        for n in ACCEPTED:
            d = ClosedV4.accepted_v4(self, n)
            self.assertEqual(errors(d, self.v5(n), self.v5(n)), [], n)

    def test_worked_example_18_compiles_to_the_reviewed_norm(self):
        import localmodel as LM
        d = {"norms": [dict(x, quote=OS.unit_quote(self.seg, x["source"])) for x in LM.V5_EXAMPLE_18]}
        self.assertEqual(self.strip(OS.compile_requirements(d)["norms"]), self.strip(self.reviewed(18)["norms"]))
        full = ClosedV4.accepted_v4(self, 18)
        full["norms"] = d["norms"]
        self.assertEqual(errors(full, self.v5(18), self.v5(18)), [])

    def test_reviewed_16_and_15_are_requirements(self):
        r16 = self.reviewed(16)["norms"][0]
        got = OS.compile_requirements({"norms": [self.req("16.1", "ban_ruou_bia", {"sit": "ban_theo_hinh_thuc_thuong_mai_dien_tu"},
                                                          {"sit": "dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18"}, False,
                                                          "Điều 16 khoản 1")]})["norms"]
        self.assertEqual(self.strip(got), self.strip([r16]))
        r15 = self.reviewed(15)["norms"][:2]           # 15.1 and 15.1.p
        ctx = r15[0]["condition"]["and"][0]
        need = r15[0]["condition"]["and"][1]["not"]
        got = OS.compile_requirements({"norms": [self.req("15.1", r15[0]["act"], ctx, need, True, "Điều 15 khoản 1")]})["norms"]
        self.assertEqual(self.strip(got), self.strip(r15))

    def test_plain_norms_untouched_and_malformed_refused(self):
        d = ClosedV4.accepted_v4(self, 34)
        self.assertEqual(OS.compile_requirements(d), d)
        with self.assertRaises(ValueError):
            OS.compile_requirements({"norms": [{"id": "x", "modality": "requirement", "act": "a"}]})
        with self.assertRaises(ValueError):
            OS.schema(self.seg, 18, "44/2019/QH14", "law", self.rel, closed=False, requirement=True)

    def test_exceptions_go_to_the_prohibition_only(self):
        e = {"sit": "chu_the_la_ho_gia_dinh_ca_nhan"}
        got = OS.compile_requirements({"norms": [self.req("x", "a", "true", {"sit": "b"}, True, "Điều 15 khoản 2", [e])]})["norms"]
        self.assertEqual([(x["modality"], x["condition"], x["exceptions"]) for x in got],
                         [("prohibition", {"not": {"sit": "b"}}, [e]), ("permission", {"sit": "b"}, [])])


class CoverRun11(unittest.TestCase):
    """Run 11: with `cover`, every clause step 1 labelled as a rule needs an item, and `not_encoded` takes only the
    units labelled «không mã hóa» (run 9 escaped the lock through it: Điều 12 khoản 2–3)."""

    @classmethod
    def setUpClass(cls):
        import modstep as MS
        cls.MS = MS
        cls.seg = T.load_segmented("44/2019/QH14")
        cls.G, cls.g, cls.rel = T.load_glossary("44/2019/QH14")

    def cover(self, n, labels):
        return OS.schema(self.seg, n, "44/2019/QH14", "law", self.rel, closed=True, requirement=True, locked=labels,
                         cover=True)

    def labels12(self):
        MS = self.MS
        lab = {u: MS.FORBID for u in MS.units(self.seg, 12)}
        lab.update({"Điều 12 khoản 1": MS.NONE, "Điều 12 khoản 4": MS.COND, "Điều 12 khoản 5": MS.COND,
                    "Điều 12 khoản 6": MS.NONE})
        return lab

    def test_every_rule_clause_is_required_and_not_encoded_is_closed(self):
        s = self.cover(12, self.labels12())
        self.assertNotIn("norms", s["properties"])
        plain = OS.schema(self.seg, 12, "44/2019/QH14", "law", self.rel, closed=True, requirement=True,
                          locked=self.labels12())
        self.assertEqual([k.replace("norms_by_clause", "norms") for k in s["properties"]], list(plain["properties"]))
        self.assertEqual(s["properties"]["norms_by_clause"]["required"],
                         ["Điều 12 khoản 2", "Điều 12 khoản 3", "Điều 12 khoản 4", "Điều 12 khoản 5"])
        free = s["properties"]["not_encoded"]["items"]["properties"]["clause"]["enum"]
        self.assertIn("Điều 12 khoản 6", free)
        self.assertNotIn("Điều 12 khoản 2", free)
        self.assertNotIn("Điều 12 khoản 3 điểm a", free)

    def test_run9_escape_is_refused_and_a_covering_answer_flattens(self):
        lab = {u: self.MS.DUTY for u in self.MS.units(self.seg, 33)}
        lab["Điều 33 khoản 3"] = self.MS.NONE     # lead-in only (reviewed: not encoded); its points still need items
        s = self.cover(33, lab)
        self.assertIn("Điều 33 khoản 3", s["properties"]["norms_by_clause"]["required"])
        d = ClosedV4.accepted_v4(self, 33)
        by = {}
        for x in d["norms"]:
            by.setdefault(OS.clause_of(x["source"]), []).append(x)
        ans = {k: v for k, v in d.items() if k != "norms"}
        ans["norms_by_clause"] = by
        self.assertEqual(errors(ans, s, s), [])
        flat = OS.compile_requirements(ans)
        self.assertNotIn("norms_by_clause", flat)
        self.assertEqual(flat["norms"], d["norms"])
        self.assertEqual(T.check(flat), [])
        k1 = sorted(by)[0]
        escaped = dict(ans, norms_by_clause={k: v for k, v in by.items() if k != k1},
                       not_encoded=[{"clause": k1, "reason": "không có act"}])
        self.assertTrue(errors(escaped, s, s))
        with self.assertRaises(ValueError):
            OS.schema(self.seg, 33, "44/2019/QH14", "law", self.rel, closed=True, requirement=True, cover=True)


class NoEmptyEnum(unittest.TestCase):
    """A glossary without parameters (09/2012/QH13) must not give an empty enum: Ollama refuses the whole schema."""

    def test_no_empty_enum_anywhere(self):
        seg = T.load_segmented("09/2012/QH13")
        _, _, rel = T.load_glossary("09/2012/QH13")
        s = OS.schema(seg, 13, "09/2012/QH13", "law", rel, closed=True, requirement=True)

        def walk(x):
            if isinstance(x, dict):
                if "enum" in x:
                    self.assertTrue(x["enum"], x)
                for v in x.values():
                    walk(v)
            elif isinstance(x, list):
                for v in x:
                    walk(v)
        walk(s)


if __name__ == "__main__":
    unittest.main()
