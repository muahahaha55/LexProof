import LexProof.Verify.Timeline

/-!
# Level 2, step S2: delegation interface of a law and its implementation by lower documents (ADR-0036 §2, §6; I1)

A law's units that say «Chính phủ quy định …» form an **interface** (`delegates`): each names the issuer it
delegates to and the encoded open atoms whose content it hands over. Lower documents' units that give that
content (`details`) are the **implementation**. At a date key `k`, using `unitInForce` of step S1:

* **X5 `dangling`**: a delegating unit in force at `k` that no unit in force at `k` receives — *in the corpus*.
  A receiver outside the corpus is not seen; the finding says «trong kho», never «không có».
* **X5 `atomUnfilled`**: a delegation that has a receiver, but one of its scoped atoms is given by none.
* **X6 `outsideScope`**: a receiving unit gives an atom that the delegation it cites does not hand over.
* **X6 `wrongIssuer`**: the receiving document's issuer is not the one delegated to.
* `unknownDeleg`: a receiving unit cites a delegation id that does not exist (data error, fail closed).
* `unanchored` (reported apart, **not** a defect): a unit that its own document says details the law, with no
  delegating unit identified; it may rest on the issuer's general power (the law on legal documents), which this
  module does not check.
* `unknownStatus`: a unit whose status at `k` is unknown; every other finding about it is then withheld.

Proved here: each finding kind is exactly its definition (`mem_dangling_iff`, `mem_outsideScope_iff`), and the
findings are constant between breakpoints (`delegFindings_congr`, `delegFindings_window`), so a window is fully
described by its representatives (L2-a carried to findings).

