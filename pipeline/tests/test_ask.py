# -*- coding: utf-8 -*-
"""B1: the ask tool gives, for every case of the two case sets, the answer of the case runner that has theorems
(`runCase`, `runCaseScoped`). The case data and the runner's results are read from Lean, then each case is asked
again through `ask.ask_many` as a user's question (act, facts, clause) and the two are compared."""
import json
import os
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import ask as A    # noqa: E402

DUMP = r'''
def jesc' (s : String) : String :=
  "\"" ++ s.foldl (fun acc c => acc ++ (if c == '"' then "\\\"" else if c == '\\' then "\\\\" else c.toString)) "" ++ "\""
def pairsJ (xs : List (String × String)) : String :=
  "{" ++ ",".intercalate (xs.map fun p => jesc' p.1 ++ ":" ++ jesc' p.2) ++ "}"
def tagJ : CaseStatus → String
  | .forbidden => "forbidden" | .required => "required" | .explicitlyPermitted => "explicitlyPermitted"
  | .clash => "clash" | .noNormApplies => "noNormApplies"
def enc (c : Case) : String :=
  match (runCase tS tP rS rP norms c).outcome with
  | .pass => "status:" ++ tagJ c.expected
  | .fail g => "status:" ++ tagJ g
  | .underspecified m => "unknown:" ++ ",".intercalate m
  | .malformed w => "malformed:" ++ w
def main : IO Unit := do
  for c in cases do
    IO.println ("{\"id\":" ++ jesc' c.id ++ ",\"act\":" ++ jesc' c.act ++ ",\"situation\":" ++ pairsJ c.situation ++
      ",\"params\":" ++ pairsJ c.params ++ ",\"clause\":" ++ jesc' c.clause ++ ",\"enc\":" ++ jesc' (enc c) ++
      ",\"scope\":" ++ jesc' (@SCOPE@) ++ ",\"applying\":[" ++
      ",".intercalate ((runCase tS tP rS rP norms c).applying.map jesc') ++ "]}")
'''


def dump(text):
    return [json.loads(x) for x in A.run_lean(text).splitlines() if x.startswith("{")]


def alcohol_cases():
    head = "import LexProof.Laws.AlcoholSaleCases\nopen LexProof LexProof.Laws.AlcoholSale LexProof.Laws.AlcoholSaleCases\n"
    return dump(head + DUMP.replace("@SCOPE@", '"none"'))


def law44_cases():
    run = open(os.path.join(A.ROOT, "eval", "law44-cases", "Run.lean"), encoding="utf-8").read()
    head = run.split("\ndef tag : CaseStatus", 1)[0]
    scope = '''match (runCaseScoped scopeOut (·.clause) tS tP rS rP norms c).outcome with
        | .outOfScope k => "outOfScope:" ++ k
        | .ran _ => "inScope"'''
    return dump(head + DUMP.replace("(@SCOPE@)", "(" + scope + ")"))


def answer_enc(r):
    a = r["answer"]
    if a["kind"] == "status":
        return "status:" + a["status"]
    if a["kind"] == "unknown":
        return "unknown:" + ",".join(a["missing"])
    return "malformed:" + a.get("why", "")


class AskMatchesCaseRunner(unittest.TestCase):
    def check(self, mod, cases, with_clause):
        qs = [{"id": c["id"], "act": c["act"], "situation": c["situation"], "params": c["params"],
               "clause": c["clause"] if with_clause else None} for c in cases]
        got = {r["id"]: r for r in A.ask_many(mod, qs)}
        self.assertEqual(len(got), len(cases))
        for c in cases:
            r = got[c["id"]]
            self.assertEqual(answer_enc(r), c["enc"], c["id"])
            self.assertEqual(sorted(n["id"] for n in r["applying"]), sorted(c["applying"]), c["id"])
            if with_clause:
                sc = r["scope"]
                mine = "outOfScope:" + sc["clause"] if sc["kind"] == "outOfScope" else sc["kind"]
                self.assertEqual(mine, c["scope"], c["id"])
        return got

    def test_alcohol_sale_37(self):
        cases = alcohol_cases()
        self.assertEqual(len(cases), 37)
        self.check("alcohol-sale", cases, with_clause=False)

    def test_law44_70(self):
        cases = law44_cases()
        self.assertEqual(len(cases), 70)
        self.check("law44", cases, with_clause=True)

    def test_unknown_when_a_fact_is_missing(self):
        r = A.ask_many("law44", [{"id": "U", "act": "uong_ruou_bia", "situation": {"tuoi_nguoi_uong": "chưa đủ 18 tuổi"},
                                  "params": {}, "clause": None}])[0]
        self.assertEqual(r["answer"]["kind"], "unknown")
        self.assertIn("trong_gio_lam_viec_hoc_tap", r["answer"]["missing"])

    def test_scope_and_bad_clause(self):
        rs = A.ask_many("law44", [{"id": "N", "act": "uong_ruou_bia", "situation": {}, "params": {}, "clause": "Điều 5 khoản 13"},
                                  {"id": "B", "act": "uong_ruou_bia", "situation": {}, "params": {}, "clause": "khoản năm"}])
        self.assertEqual((rs[0]["scope"]["kind"], rs[0]["scope"]["why"]), ("outOfScope", "notEncoded"))
        self.assertEqual(rs[1]["scope"]["kind"], "badClause")

    def test_kernel_proof_of_an_answer(self):
        c = next(x for x in alcohol_cases() if x["id"] == "C01")
        q = {"id": "C01", "act": c["act"], "situation": c["situation"], "params": c["params"], "clause": None}
        path = os.path.join(A.WORK, "_test-proof.lean")
        try:
            ax = A.proof("alcohol-sale", q, "forbidden", path)
        finally:
            if os.path.exists(path):
                os.remove(path)
        self.assertIn("[propext, Classical.choice, Quot.sound]", ax)


if __name__ == "__main__":
    unittest.main()
