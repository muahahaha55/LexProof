import LexProof.Verify.Resolve

/-!
# Level 2: does a suspension, repeal or amendment by one document take effect on another? (readings)

Step S1 (`unitInForce`) takes every `suspends`, `repeals`, `amends` as the acting document states it. When the
acting document ranks **below** the target (Nghị quyết 66.18 of the Government suspending clauses of Luật 44), that
is itself the cross-document question: by M1 the higher document prevails, unless an authorization lets the lower
one act (Nghị quyết 206/2025/QH15 Điều 4 khoản 2). This module computes the **standing** of each such relation
and the norms in force under three **readings** (never choosing one):

* `asStated`: every relation takes effect as stated (= S1, `unitInForceR_asStated`).
* `authorizedOnly`: a lower document acts on a higher one only on a fitting authorization (named in its legal
  basis, granted to its issuer, in its window, over the target's rank, target not in an excluded domain); then the
  effect holds **with the authorization's unchecked conditions**.
* `strict`: a lower document never acts on a higher one (M1 only).

Fail closed: a missing document gives `unknown` under every reading but `asStated`; a lower-on-higher relation
whose target unit carries no reviewed label (`unlabelled`: the excluded domains cannot be checked) is unknown
under `authorizedOnly`. An unknown relation makes the slice unknown.

Theorems: `unitInForceR_asStated` (the first reading is S1), `unitInForceR_congr`, `sliceAtR_congr` (L2-a for every
reading: constant between breakpoints).
-/

namespace LexProof

inductive Standing
  | ok
  | authorized (unchecked : List String)
  | unauthorized
  /-- Lower acts on higher, and the target unit carries no reviewed label: excluded domains cannot be checked. -/
  | unlabelled
  /-- A document is missing from the corpus. -/
  | unknown
  deriving Repr, DecidableEq

/-- The conditions of an authorization that lets `ds` act on unit `t` of `dt` at `k`, if one fits. -/
def authFor (c : Corpus) (k : Nat) (ds dt : Doc) (t : UnitRef) : Option (List String) :=
  let tt := c.tagsOf t
  (c.rels.filterMap fun
    | .authorizesOverride a grantee over window excluded conds =>
      if (c.rels.any fun | .basedOn _ d b => d == ds.id && b == a.doc | _ => false) &&
          isOnAt c k a && grantee == ds.issuer && window.containsKey k && decide (over ≤ dt.rank) &&
          ((c.docOf a.doc).any fun da => decide (da.rank ≤ dt.rank)) && !excluded.any (tt.contains ·)
      then some conds else none
    | _ => none).head?

/-- Standing of a relation at `k`. Only `repeals`, `suspends`, `amends` can be other than `ok`. -/
def standing (c : Corpus) (k : Nat) : Relation → Standing
  | .repeals s t _ | .suspends s t _ | .amends s t _ | .suspendsPart s t _ _ =>
    match c.docOf s.doc, c.docOf t.doc with
    | some ds, some dt =>
      if ds.rank ≤ dt.rank then .ok
      else if (c.tagsOf t).isEmpty then .unlabelled
      else match authFor c k ds dt t with
        | some cs => .authorized cs
        | none => .unauthorized
    | _, _ => .unknown
  | _ => .ok

inductive Reading | asStated | authorizedOnly | strict
  deriving Repr, DecidableEq

/-- Does a relation of this standing take effect under the reading? `none`: unknown. -/
def Reading.effective : Reading → Standing → Option Bool
  | .asStated, _ => some true
  | .authorizedOnly, .ok => some true
  | .authorizedOnly, .authorized _ => some true
  | .authorizedOnly, .unauthorized => some false
  | .authorizedOnly, .unlabelled => none
  | .authorizedOnly, .unknown => none
  | .strict, .ok => some true
  | .strict, .unknown => none
  | .strict, _ => some false

/-- Unit `u` has effect at `k` under reading `rd`. -/
def unitInForceR (c : Corpus) (rd : Reading) (u : UnitRef) (k : Nat) : Option Bool :=
  match c.docs.find? (fun d => d.id == u.doc) with
  | none => none
  | some d =>
    let effs := (c.rels.filter (Relation.blocksAt u k)).map fun r => rd.effective (standing c k r)
    if effs.any (· == none) then none
    else some (d.inForce.containsKey k && !(effs.any (· == some true)))

def sliceAtR (c : Corpus) (rd : Reading) (k : Nat) : List DocNorm → Option (List Norm)
  | [] => some []
  | dn :: rest =>
    match unitInForceR c rd dn.unit k, sliceAtR c rd k rest with
    | some b, some l => some (if b then dn.norm :: l else l)
    | _, _ => none

/-- The reading `asStated` is step S1. -/
theorem unitInForceR_asStated (c : Corpus) (u : UnitRef) (k : Nat) :
    unitInForceR c .asStated u k = unitInForce c u k := by
  unfold unitInForceR unitInForce
  cases c.docs.find? (fun d => d.id == u.doc) with
  | none => rfl
  | some d =>
    have h1 : ((c.rels.filter (Relation.blocksAt u k)).map fun r => Reading.asStated.effective (standing c k r)).any
        (· == none) = false := by simp [Reading.effective]
    have h2 : ((c.rels.filter (Relation.blocksAt u k)).map fun r => Reading.asStated.effective (standing c k r)).any
        (· == some true) = c.rels.any (Relation.blocksAt u k) := by
      simp [Reading.effective, List.any_filter]
    simp only [h1, h2, Bool.false_eq_true, ↓reduceIte]

private theorem filterMap_congr_mem' {α β : Type} {l : List α} {f g : α → Option β}
    (h : ∀ x ∈ l, f x = g x) : l.filterMap f = l.filterMap g := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.filterMap_cons]; rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

