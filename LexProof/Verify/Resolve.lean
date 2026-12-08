import LexProof.Verify.Timeline
import LexProof.Verify.Conflict

/-!
# Level 2, step S3: conflicts between documents and the collision rules (ADR-0036 §5)

**L2-b (projection).** `mem_sliceAt`, `crossConflict_iff_slice`: two placed norms clash across documents at
`(π, s)` and date key `k` exactly when both are in the slice at `k` and they clash at Level 1 there. So the Level 1
checker run on the slice finds exactly the cross-document clashes.

**Resolution.** For a clashing pair `x`, `y` of *different* documents, `resolve` applies, in this order:

1. **M4a** (authorized override): a `declaresPriority` of `x`'s document, in force at `k`, whose scope covers a
   label of `y`'s unit, based on a document with an `authorizesOverride` that, at `k`, lets `x`'s issuer adjust
   documents of `y`'s rank, and does not exclude a label of `y`'s unit → `x` **wins with conditions** (the
   authorization's facts outside the texts, never checked). If both sides have one → unresolved.
2. **M1**: different ranks → the higher (smaller rank) wins.
3. **M2**: same issuer and rank → the later issued wins; same date → unresolved.
4. Otherwise → unresolved (**X1**).
5. **M4b** (a bare `declaresPriority` of one side, no valid authorization): if it picks the winner the steps above
   picked, nothing changes; otherwise → **X4** `disagree`, with both readings. It never decides alone.

Same-document pairs are Level 1's (`levelOne`); a document missing from the corpus gives `unknown` (fail closed).

**L2-c (resolution is what it says).** `resolve_m1`, `resolve_m2`, `resolve_winsCond`, `resolve_disagree`,
`resolve_unresolved`: each verdict implies the facts of its rule.

**Findings** (`verdictFindings`): X1 `unresolved`, X2 `hierarchy` (M1 decided: the lower document clashes with the
higher one), X3 `implicitRepeal` (M2 decided with no `amends`/`repeals` from the later document onto the earlier
unit), X4 `disagree`. No finding says a document is invalid.

S3 here is generic: it is exercised on synthetic corpora (`Verify/ResolveTests.lean`). Applying it to Luật 44 with
Nghị quyết 66.18 needs reviewed labels and the answers to Q11, Q14, Q15.
-/

namespace LexProof

/-! ## L2-b: projection -/

theorem mem_sliceAt {c : Corpus} {k : Nat} :
    ∀ {dns : List DocNorm} {l : List Norm}, sliceAt c k dns = some l →
      ∀ n, n ∈ l ↔ ∃ dn ∈ dns, dn.norm = n ∧ unitInForce c dn.unit k = some true
  | [], l, h, n => by
    simp only [sliceAt, Option.some.injEq] at h; subst h; simp
  | dn :: rest, l, h, n => by
    simp only [sliceAt] at h
    cases hu : unitInForce c dn.unit k with
    | none => simp [hu] at h
    | some b =>
      cases hr : sliceAt c k rest with
      | none => simp [hu, hr] at h
      | some l' =>
        simp only [hu, hr, Option.some.injEq] at h
        subst h
        have ih := mem_sliceAt hr n
        cases b with
        | true =>
          simp only [↓reduceIte]
          constructor
          · intro hn
            rcases List.mem_cons.mp hn with rfl | hn'
            · exact ⟨dn, List.mem_cons_self, rfl, hu⟩
            · obtain ⟨d, hd, h1, h2⟩ := ih.mp hn'
              exact ⟨d, List.mem_cons_of_mem _ hd, h1, h2⟩
          · rintro ⟨d, hd, h1, h2⟩
            rcases List.mem_cons.mp hd with rfl | hd'
            · exact List.mem_cons.mpr (Or.inl h1.symm)
            · exact List.mem_cons_of_mem _ (ih.mpr ⟨d, hd', h1, h2⟩)
        | false =>
          simp only [Bool.false_eq_true, ↓reduceIte]
          constructor
          · intro hn
            obtain ⟨d, hd, h1, h2⟩ := ih.mp hn
            exact ⟨d, List.mem_cons_of_mem _ hd, h1, h2⟩
          · rintro ⟨d, hd, h1, h2⟩
            rcases List.mem_cons.mp hd with rfl | hd'
            · rw [hu] at h2; cases h2
            · exact ih.mpr ⟨d, hd', h1, h2⟩

/-- A clash across documents at `(π, s)` and date key `k`: both units in force, and a Level 1 conflict. -/
def CrossConflict {S P : Type} (c : Corpus) (A : Atoms S P) (k : Nat) (x y : DocNorm) (π : P) (s : S) : Prop :=
  unitInForce c x.unit k = some true ∧ unitInForce c y.unit k = some true ∧ Conflict A x.norm y.norm π s

/-- **L2-b.** On a known slice, the Level 1 conflicts between its norms are exactly the cross-document clashes. -/
theorem crossConflict_iff_slice {S P : Type} {c : Corpus} {A : Atoms S P} {k : Nat} {dns : List DocNorm}
    {l : List Norm} (h : sliceAt c k dns = some l) (n₁ n₂ : Norm) (π : P) (s : S) :
    (∃ x ∈ dns, ∃ y ∈ dns, x.norm = n₁ ∧ y.norm = n₂ ∧ CrossConflict c A k x y π s) ↔
      (n₁ ∈ l ∧ n₂ ∈ l ∧ Conflict A n₁ n₂ π s) := by
  rw [mem_sliceAt h n₁, mem_sliceAt h n₂]
  constructor
  · rintro ⟨x, hx, y, hy, rfl, rfl, hx1, hy1, hc⟩
    exact ⟨⟨x, hx, rfl, hx1⟩, ⟨y, hy, rfl, hy1⟩, hc⟩
  · rintro ⟨⟨x, hx, rfl, hx1⟩, ⟨y, hy, rfl, hy1⟩, hc⟩
    exact ⟨x, hx, y, hy, rfl, rfl, hx1, hy1, hc⟩

/-! ## Resolution -/

def Corpus.docOf (c : Corpus) (d : DocId) : Option Doc := c.docs.find? (fun x => x.id == d)

/-- Labels of a unit: those of every `tags` relation on it or on a unit containing it. -/
def Corpus.tagsOf (c : Corpus) (u : UnitRef) : List DomainTag :=
  c.rels.flatMap fun
    | .tags _ t ts => if t.covers u then ts else []
    | _ => []

def isOnAt (c : Corpus) (k : Nat) (u : UnitRef) : Bool := unitInForce c u k == some true

/-- The unchecked conditions of an authorization that lets `x`'s document prevail over `y`'s unit at `k`, if
some declaration of `x`'s document and some authorization it is based on fit (M4a). -/
def m4a (c : Corpus) (k : Nat) (x y : DocNorm) (dx dy : Doc) : Option (List String) :=
  let ty := c.tagsOf y.unit
  let auths : List (List String) := c.rels.flatMap fun
    | .declaresPriority u scope during basis =>
      if u.doc == x.unit.doc && isOnAt c k u && during.containsKey k && scope.any (ty.contains ·) then
        c.rels.filterMap fun
          | .authorizesOverride a grantee over window excluded conds =>
            if basis.contains a.doc && isOnAt c k a && grantee == dx.issuer && window.containsKey k &&
                decide (over ≤ dy.rank) && ((c.docOf a.doc).any fun da => decide (da.rank ≤ dy.rank)) &&
                !excluded.any (ty.contains ·) then some conds else none
          | _ => none
      else []
    | _ => []
  auths.head?

/-- A declaration of `x`'s document, in force at `k`, whose scope covers a label of `y`'s unit (M4a or M4b). -/
def declares (c : Corpus) (k : Nat) (x y : DocNorm) : Bool :=
  let ty := c.tagsOf y.unit
  c.rels.any fun
    | .declaresPriority u scope during _ =>
      u.doc == x.unit.doc && isOnAt c k u && during.containsKey k && scope.any (ty.contains ·)
    | _ => false

inductive Side | first | second
  deriving Repr, DecidableEq

inductive Rule | m1 | m2
  deriving Repr, DecidableEq

inductive Base
  | wins (side : Side) (rule : Rule)
  | unresolved
  deriving Repr, DecidableEq

inductive Verdict
  | levelOne
  | unknown
  | base (b : Base)
  | winsCond (side : Side) (unchecked : List String)
  | disagree (withM4b : Side) (without : Base)
  deriving Repr, DecidableEq

/-- M1, then M2, then unresolved. -/
def baseRule (dx dy : Doc) : Base :=
  if dx.rank < dy.rank then .wins .first .m1
  else if dy.rank < dx.rank then .wins .second .m1
  else if dx.issuer == dy.issuer then
    (if dy.issued.key < dx.issued.key then .wins .first .m2
     else if dx.issued.key < dy.issued.key then .wins .second .m2
     else .unresolved)
  else .unresolved

/-- Apply a bare declaration (M4b) on top of the base verdict. -/
def withM4b (bx bY : Bool) (b : Base) : Verdict :=
  if bx && !bY then (match b with | .wins .first _ => .base b | _ => .disagree .first b)
  else if bY && !bx then (match b with | .wins .second _ => .base b | _ => .disagree .second b)
  else .base b

def resolve (c : Corpus) (k : Nat) (x y : DocNorm) : Verdict :=
  if x.unit.doc == y.unit.doc then .levelOne else
  match c.docOf x.unit.doc, c.docOf y.unit.doc with
  | some dx, some dy =>
    match m4a c k x y dx dy, m4a c k y x dy dx with
    | some cs, none => .winsCond .first cs
    | none, some cs => .winsCond .second cs
    | some _, some _ => .base .unresolved
    | none, none => withM4b (declares c k x y) (declares c k y x) (baseRule dx dy)
  | _, _ => .unknown

/-! ## L2-c: each verdict implies the facts of its rule -/

private theorem baseRule_m1 {dx dy : Doc} (h : baseRule dx dy = .wins .first .m1) : dx.rank < dy.rank := by
  unfold baseRule at h
  by_cases h1 : dx.rank < dy.rank
  · exact h1
  · by_cases h2 : dy.rank < dx.rank
    · simp [h1, h2] at h
    · by_cases h3 : (dx.issuer == dy.issuer) = true
      · by_cases h4 : dy.issued.key < dx.issued.key
        · simp [h1, h2, h3, h4] at h
        · by_cases h5 : dx.issued.key < dy.issued.key <;> simp [h1, h2, h3, h4, h5] at h
      · simp [h1, h2, h3] at h

private theorem baseRule_m1' {dx dy : Doc} (h : baseRule dx dy = .wins .second .m1) : dy.rank < dx.rank := by
  unfold baseRule at h
  by_cases h1 : dx.rank < dy.rank
  · simp [h1] at h
  · by_cases h2 : dy.rank < dx.rank
    · exact h2
    · by_cases h3 : (dx.issuer == dy.issuer) = true
      · by_cases h4 : dy.issued.key < dx.issued.key
        · simp [h1, h2, h3, h4] at h
        · by_cases h5 : dx.issued.key < dy.issued.key <;> simp [h1, h2, h3, h4, h5] at h
      · simp [h1, h2, h3] at h

private theorem baseRule_m2 {dx dy : Doc} (h : baseRule dx dy = .wins .first .m2) :
    dx.rank = dy.rank ∧ dx.issuer = dy.issuer ∧ dy.issued.key < dx.issued.key := by
  unfold baseRule at h
  by_cases h1 : dx.rank < dy.rank
  · simp [h1] at h
  · by_cases h2 : dy.rank < dx.rank
    · simp [h1, h2] at h
    · by_cases h3 : (dx.issuer == dy.issuer) = true
      · by_cases h4 : dy.issued.key < dx.issued.key
        · exact ⟨by omega, by simpa using h3, h4⟩
        · by_cases h5 : dx.issued.key < dy.issued.key <;> simp [h1, h2, h3, h4, h5] at h
      · simp [h1, h2, h3] at h

private theorem baseRule_unres {dx dy : Doc} (h : baseRule dx dy = .unresolved) :
    dx.rank = dy.rank ∧ (dx.issuer ≠ dy.issuer ∨ dx.issued.key = dy.issued.key) := by
  unfold baseRule at h
  by_cases h1 : dx.rank < dy.rank
  · simp [h1] at h
  · by_cases h2 : dy.rank < dx.rank
    · simp [h1, h2] at h
    · by_cases h3 : (dx.issuer == dy.issuer) = true
      · by_cases h4 : dy.issued.key < dx.issued.key
        · simp [h1, h2, h3, h4] at h
        · by_cases h5 : dx.issued.key < dy.issued.key
          · simp [h1, h2, h3, h4, h5] at h
          · exact ⟨by omega, Or.inr (by omega)⟩
      · exact ⟨by omega, Or.inl (by simpa using h3)⟩

private theorem withM4b_base {bx bY : Bool} {b b' : Base} (h : withM4b bx bY b = .base b') : b' = b := by
  unfold withM4b at h
  split at h
  · split at h <;> first | (cases h; rfl) | cases h
  · split at h
    · split at h <;> first | (cases h; rfl) | cases h
    · cases h; rfl

private theorem withM4b_disagree {bx bY : Bool} {b b' : Base} {s : Side} (h : withM4b bx bY b = .disagree s b') :
    b' = b ∧ ((s = .first ∧ bx = true ∧ bY = false ∧ ∀ r, b ≠ .wins .first r) ∨
              (s = .second ∧ bY = true ∧ bx = false ∧ ∀ r, b ≠ .wins .second r)) := by
  unfold withM4b at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at hc
    split at h
    · cases h
    · rename_i hb; cases h
      exact ⟨rfl, Or.inl ⟨rfl, hc.1, hc.2, fun r hr => hb r hr⟩⟩
  · split at h
    · rename_i _ hc
      simp only [Bool.and_eq_true, Bool.not_eq_true'] at hc
      split at h
      · cases h
      · rename_i hb; cases h
        exact ⟨rfl, Or.inr ⟨rfl, hc.1, hc.2, fun r hr => hb r hr⟩⟩
    · cases h

/-- Shape of `resolve` once both documents are found and no M4a fits. -/
private theorem resolve_none_none {c : Corpus} {k : Nat} {x y : DocNorm} {v : Verdict}
    (h : resolve c k x y = v) (hv : v ≠ .levelOne) (hu : v ≠ .unknown) (hc : ∀ s cs, v ≠ .winsCond s cs) :
    ∃ dx dy, c.docOf x.unit.doc = some dx ∧ c.docOf y.unit.doc = some dy ∧ x.unit.doc ≠ y.unit.doc ∧
      ((m4a c k x y dx dy = none ∧ m4a c k y x dy dx = none ∧
        v = withM4b (declares c k x y) (declares c k y x) (baseRule dx dy)) ∨
       ((m4a c k x y dx dy).isSome ∧ (m4a c k y x dy dx).isSome ∧ v = .base .unresolved)) := by
  unfold resolve at h
  split at h
  · exact absurd h.symm hv
  · rename_i hne
    split at h
    · rename_i dx dy hdx hdy
      refine ⟨dx, dy, hdx, hdy, by simpa using hne, ?_⟩
      split at h
      · exact absurd h.symm (hc _ _)
      · exact absurd h.symm (hc _ _)
      · rename_i h1 h2; exact Or.inr ⟨by simp [h1], by simp [h2], h.symm⟩
      · rename_i h1 h2; exact Or.inl ⟨h1, h2, h.symm⟩
    · exact absurd h.symm hu

/-- **L2-c, M1.** A win by M1 means the winner's document has the strictly higher rank. -/
theorem resolve_m1 {c : Corpus} {k : Nat} {x y : DocNorm} (h : resolve c k x y = .base (.wins .first .m1)) :
    ∃ dx dy, c.docOf x.unit.doc = some dx ∧ c.docOf y.unit.doc = some dy ∧ dx.rank < dy.rank := by
  obtain ⟨dx, dy, hdx, hdy, -, hcase⟩ := resolve_none_none h (by simp) (by simp) (by simp)
  rcases hcase with ⟨-, -, hv⟩ | ⟨-, -, hv⟩
  · exact ⟨dx, dy, hdx, hdy, baseRule_m1 (withM4b_base hv.symm).symm⟩
  · cases hv

theorem resolve_m1' {c : Corpus} {k : Nat} {x y : DocNorm} (h : resolve c k x y = .base (.wins .second .m1)) :
    ∃ dx dy, c.docOf x.unit.doc = some dx ∧ c.docOf y.unit.doc = some dy ∧ dy.rank < dx.rank := by
  obtain ⟨dx, dy, hdx, hdy, -, hcase⟩ := resolve_none_none h (by simp) (by simp) (by simp)
  rcases hcase with ⟨-, -, hv⟩ | ⟨-, -, hv⟩
  · exact ⟨dx, dy, hdx, hdy, baseRule_m1' (withM4b_base hv.symm).symm⟩
  · cases hv

/-- **L2-c, M2.** A win by M2 means same rank, same issuer, and the winner issued later. -/
theorem resolve_m2 {c : Corpus} {k : Nat} {x y : DocNorm} (h : resolve c k x y = .base (.wins .first .m2)) :
    ∃ dx dy, c.docOf x.unit.doc = some dx ∧ c.docOf y.unit.doc = some dy ∧
      dx.rank = dy.rank ∧ dx.issuer = dy.issuer ∧ dy.issued.key < dx.issued.key := by
  obtain ⟨dx, dy, hdx, hdy, -, hcase⟩ := resolve_none_none h (by simp) (by simp) (by simp)
  rcases hcase with ⟨-, -, hv⟩ | ⟨-, -, hv⟩
  · exact ⟨dx, dy, hdx, hdy, baseRule_m2 (withM4b_base hv.symm).symm⟩
  · cases hv

/-- **L2-c, M4a.** A conditional win means an authorization fits, and the conditions are exactly its own. -/
theorem resolve_winsCond {c : Corpus} {k : Nat} {x y : DocNorm} {cs : List String}
    (h : resolve c k x y = .winsCond .first cs) :
    ∃ dx dy, c.docOf x.unit.doc = some dx ∧ c.docOf y.unit.doc = some dy ∧
      m4a c k x y dx dy = some cs ∧ m4a c k y x dy dx = none := by
  unfold resolve at h
  split at h
  · cases h
  · split at h
    · rename_i dx dy hdx hdy
      split at h
      · rename_i h1 h2; cases h; exact ⟨dx, dy, hdx, hdy, h1, h2⟩
      · cases h
      · cases h
      · exact absurd h (by unfold withM4b; split <;> (try split) <;> (try split) <;> simp)
    · cases h

/-- **L2-c, X4.** A disagreement means: no authorization fits, one side alone declares priority over the other's
unit, and the base rules (M1, M2) do not pick that side. -/
theorem resolve_disagree {c : Corpus} {k : Nat} {x y : DocNorm} {b : Base}
    (h : resolve c k x y = .disagree .first b) :
    ∃ dx dy, c.docOf x.unit.doc = some dx ∧ c.docOf y.unit.doc = some dy ∧
      m4a c k x y dx dy = none ∧ m4a c k y x dy dx = none ∧
      declares c k x y = true ∧ declares c k y x = false ∧ b = baseRule dx dy ∧ ∀ r, b ≠ .wins .first r := by
  obtain ⟨dx, dy, hdx, hdy, -, hcase⟩ := resolve_none_none h (by simp) (by simp) (by simp)
  rcases hcase with ⟨h1, h2, hv⟩ | ⟨-, -, hv⟩
  · obtain ⟨hb, hside⟩ := withM4b_disagree hv.symm
    rcases hside with ⟨-, hx, hy, hr⟩ | ⟨hs, -⟩
    · exact ⟨dx, dy, hdx, hdy, h1, h2, hx, hy, hb, hb ▸ hr⟩
    · cases hs
  · cases hv

/-- **L2-c, X1.** Unresolved means: both sides have a fitting authorization, or neither and no rule decides
(same rank, and different issuers or the same issue date) and no single bare declaration. -/
theorem resolve_unresolved {c : Corpus} {k : Nat} {x y : DocNorm} (h : resolve c k x y = .base .unresolved) :
    ∃ dx dy, c.docOf x.unit.doc = some dx ∧ c.docOf y.unit.doc = some dy ∧
      (((m4a c k x y dx dy).isSome ∧ (m4a c k y x dy dx).isSome) ∨
       (dx.rank = dy.rank ∧ (dx.issuer ≠ dy.issuer ∨ dx.issued.key = dy.issued.key))) := by
  obtain ⟨dx, dy, hdx, hdy, -, hcase⟩ := resolve_none_none h (by simp) (by simp) (by simp)
  rcases hcase with ⟨-, -, hv⟩ | ⟨h1, h2, -⟩
  · exact ⟨dx, dy, hdx, hdy, Or.inr (baseRule_unres (withM4b_base hv.symm).symm)⟩
  · exact ⟨dx, dy, hdx, hdy, Or.inl ⟨h1, h2⟩⟩

/-! ## L2-c, converse: when a rule's conditions hold, `resolve` returns that rule's verdict -/

private theorem resolve_eq_base {c : Corpus} {k : Nat} {x y : DocNorm} {dx dy : Doc}
    (hne : x.unit.doc ≠ y.unit.doc) (hx : c.docOf x.unit.doc = some dx) (hy : c.docOf y.unit.doc = some dy)
    (h1 : m4a c k x y dx dy = none) (h2 : m4a c k y x dy dx = none) :
    resolve c k x y = withM4b (declares c k x y) (declares c k y x) (baseRule dx dy) := by
  have hb : (x.unit.doc == y.unit.doc) = false := by simpa using hne
  simp only [resolve, hb, Bool.false_eq_true, ↓reduceIte, hx, hy, h1, h2]

private theorem withM4b_first {bx bY : Bool} {r : Rule} (h : bY = true → bx = true) :
    withM4b bx bY (.wins .first r) = .base (.wins .first r) := by
  cases bx <;> cases bY <;> simp_all [withM4b]

/-- M1 applies (no authorized override, no bare declaration for the other side only) ⇒ the higher rank wins. -/
theorem resolve_of_m1 {c : Corpus} {k : Nat} {x y : DocNorm} {dx dy : Doc}
    (hne : x.unit.doc ≠ y.unit.doc) (hx : c.docOf x.unit.doc = some dx) (hy : c.docOf y.unit.doc = some dy)
    (h1 : m4a c k x y dx dy = none) (h2 : m4a c k y x dy dx = none)
    (hd : declares c k y x = true → declares c k x y = true) (hr : dx.rank < dy.rank) :
    resolve c k x y = .base (.wins .first .m1) := by
  have hbase : baseRule dx dy = .wins .first .m1 := by simp [baseRule, hr]
  rw [resolve_eq_base hne hx hy h1 h2, hbase, withM4b_first hd]

/-- M2 applies (same rank and issuer, issued later) ⇒ the later document wins. -/
theorem resolve_of_m2 {c : Corpus} {k : Nat} {x y : DocNorm} {dx dy : Doc}
    (hne : x.unit.doc ≠ y.unit.doc) (hx : c.docOf x.unit.doc = some dx) (hy : c.docOf y.unit.doc = some dy)
    (h1 : m4a c k x y dx dy = none) (h2 : m4a c k y x dy dx = none)
    (hd : declares c k y x = true → declares c k x y = true)
    (hr : dx.rank = dy.rank) (hi : dx.issuer = dy.issuer) (ht : dy.issued.key < dx.issued.key) :
    resolve c k x y = .base (.wins .first .m2) := by
  have hbase : baseRule dx dy = .wins .first .m2 := by simp [baseRule, hr, hi, ht]
  rw [resolve_eq_base hne hx hy h1 h2, hbase, withM4b_first hd]

/-- Only one side has a fitting authorization ⇒ it wins, with exactly that authorization's conditions. -/
theorem resolve_of_m4a {c : Corpus} {k : Nat} {x y : DocNorm} {dx dy : Doc} {cs : List String}
    (hne : x.unit.doc ≠ y.unit.doc) (hx : c.docOf x.unit.doc = some dx) (hy : c.docOf y.unit.doc = some dy)
    (h1 : m4a c k x y dx dy = some cs) (h2 : m4a c k y x dy dx = none) :
    resolve c k x y = .winsCond .first cs := by
  have hb : (x.unit.doc == y.unit.doc) = false := by simpa using hne
  simp only [resolve, hb, Bool.false_eq_true, ↓reduceIte, hx, hy, h1, h2]

/-! ## Findings -/

inductive CrossFinding
  | unresolved (a b : NormId)        -- X1
  | hierarchy (lower higher : NormId) -- X2
  | implicitRepeal (earlier later : NormId) -- X3
  | disagree (a b : NormId)          -- X4
  | conditional (winner loser : NormId) (unchecked : List String)
  | unknown (a b : NormId)
  deriving Repr, DecidableEq

/-- The later document has an `amends` or `repeals` onto the earlier unit (or a unit containing it). -/
def explicitChange (c : Corpus) (later : DocNorm) (earlier : DocNorm) : Bool :=
  c.rels.any fun
    | .amends s t _ | .repeals s t _ => s.doc == later.unit.doc && t.covers earlier.unit
    | _ => false

def verdictFindings (c : Corpus) (x y : DocNorm) : Verdict → List CrossFinding
  | .levelOne => []
  | .unknown => [.unknown x.norm.id y.norm.id]
  | .base .unresolved => [.unresolved x.norm.id y.norm.id]
  | .base (.wins .first .m1) => [.hierarchy y.norm.id x.norm.id]
  | .base (.wins .second .m1) => [.hierarchy x.norm.id y.norm.id]
  | .base (.wins .first .m2) => if explicitChange c x y then [] else [.implicitRepeal y.norm.id x.norm.id]
  | .base (.wins .second .m2) => if explicitChange c y x then [] else [.implicitRepeal x.norm.id y.norm.id]
  | .winsCond .first cs => [.conditional x.norm.id y.norm.id cs]
  | .winsCond .second cs => [.conditional y.norm.id x.norm.id cs]
  | .disagree _ _ => [.disagree x.norm.id y.norm.id]

/-- Candidate pairs at `k`: both units in force, different documents, same act, clashing modalities. Whether they
also co-apply at some situation is Level 1's question on the slice (L2-b). -/
def clashCandidates (c : Corpus) (k : Nat) (dns : List DocNorm) : List (DocNorm × DocNorm) :=
  (dns.zipIdx.flatMap fun (x, i) => (dns.drop (i + 1)).map (x, ·)).filter fun (x, y) =>
    x.unit.doc != y.unit.doc && isOnAt c k x.unit && isOnAt c k y.unit &&
      x.norm.act == y.norm.act && Incompatible x.norm.modality y.norm.modality

def crossFindings (c : Corpus) (k : Nat) (dns : List DocNorm) : List CrossFinding :=
  (clashCandidates c k dns).flatMap fun (x, y) => verdictFindings c x y (resolve c k x y)

private theorem flatMap_congr_mem {α β : Type} {l : List α} {f g : α → List β}
    (h : ∀ x ∈ l, f x = g x) : l.flatMap f = l.flatMap g := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.flatMap_cons]; rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

private theorem filterMap_congr_mem {α β : Type} {l : List α} {f g : α → Option β}
    (h : ∀ x ∈ l, f x = g x) : l.filterMap f = l.filterMap g := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.filterMap_cons]; rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

