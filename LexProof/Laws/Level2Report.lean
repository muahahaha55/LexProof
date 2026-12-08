import LexProof.Verify.ReportL2
import LexProof.Laws.Level2Delegation
import LexProof.Laws.Level2C24

/-!
# Level 2 report for the alcohol cluster

**ỨNG VIÊN — DỮ LIỆU CHƯA DUYỆT.** One corpus made of the data of steps S1–S3 (Luật 44, Nghị định 24/2020, Nghị
quyết 66.18, Nghị quyết 206/2025/QH15, Luật 64/2025). **No scope label** is included: none has been reviewed
(Q15), so the standing of Nghị quyết 66.18's suspensions is «không biết» here.

Only the norms of Luật 44 are placed (Nghị định 24/2020 enters as fills, `Level2Fill`, not as norms), so no pair of
norms of two documents exists and the report carries the vacuity flag for norm conflicts.

Print with `#eval LexProof.Level2.Report.report.forM IO.println`.
-/

namespace LexProof.Level2.Report

open LexProof
open LexProof.Level2

def corpus : Corpus :=
  { docs := Alcohol.corpus.docs ++ [Delegation.docD2, C24.docD11]
  , rels := Alcohol.corpus.rels ++ Delegation.delegations ++ Delegation.receivers ++
      [C24.authorization, C24.basis] }

def input : L2Input :=
  { corpus := corpus
  , atomsOf := fun d => if d == Alcohol.d1 then Delegation.law44Atoms else []
  , norms := Alcohol.dns
  , placementErrors := Alcohol.placed.2
  , window := { start := ⟨2020, 1, 1⟩, stop := ⟨2028, 1, 1⟩ }
  , status := .proposed
  , notEncoded := Alcohol.notEncoded ++ Delegation.notEncoded
  , partReadings := Alcohol.partReadings }

theorem data_valid : dataFindings input = [] := by decide +kernel

/-- No pair of norms of two documents can clash here: the report must say so. -/
theorem vacuous_for_norms : crossPairs input.norms = 0 := by decide +kernel

/-- The suspensions of Nghị quyết 66.18 are reported only while they act: not the day before, not after. -/
theorem standing_only_while_acting :
    (([⟨2020, 1, 1⟩, ⟨2026, 6, 30⟩, ⟨2026, 7, 1⟩, ⟨2027, 2, 28⟩, ⟨2027, 3, 1⟩] : List Date).map fun d =>
      (dayOf input d.key).standing.length) = [0, 0, 3, 3, 0] := by decide +kernel

def report : List String := renderL2 input

end LexProof.Level2.Report
