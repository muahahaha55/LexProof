import LexProof.Verify.Resolve
import LexProof.Verify.Standing

/-!
# Tests for `Verify/Resolve.lean` (ADR-0036 step S3), on a synthetic corpus

Documents: law `L` and later law `L2` (Quốc hội, rank 2); decree `D` and resolution `R` (Chính phủ, rank 5);
circulars `B`, `C` of two ministries (rank 8); `A`, a resolution of Quốc hội (rank 2) that lets Chính phủ adjust
documents of rank ≥ 2 from 2025-06-24 to 2027-02-28, except units labelled «quyền cơ bản». `R` declares that it
prevails on units labelled «đkkd», based on `A`. Each test is one rule.
-/

namespace LexProof.ResolveTests

open LexProof

private def r (a : Nat) (k : Option Nat := none) : ClauseRef := { article := a, clause := k }
private def doc (id iss : String) (rank : Nat) (issued : Date) (inForce : Interval) : Doc :=
  { id := id, docType := .law, issuer := iss, rank := rank, rankSource := ⟨"L", .unit (r 1)⟩, issued := issued
  , inForce := inForce, inForceSource := ⟨id, .unit (r 9)⟩ }
private def from_ (d : Date) : Interval := { since := d }

private def docs : List Doc :=
  [ doc "L" "QH" 2 ⟨2020, 1, 1⟩ (from_ ⟨2020, 1, 1⟩), doc "L2" "QH" 2 ⟨2023, 1, 1⟩ (from_ ⟨2023, 1, 1⟩)
  , doc "D" "CP" 5 ⟨2021, 1, 1⟩ (from_ ⟨2021, 1, 1⟩)
  , doc "R" "CP" 5 ⟨2026, 5, 18⟩ { since := ⟨2026, 7, 1⟩, until? := some ⟨2027, 3, 1⟩ }
  , doc "A" "QH" 2 ⟨2025, 6, 24⟩ { since := ⟨2025, 6, 24⟩, until? := some ⟨2027, 3, 1⟩ }
  , doc "B" "BT" 8 ⟨2022, 1, 1⟩ (from_ ⟨2022, 1, 1⟩), doc "C" "BX" 8 ⟨2022, 1, 1⟩ (from_ ⟨2022, 1, 1⟩) ]

private def nrm (id : String) (m : Modality) : Norm :=
  { id := id, modality := m, act := "kinh_doanh", condition := .tt, exceptions := [], priority := none
  , source := { docId := "", docType := .law, effective := ⟨2020, 1, 1⟩, article := "Điều 1" }, references := [] }

private def xL : DocNorm := ⟨⟨"L", r 5 (some 11)⟩, nrm "L.5.11" .prohibition⟩
private def xL2 : DocNorm := ⟨⟨"L2", r 3⟩, nrm "L2.3" .permission⟩
private def xD : DocNorm := ⟨⟨"D", r 4⟩, nrm "D.4" .permission⟩
private def xR : DocNorm := ⟨⟨"R", r 2⟩, nrm "R.2" .permission⟩
private def xB : DocNorm := ⟨⟨"B", r 2⟩, nrm "B.2" .obligation⟩
private def xC : DocNorm := ⟨⟨"C", r 2⟩, nrm "C.2" .prohibition⟩

private def auth (stop : Date) : Relation :=
  .authorizesOverride ⟨"A", r 4 (some 2)⟩ "CP" 2 { since := ⟨2025, 6, 24⟩, until? := some stop } ["quyền cơ bản"]
    ["đã báo cáo Ủy ban Thường vụ Quốc hội"]
private def decl (basis : List DocId) : Relation :=
  .declaresPriority ⟨"R", r 7 (some 3)⟩ ["đkkd"] { since := ⟨2026, 7, 1⟩, until? := some ⟨2027, 3, 1⟩ } basis
private def tagL (ts : List DomainTag) : Relation := .tags ⟨"L", .unit (r 5)⟩ ⟨"L", r 5⟩ ts

private def mk (rels : List Relation) : Corpus := { docs := docs, rels := rels }
private def c0 : Corpus := mk [auth ⟨2027, 3, 1⟩, decl ["A"], tagL ["đkkd"]]
private def k : Nat := Date.key ⟨2026, 8, 1⟩

/-- Same document: Level 1 decides. -/
example : resolve c0 k xL xL = .levelOne := by decide
/-- A document missing from the corpus: unknown. -/
example : resolve c0 k xL ⟨⟨"Z", r 1⟩, nrm "Z" .permission⟩ = .unknown := by decide
/-- M1: the law beats the decree; X2 is reported on the decree. -/
example : resolve c0 k xL xD = .base (.wins .first .m1) := by decide +kernel
example : verdictFindings c0 xL xD (resolve c0 k xL xD) = [.hierarchy "D.4" "L.5.11"] := by decide +kernel
/-- M2: the later law of the same issuer wins; with no amends, X3 (implicit repeal). -/
example : resolve c0 k xL xL2 = .base (.wins .second .m2) := by decide +kernel
example : verdictFindings c0 xL xL2 (resolve c0 k xL xL2) = [.implicitRepeal "L.5.11" "L2.3"] := by decide +kernel
/-- … and no X3 when the later law says it amends the earlier unit. -/
example : verdictFindings (mk [.amends ⟨"L2", .unit (r 3)⟩ ⟨"L", r 5⟩ ⟨2023, 1, 1⟩]) xL xL2
    (resolve (mk []) k xL xL2) = [] := by decide +kernel
