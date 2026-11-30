import LexProof.Verify.Timeline

/-!
# Tests for `Verify/Timeline.lean` (ADR-0036 step S1)

Kernel-checked examples of the fail-closed behaviour: invalid data is a finding, an unknown document makes the
slice unknown, and `repeals` / `suspends` cover the units below their target.
-/

namespace LexProof.TimelineTests

open LexProof

private def r (a : Nat) (k : Option Nat := none) : ClauseRef := { article := a, clause := k }
private def src : SrcRef := ⟨"A", .unit (r 1)⟩

private def docA : Doc :=
  { id := "A", docType := .law, issuer := "X", rank := 2, rankSource := src, issued := ⟨2020, 1, 1⟩
  , inForce := { since := ⟨2020, 1, 1⟩ }, inForceSource := src }

private def n (id : String) (art : String) : Norm :=
  { id := id, modality := .prohibition, act := "a", condition := .tt, exceptions := [], priority := none
  , source := { docId := "A", docType := .law, effective := ⟨2020, 1, 1⟩, article := art }, references := [] }

/-- 29 February of a non-leap year is not a date. -/
example : Date.valid ⟨2026, 2, 29⟩ = false := by decide
example : Date.valid ⟨2028, 2, 29⟩ = true := by decide
example : Date.valid ⟨2100, 2, 29⟩ = false := by decide

/-- A document with an invalid date and a relation to an unknown document are both findings. -/
private def cBad : Corpus :=
  { docs := [{ docA with issued := ⟨2026, 2, 29⟩ }], rels := [.repeals src ⟨"B", r 2⟩ ⟨2021, 1, 1⟩] }
example : (validateCorpus cBad).length = 2 := by decide +kernel

/-- An empty interval is a finding. -/
private def cEmpty : Corpus :=
  { docs := [{ docA with inForce := { since := ⟨2021, 1, 1⟩, until? := some ⟨2021, 1, 1⟩ } }], rels := [] }
example : (validateCorpus cEmpty).length = 1 := by decide +kernel

/-- A unit of a document that is not in the corpus: unknown, and the whole slice is unknown. -/
example : unitInForce { docs := [docA], rels := [] } ⟨"B", r 1⟩ 20250101 = none := by decide
example : sliceAt { docs := [docA], rels := [] } 20250101
    [⟨⟨"A", r 1⟩, n "x" "Điều 1"⟩, ⟨⟨"B", r 1⟩, n "y" "Điều 1"⟩] = none := by decide +kernel

/-- Repealing an article from 2022-01-01 removes its clauses from that day on, not before. -/
private def cRep : Corpus := { docs := [docA], rels := [.repeals src ⟨"A", r 3⟩ ⟨2022, 1, 1⟩] }
example : unitInForce cRep ⟨"A", r 3 (some 2)⟩ 20211231 = some true := by decide
example : unitInForce cRep ⟨"A", r 3 (some 2)⟩ 20220101 = some false := by decide
/-- A sibling article is not touched. -/
example : unitInForce cRep ⟨"A", r 4 (some 2)⟩ 20220101 = some true := by decide

/-- A suspension ends: the unit has effect again on the first day after the interval. -/
private def cSus : Corpus :=
  { docs := [docA], rels := [.suspends src ⟨"A", r 3 (some 2)⟩ { since := ⟨2022, 1, 1⟩, until? := some ⟨2023, 1, 1⟩ }] }
example : unitInForce cSus ⟨"A", r 3 (some 2)⟩ 20221231 = some false := by decide
example : unitInForce cSus ⟨"A", r 3 (some 2)⟩ 20230101 = some true := by decide
/-- Suspending a clause does not suspend its article's other clauses. -/
example : unitInForce cSus ⟨"A", r 3 (some 1)⟩ 20220601 = some true := by decide

/-- A norm whose source does not parse is reported, not placed. -/
example : (docNormsOf "A" [n "x" "Điều 1", n "y" "khoản 2 Điều 1"]).2.length = 1 := by decide +kernel
/-- A norm of another document is reported, not placed. -/
example : (docNormsOf "B" [n "x" "Điều 1"]).1 = [] := by decide +kernel

/-- Interval boundaries (added after the mutation run: a one-day shift at the start was caught only by data). -/
private def iv : Interval := { since := ⟨2026, 7, 1⟩, until? := some ⟨2027, 3, 1⟩ }
example : iv.containsKey (Date.key ⟨2026, 6, 30⟩) = false := by decide
example : iv.containsKey (Date.key ⟨2026, 7, 1⟩) = true := by decide
example : iv.containsKey (Date.key ⟨2027, 2, 28⟩) = true := by decide
example : iv.containsKey (Date.key ⟨2027, 3, 1⟩) = false := by decide
/-- No end date: in force from `since` on. -/
example : ({ since := ⟨2020, 1, 1⟩ } : Interval).containsKey (Date.key ⟨2099, 12, 31⟩) = true := by decide

end LexProof.TimelineTests
