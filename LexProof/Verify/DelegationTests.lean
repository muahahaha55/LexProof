import LexProof.Verify.Delegation

/-!
# Tests for `Verify/Delegation.lean` (ADR-0036 step S2)

Each finding kind on a small corpus: law `L` (issuer «QH») delegates atoms `a`, `b` to «CP»; decrees `D`
(issuer «CP») and `E` (issuer «BT») receive.
-/

namespace LexProof.DelegationTests

open LexProof

private def r (a : Nat) (k : Option Nat := none) : ClauseRef := { article := a, clause := k }
private def doc (id iss : String) (since : Date) : Doc :=
  { id := id, docType := .law, issuer := iss, rank := 2, rankSource := ⟨"L", .unit (r 1)⟩, issued := since
  , inForce := { since := since }, inForceSource := ⟨id, .unit (r 9)⟩ }
private def aA : AtomRef := ⟨"L", "a"⟩
private def aB : AtomRef := ⟨"L", "b"⟩
private def aC : AtomRef := ⟨"L", "c"⟩
private def g : Relation := .delegates "g" ⟨"L", r 5 (some 2)⟩ "CP" [aA, aB]
private def docs : List Doc := [doc "L" "QH" ⟨2020, 1, 1⟩, doc "D" "CP" ⟨2021, 1, 1⟩, doc "E" "BT" ⟨2021, 1, 1⟩]
private def mk (rs : List Relation) : Corpus := { docs := docs, rels := g :: rs }

/-- No receiver yet: dangling. -/
example : delegFindings (mk [.details ⟨"D", r 3⟩ (some "g") [aA, aB]]) 20200601 = [.dangling "g"] := by
  decide +kernel
/-- Receiver in force, both atoms given: nothing. -/
example : delegFindings (mk [.details ⟨"D", r 3⟩ (some "g") [aA, aB]]) 20210601 = [] := by decide +kernel
/-- One atom given by no receiver: atomUnfilled. -/
example : delegFindings (mk [.details ⟨"D", r 3⟩ (some "g") [aA]]) 20210601 = [.atomUnfilled "g" aB] := by
  decide +kernel
/-- An atom outside the delegated scope: outsideScope (and `b` stays unfilled). -/
example : delegFindings (mk [.details ⟨"D", r 3⟩ (some "g") [aA, aC]]) 20210601 =
    [.atomUnfilled "g" aB, .outsideScope ⟨"D", r 3⟩ "g" aC] := by decide +kernel
/-- A receiver issued by someone not delegated to: wrongIssuer. -/
example : delegFindings (mk [.details ⟨"E", r 3⟩ (some "g") [aA, aB]]) 20210601 =
    [.wrongIssuer ⟨"E", r 3⟩ "g" "BT"] := by decide +kernel
/-- A receiver citing a delegation that does not exist: unknownDeleg (and `g` is dangling). -/
example : delegFindings (mk [.details ⟨"D", r 3⟩ (some "h") [aA]]) 20210601 =
    [.dangling "g", .unknownDeleg ⟨"D", r 3⟩ "h"] := by decide +kernel
/-- A receiver in a document not in the corpus: its status is unknown, it receives nothing. -/
example : delegFindings (mk [.details ⟨"Z", r 3⟩ (some "g") [aA, aB]]) 20210601 =
    [.unknownStatus ⟨"Z", r 3⟩, .dangling "g"] := by decide +kernel
/-- A repealed delegating unit is not dangling. -/
example : delegFindings (mk [.repeals ⟨"L", .unit (r 9)⟩ ⟨"L", r 5⟩ ⟨2020, 3, 1⟩]) 20200601 = [] := by
  decide +kernel
/-- A scope atom missing from the table is a data finding. -/
example : (validateDelegations (mk []) (fun _ => ["a"])).length = 1 := by decide +kernel

end LexProof.DelegationTests