private theorem map_filter_congr {α β : Type} {l : List α} {p q : α → Bool} {f g : α → β}
    (hp : ∀ x ∈ l, p x = q x) (hf : ∀ x ∈ l, f x = g x) : (l.filter p).map f = (l.filter q).map g := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    have ih' := ih (fun x hx => hp x (by simp [hx])) (fun x hx => hf x (by simp [hx]))
    simp only [List.filter_cons, hp a (by simp)]
    split
    · simp only [List.map_cons, hf a (by simp), ih']
    · exact ih'

theorem standing_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂) (r : Relation) :
    standing c k₁ r = standing c k₂ r := by
  have hu : ∀ u, isOnAt c k₁ u = isOnAt c k₂ u := fun u => by simp only [isOnAt, unitInForce_congr h u]
  have hauth : ∀ ds dt t, authFor c k₁ ds dt t = authFor c k₂ ds dt t := by
    intro ds dt t
    simp only [authFor]
    congr 1
    apply filterMap_congr_mem'
    intro a ha
    cases a
    all_goals try rfl
    rename_i a' g o w e cs
    have hw : w.containsKey k₁ = w.containsKey k₂ := Interval.containsKey_congr (fun b hb => h b (by
      simp only [Corpus.breakpoints, List.mem_append, List.mem_flatMap]
      exact Or.inr ⟨_, ha, by simpa [Relation.endpoints] using hb⟩))
    simp only [hu, hw]
  cases r <;> simp only [standing, hauth]

theorem unitInForceR_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂) (rd : Reading)
    (u : UnitRef) : unitInForceR c rd u k₁ = unitInForceR c rd u k₂ := by
  unfold unitInForceR
  cases hd : c.docs.find? (fun d => d.id == u.doc) with
  | none => rfl
  | some d =>
    have hmem : d ∈ c.docs := List.mem_of_find?_eq_some hd
    have hdoc : d.inForce.containsKey k₁ = d.inForce.containsKey k₂ :=
      Interval.containsKey_congr (fun b hb => h b (by
        simp only [Corpus.breakpoints, List.mem_append, List.mem_flatMap]
        exact Or.inl ⟨d, hmem, hb⟩))
    have heffs : ((c.rels.filter (Relation.blocksAt u k₁)).map fun r => rd.effective (standing c k₁ r)) =
        ((c.rels.filter (Relation.blocksAt u k₂)).map fun r => rd.effective (standing c k₂ r)) :=
      map_filter_congr
        (fun r hr => Relation.blocksAt_congr (fun b hb => h b (by
          simp only [Corpus.breakpoints, List.mem_append, List.mem_flatMap]
          exact Or.inr ⟨r, hr, hb⟩)))
        (fun r _ => by rw [standing_congr h r])
    simp only [hdoc, heffs]

/-- **L2-a for every reading.** -/
theorem sliceAtR_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂) (rd : Reading)
    (dns : List DocNorm) : sliceAtR c rd k₁ dns = sliceAtR c rd k₂ dns := by
  induction dns with
  | nil => rfl
  | cons dn rest ih => simp only [sliceAtR, unitInForceR_congr h rd, ih]

/-- Lower-on-higher relations at `k` that do not stand as stated: X2 candidates (`unauthorized`), conditional
effects (`authorized`), unknowns. -/
def standingFindings (c : Corpus) (k : Nat) : List (Relation × Standing) :=
  (c.rels.map fun r => (r, standing c k r)).filter fun (_, st) => st != .ok

end LexProof