Not done here: the **content** of a filling (the lower document's condition substituted for the open atom) — that
needs the lower document encoded and reviewed (step S2b); conflicts between documents (S3).
-/

namespace LexProof

structure Deleg where
  id : String
  unit : UnitRef
  to : IssuerId
  scope : List AtomRef
  deriving Repr, DecidableEq

structure Det where
  unit : UnitRef
  fills : Option String
  atoms : List AtomRef
  deriving Repr, DecidableEq

def Corpus.delegs (c : Corpus) : List Deleg :=
  c.rels.filterMap fun
    | .delegates id u to sc => some ⟨id, u, to, sc⟩
    | _ => none

def Corpus.dets (c : Corpus) : List Det :=
  c.rels.filterMap fun
    | .details u f a => some ⟨u, f, a⟩
    | _ => none

inductive DelegFinding
  | dangling (deleg : String)
  | atomUnfilled (deleg : String) (atom : AtomRef)
  | outsideScope (unit : UnitRef) (deleg : String) (atom : AtomRef)
  | wrongIssuer (unit : UnitRef) (deleg : String) (issuer : IssuerId)
  | unknownDeleg (unit : UnitRef) (deleg : String)
  | unanchored (unit : UnitRef)
  | unknownStatus (unit : UnitRef)
  deriving Repr, DecidableEq

/-- `st u = some true`: unit `u` has effect (S1's `unitInForce` at one date key). -/
abbrev Status := UnitRef → Option Bool

def isOn (st : Status) (u : UnitRef) : Bool := st u == some true

/-- Receiving units in force for delegation `id`. -/
def receivers (c : Corpus) (st : Status) (id : String) : List Det :=
  c.dets.filter fun d => d.fills == some id && isOn st d.unit

def danglingWith (c : Corpus) (st : Status) : List DelegFinding :=
  c.delegs.filterMap fun d =>
    if isOn st d.unit && (receivers c st d.id).isEmpty then some (.dangling d.id) else none

def atomUnfilledWith (c : Corpus) (st : Status) : List DelegFinding :=
  c.delegs.flatMap fun d =>
    if isOn st d.unit && !(receivers c st d.id).isEmpty then
      (d.scope.filter fun a => !(receivers c st d.id).any (fun r => r.atoms.contains a)).map (.atomUnfilled d.id)
    else []

/-- Findings about one receiving unit in force. -/
def detFindings (c : Corpus) (d : Det) : List DelegFinding :=
  match d.fills with
  | none => [.unanchored d.unit]
  | some id =>
    match c.delegs.find? (fun g => g.id == id) with
    | none => [.unknownDeleg d.unit id]
    | some g =>
      (match c.docs.find? (fun x => x.id == d.unit.doc) with
        | some doc => if doc.issuer == g.to then [] else [.wrongIssuer d.unit id doc.issuer]
        | none => []) ++
      (d.atoms.filter (fun a => !g.scope.contains a)).map (.outsideScope d.unit id)

def outsideScopeWith (c : Corpus) (st : Status) : List DelegFinding :=
  (c.dets.filter fun d => isOn st d.unit).flatMap (detFindings c)

def unknownWith (c : Corpus) (st : Status) : List DelegFinding :=
  ((c.delegs.map (·.unit)) ++ (c.dets.map (·.unit))).filterMap fun u =>
    if st u == none then some (.unknownStatus u) else none

def delegFindingsWith (c : Corpus) (st : Status) : List DelegFinding :=
  unknownWith c st ++ danglingWith c st ++ atomUnfilledWith c st ++ outsideScopeWith c st

/-- All delegation findings at date key `k`. -/
def delegFindings (c : Corpus) (k : Nat) : List DelegFinding :=
  delegFindingsWith c (fun u => unitInForce c u k)

/-- X5 `dangling` is exactly: a delegation whose unit is in force, and no receiving unit in force cites it. -/
theorem mem_dangling_iff (c : Corpus) (st : Status) (id : String) :
    DelegFinding.dangling id ∈ danglingWith c st ↔
      ∃ d ∈ c.delegs, d.id = id ∧ st d.unit = some true ∧
        ∀ r ∈ c.dets, r.fills = some id → st r.unit ≠ some true := by
  simp only [danglingWith, List.mem_filterMap]
  constructor
  · rintro ⟨d, hd, hif⟩
    by_cases hc : (isOn st d.unit && (receivers c st d.id).isEmpty) = true
    · simp only [hc, ↓reduceIte] at hif
      cases hif
      simp only [Bool.and_eq_true, isOn, beq_iff_eq, List.isEmpty_iff, receivers,
        List.filter_eq_nil_iff, Bool.and_eq_true, not_and] at hc
      refine ⟨d, hd, rfl, hc.1, fun r hr hf hon => ?_⟩
      exact hc.2 r hr (by simp [hf]) (by simp [hon])
    · simp only [hc] at hif; cases hif
  · rintro ⟨d, hd, rfl, hon, hnone⟩
    refine ⟨d, hd, ?_⟩
    have hc : (isOn st d.unit && (receivers c st d.id).isEmpty) = true := by
      simp only [Bool.and_eq_true, isOn, beq_iff_eq, List.isEmpty_iff, receivers,
        List.filter_eq_nil_iff, Bool.and_eq_true, not_and]
      exact ⟨hon, fun r hr hf hon' => hnone r hr (by simpa using hf) (by simpa using hon')⟩
    simp only [hc, ↓reduceIte]

/-- X6 `outsideScope` is exactly: a receiving unit in force cites an existing delegation and gives an atom
outside its scope. -/
theorem mem_outsideScope_iff (c : Corpus) (st : Status) (u : UnitRef) (id : String) (a : AtomRef) :
    DelegFinding.outsideScope u id a ∈ outsideScopeWith c st ↔
      ∃ d ∈ c.dets, d.unit = u ∧ st u = some true ∧ d.fills = some id ∧ a ∈ d.atoms ∧
        ∃ g, c.delegs.find? (fun g => g.id == id) = some g ∧ a ∉ g.scope := by
  simp only [outsideScopeWith, List.mem_flatMap, List.mem_filter, isOn, beq_iff_eq]
  constructor
  · rintro ⟨d, ⟨hd, hon⟩, hm⟩
    unfold detFindings at hm
    cases hf : d.fills with
    | none => simp [hf] at hm
    | some id' =>
      rw [hf] at hm
      dsimp only at hm
      cases hg : c.delegs.find? (fun g => g.id == id') with
      | none => simp [hg] at hm
      | some g =>
        rw [hg] at hm
        dsimp only at hm
        simp only [List.mem_append, List.mem_map, List.mem_filter] at hm
        rcases hm with hm | ⟨a', ⟨ha', hns⟩, he⟩
        · split at hm
          · split at hm <;> simp at hm
          · simp at hm
        · cases he
          exact ⟨d, hd, rfl, hon, hf, ha', g, hg, by simpa using hns⟩
  · rintro ⟨d, hd, rfl, hon, hf, ha, g, hg, hns⟩
    refine ⟨d, ⟨hd, hon⟩, ?_⟩
    unfold detFindings
    rw [hf]
    dsimp only
    rw [hg]
    dsimp only
    simp only [List.mem_append, List.mem_map, List.mem_filter]
    exact Or.inr ⟨a, ⟨ha, by simpa using hns⟩, rfl⟩

/-- **L2-a for delegation findings.** Inside one segment the findings do not change. -/
theorem delegFindings_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂) :
    delegFindings c k₁ = delegFindings c k₂ := by
  have hst : (fun u => unitInForce c u k₁) = (fun u => unitInForce c u k₂) :=
    funext (unitInForce_congr h)
  simp only [delegFindings, hst]

/-- Every day of a window has the findings of one of its representatives. -/
theorem delegFindings_window (c : Corpus) (w : Window) {k : Nat}
    (h1 : w.start.key ≤ k) (h2 : k < w.stop.key) :
    ∃ r ∈ w.reps c.breakpoints, delegFindings c k = delegFindings c r := by
  obtain ⟨r, hr, hseg⟩ := window_complete w c.breakpoints h1 h2
  exact ⟨r, hr, (delegFindings_congr hseg).symm⟩

/-- Data findings on the delegation relations: duplicate ids, and scope atoms that are not in their document's
atom table (`atomsOf doc` lists the atom names of `doc`). Empty is required before findings are shown. -/
def validateDelegations (c : Corpus) (atomsOf : DocId → List String) : List String :=
  let ids := c.delegs.map (·.id)
  (c.delegs.filter (fun d => (ids.filter (· == d.id)).length > 1)).map (fun d => s!"ủy quyền «{d.id}»: mã trùng") ++
  c.delegs.flatMap (fun d => d.scope.filterMap fun a =>
    if a.doc != d.unit.doc then some s!"ủy quyền «{d.id}»: atom «{a.name}» thuộc văn bản khác «{a.doc}»"
    else if (atomsOf a.doc).contains a.name then none
    else some s!"ủy quyền «{d.id}»: atom «{a.name}» không có trong bảng atom của «{a.doc}»")

end LexProof