/-- Same rank, different issuers: no rule (X1). -/
example : resolve c0 k xB xC = .base .unresolved := by decide +kernel
/-- M4a: the resolution prevails over the law, with the authorization's unchecked conditions. -/
example : resolve c0 k xR xL = .winsCond .first ["đã báo cáo Ủy ban Thường vụ Quốc hội"] := by decide +kernel
example : resolve c0 k xL xR = .winsCond .second ["đã báo cáo Ủy ban Thường vụ Quốc hội"] := by decide +kernel
/-- The law's unit is in an excluded domain: the authorization does not fit; the bare declaration disagrees with
M1 (X4). -/
example : resolve (mk [auth ⟨2027, 3, 1⟩, decl ["A"], tagL ["đkkd", "quyền cơ bản"]]) k xR xL =
    .disagree .first (.wins .second .m1) := by decide +kernel
/-- No basis named: X4. -/
example : resolve (mk [auth ⟨2027, 3, 1⟩, decl [], tagL ["đkkd"]]) k xR xL = .disagree .first (.wins .second .m1) := by
  decide +kernel
/-- The authorization has ended before the declaration: X4. -/
example : resolve (mk [auth ⟨2027, 1, 1⟩, decl ["A"], tagL ["đkkd"]]) (Date.key ⟨2027, 1, 15⟩) xR xL =
    .disagree .first (.wins .second .m1) := by decide +kernel
/-- The declaration's scope does not cover the law's unit: M1, the law wins (no X4). -/
example : resolve (mk [auth ⟨2027, 3, 1⟩, decl ["A"], tagL ["khác"]]) k xR xL = .base (.wins .second .m1) := by
  decide +kernel
/-- Unlabelled unit: no priority at all (fail closed), M1. -/
example : resolve (mk [auth ⟨2027, 3, 1⟩, decl ["A"]]) k xR xL = .base (.wins .second .m1) := by decide +kernel

/-- Over the whole list: while `R` is in force its clash with `L` is a conditional win; `L` vs `D` is X2. -/
private def dns : List DocNorm := [xL, xD, xR]
example : crossFindings c0 k dns =
    [.hierarchy "D.4" "L.5.11", .conditional "R.2" "L.5.11" ["đã báo cáo Ủy ban Thường vụ Quốc hội"]] := by
  decide +kernel
/-- After `R` expires its norm is not in force: only X2 is left. -/
example : crossFindings c0 (Date.key ⟨2027, 3, 1⟩) dns = [.hierarchy "D.4" "L.5.11"] := by decide +kernel

/-! ### Standing of a change made by a lower document (`Verify/Standing.lean`) -/

private def susp : Relation :=
  .suspends ⟨"R", .unit (r 2)⟩ ⟨"L", r 5 (some 11)⟩ { since := ⟨2026, 7, 1⟩, until? := some ⟨2027, 3, 1⟩ }
private def based : Relation := .basedOn ⟨"R", .preamble⟩ "R" "A"
/-- A higher document acting on a lower one stands. -/
example : standing c0 k (.repeals ⟨"L", .unit (r 1)⟩ ⟨"D", r 4⟩ ⟨2022, 1, 1⟩) = .ok := by decide +kernel
/-- Lower on higher, based on a fitting authorization: stands with its conditions. -/
example : standing (mk [auth ⟨2027, 3, 1⟩, based, tagL ["đkkd"], susp]) k susp =
    .authorized ["đã báo cáo Ủy ban Thường vụ Quốc hội"] := by decide +kernel
/-- … not based on it: unauthorized. -/
example : standing (mk [auth ⟨2027, 3, 1⟩, tagL ["đkkd"], susp]) k susp = .unauthorized := by decide +kernel
/-- … target unlabelled: the excluded domains cannot be checked. -/
example : standing (mk [auth ⟨2027, 3, 1⟩, based, susp]) k susp = .unlabelled := by decide +kernel
/-- … acting document missing: unknown. -/
example : standing (mk []) k (.suspends ⟨"Z", .unit (r 1)⟩ ⟨"L", r 5⟩ { since := ⟨2026, 7, 1⟩ }) = .unknown := by
  decide +kernel
/-- Under `strict` the unauthorized suspension does not act; under `asStated` it does. -/
example : unitInForceR (mk [auth ⟨2027, 3, 1⟩, tagL ["đkkd"], susp]) .strict ⟨"L", r 5 (some 11)⟩ k = some true := by
  decide +kernel
example : unitInForceR (mk [auth ⟨2027, 3, 1⟩, tagL ["đkkd"], susp]) .asStated ⟨"L", r 5 (some 11)⟩ k = some false := by
  decide +kernel

end LexProof.ResolveTests