private theorem any_congr_mem' {α : Type} {l : List α} {f g : α → Bool}
    (h : ∀ x ∈ l, f x = g x) : l.any f = l.any g := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.any_cons]; rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

/-- **L2-a for resolution.** Verdicts do not change inside one segment. -/
theorem resolve_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂) (x y : DocNorm) :
    resolve c k₁ x y = resolve c k₂ x y := by
  have hu : ∀ u, isOnAt c k₁ u = isOnAt c k₂ u := fun u => by simp only [isOnAt, unitInForce_congr h u]
  have hep : ∀ r ∈ c.rels, ∀ b ∈ r.endpoints, b ∈ c.breakpoints := fun r hr b hb => by
    simp only [Corpus.breakpoints, List.mem_append, List.mem_flatMap]; exact Or.inr ⟨r, hr, hb⟩
  have hi : ∀ r ∈ c.rels, ∀ (i : Interval), (∀ b ∈ i.endpoints, b ∈ r.endpoints) →
      i.containsKey k₁ = i.containsKey k₂ :=
    fun r hr i hsub => Interval.containsKey_congr (fun b hb => h b (hep r hr b (hsub b hb)))
  have hm4a : ∀ x y dx dy, m4a c k₁ x y dx dy = m4a c k₂ x y dx dy := by
    intro x y dx dy
    simp only [m4a]
    congr 1
    apply flatMap_congr_mem
    intro r hr
    cases r
    all_goals try rfl
    rename_i u scope during basis
    have hd := hi _ hr during (fun b hb => by simpa [Relation.endpoints] using hb)
    simp only [hu, hd]
    congr 1
    apply filterMap_congr_mem
    intro a ha
    cases a
    all_goals try rfl
    rename_i a' g o w e cs
    have hw := hi _ ha w (fun b hb => by simpa [Relation.endpoints] using hb)
    simp only [hw]
  have hdec : ∀ x y, declares c k₁ x y = declares c k₂ x y := by
    intro x y
    simp only [declares]
    apply any_congr_mem'
    intro r hr
    cases r
    all_goals try rfl
    rename_i u scope during basis
    have hd := hi _ hr during (fun b hb => by simpa [Relation.endpoints] using hb)
    simp only [hu, hd]
  unfold resolve
  simp only [hm4a, hdec]

end LexProof
