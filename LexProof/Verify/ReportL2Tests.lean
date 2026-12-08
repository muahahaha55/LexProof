import LexProof.Verify.ReportL2

/-!
# Tests for `Verify/ReportL2.lean`: the three values and the date filter, on a synthetic corpus
-/

namespace LexProof.ReportL2Tests

open LexProof

private def r (a : Nat) : ClauseRef := { article := a }
private def doc (id : String) (rank : Nat) : Doc :=
  { id := id, docType := .law, issuer := id, rank := rank, rankSource := ⟨"L", .unit (r 1)⟩, issued := ⟨2020, 1, 1⟩
  , inForce := { since := ⟨2020, 1, 1⟩ }, inForceSource := ⟨id, .unit (r 9)⟩ }
private def nrm (id : String) (m : Modality) : Norm :=
  { id := id, modality := m, act := "a", condition := .tt, exceptions := [], priority := none
  , source := { docId := "", docType := .law, effective := ⟨2020, 1, 1⟩, article := "Điều 1" }, references := [] }
private def xL : DocNorm := ⟨⟨"L", r 1⟩, nrm "L1" .prohibition⟩
private def xD (m : Modality) : DocNorm := ⟨⟨"D", r 1⟩, nrm "D1" m⟩
private def inp (rels : List Relation) (ns : List DocNorm) : L2Input :=
  { corpus := { docs := [doc "L" 2, doc "D" 5], rels := rels }, atomsOf := fun _ => [], norms := ns
  , placementErrors := [], window := { start := ⟨2020, 1, 1⟩, stop := ⟨2024, 1, 1⟩ }, status := .proposed
  , notEncoded := [] }

/-- Two prohibitions: nothing to report. -/
example : analyzeL2 (inp [] [xL, xD .prohibition]) = .consistentOn := by decide +kernel
/-- A lower document permits what the higher one forbids: a candidate, not «consistent». -/
example : (analyzeL2 (inp [] [xL, xD .permission]) != .consistentOn) = true := by decide +kernel
/-- Bad data (relation to a document that is not there): unknown, whatever the norms say. -/
example : analyzeL2 (inp [.repeals ⟨"L", .unit (r 1)⟩ ⟨"Z", r 1⟩ ⟨2021, 1, 1⟩] [xL]) =
    .unknown (dataFindings (inp [.repeals ⟨"L", .unit (r 1)⟩ ⟨"Z", r 1⟩ ⟨2021, 1, 1⟩] [xL])) := by decide +kernel
/-- A norm of a document that is not in the corpus: unknown, never silently dropped. -/
example : (analyzeL2 (inp [] [xL, ⟨⟨"Z", r 1⟩, nrm "Z1" .permission⟩]) != .consistentOn) = true := by decide +kernel
/-- A lower document suspends the higher one in 2022 only: reported in 2022, not in 2021 or 2023. -/
private def sus : Relation :=
  .suspends ⟨"D", .unit (r 2)⟩ ⟨"L", r 1⟩ { since := ⟨2022, 1, 1⟩, until? := some ⟨2023, 1, 1⟩ }
example : ([20210601, 20220601, 20230601].map fun k => (dayOf (inp [sus] [xL]) k).standing.length) = [0, 1, 0] := by
  decide +kernel

/-! Part suspension (ADR-0037): the lower document drops the words of atom 0 from the higher one's clause in 2022. -/
private def sp : Relation :=
  .suspendsPart ⟨"D", .unit (r 2)⟩ ⟨"L", r 1⟩ { since := ⟨2022, 1, 1⟩, until? := some ⟨2023, 1, 1⟩ } "cụm từ"
private def xLc : DocNorm := ⟨⟨"L", r 1⟩, { nrm "L1" .prohibition with condition := .and (.sit 0) (.sit 1) }⟩
private def rd : List PartReading := [{ target := ⟨"L", r 1⟩, phrase := "cụm từ", fills := [(0, .tt)] }]
/-- No reading for the phrase: unknown, not silently ignored. -/
example : analyzeL2 (inp [sp] [xLc]) = .unknown (dataFindings (inp [sp] [xLc])) := by decide +kernel
example : (dataFindings (inp [sp] [xLc])).length = 1 := by decide +kernel
/-- With the reading: the clause reads `tt ∧ atom 1` only during 2022, and the norm is never dropped. -/
example : ([20210601, 20220601, 20230601].map fun k =>
    (sliceAtP (inp [sp] [xLc]).corpus rd k [xLc]).map (·.map (·.condition))) =
    [some [.and (.sit 0) (.sit 1)], some [.and .tt (.sit 1)], some [.and (.sit 0) (.sit 1)]] := by decide +kernel
/-- The lower document acting on the higher one is reported, and only in 2022. -/
example : ([20210601, 20220601, 20230601].map fun k =>
    (dayOf { inp [sp] [xLc] with partReadings := rd } k).standing.length) = [0, 1, 0] := by decide +kernel

end LexProof.ReportL2Tests
