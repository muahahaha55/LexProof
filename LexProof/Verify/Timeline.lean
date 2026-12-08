import LexProof.Core.Doc

/-!
# Level 2: which units are in force at a time, time slices, and theorem L2-a (ADR-0036 §4, step S1)

* `unitInForce c u k`: unit `u` has effect at date key `k` — its document is in force and no relation
  blocks it. `none` (unknown) when the document is not in the corpus: fail closed.
* `sliceAt c k dns`: the Level 1 norms whose unit has effect at `k`; `none` if any unit is unknown.
* `Corpus.breakpoints`: every key where some interval or relation starts or stops.

**L2-a** (`sliceAt_congr`, `window_complete`, `checkWindow_sound`): between two consecutive breakpoints the
slice does not change, so checking one representative per segment of a window is the same as checking every
day of it. Proved over `Date.key` (natural numbers); no calendar reasoning is needed.

What this does **not** do: it decides nothing about conflicts between documents (S3), and it trusts the
corpus data (ranks, intervals, relations) exactly as `Atoms.valid` is trusted at Level 1: the data must be
reviewed (`data/level2/`).
-/

namespace LexProof

/-- Every key where an interval of the corpus starts or stops. -/
def Corpus.breakpoints (c : Corpus) : List Nat :=
  c.docs.flatMap (fun d => d.inForce.endpoints) ++ c.rels.flatMap Relation.endpoints

/-- Unit `u` has effect at key `k`. `none` when its document is not in the corpus. -/
def unitInForce (c : Corpus) (u : UnitRef) (k : Nat) : Option Bool :=
  match c.docs.find? (fun d => d.id == u.doc) with
  | none => none
  | some d => some (d.inForce.containsKey k && !(c.rels.any (Relation.blocksAt u k)))

/-- The norms in force at `k`. `none` if the status of any unit is unknown. -/
def sliceAt (c : Corpus) (k : Nat) : List DocNorm → Option (List Norm)
  | [] => some []
  | dn :: rest =>
    match unitInForce c dn.unit k, sliceAt c k rest with
    | some b, some l => some (if b then dn.norm :: l else l)
    | _, _ => none

/-- `k₁` and `k₂` lie on the same side of every breakpoint. -/
def SameSegment (bps : List Nat) (k₁ k₂ : Nat) : Prop := ∀ b ∈ bps, (b ≤ k₁ ↔ b ≤ k₂)

theorem Interval.containsKey_congr {i : Interval} {k₁ k₂ : Nat}
    (h : ∀ b ∈ i.endpoints, (b ≤ k₁ ↔ b ≤ k₂)) : i.containsKey k₁ = i.containsKey k₂ := by
  have h1 := h i.since.key (by simp [Interval.endpoints])
  unfold Interval.containsKey
  cases hu : i.until? with
  | none => simp [h1]
  | some u =>
    have h2 := h u.key (by simp [Interval.endpoints, hu])
    simp [h1, h2]

theorem Relation.blocksAt_congr {r : Relation} {u : UnitRef} {k₁ k₂ : Nat}
    (h : ∀ b ∈ r.endpoints, (b ≤ k₁ ↔ b ≤ k₂)) : r.blocksAt u k₁ = r.blocksAt u k₂ := by
  cases r with
  | repeals s t d =>
    have h1 := h d.key (by simp [Relation.endpoints])
    simp [Relation.blocksAt, h1]
  | suspends s t i =>
    simp only [Relation.blocksAt]
    rw [Interval.containsKey_congr (i := i) (fun b hb => h b (by simpa [Relation.endpoints] using hb))]
  | delegates _ _ _ _ => rfl
  | details _ _ _ => rfl
  | amends s t d =>
    have h1 := h d.key (by simp [Relation.endpoints])
    simp [Relation.blocksAt, h1]
  | authorizesOverride _ _ _ _ _ _ => rfl
  | declaresPriority _ _ _ _ => rfl
  | tags _ _ _ => rfl
  | basedOn _ _ _ => rfl
  | suspendsPart _ _ _ _ => rfl

private theorem any_congr_mem {α : Type} {l : List α} {f g : α → Bool}
    (h : ∀ x ∈ l, f x = g x) : l.any f = l.any g := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.any_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem unitInForce_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂)
    (u : UnitRef) : unitInForce c u k₁ = unitInForce c u k₂ := by
  unfold unitInForce
  cases hd : c.docs.find? (fun d => d.id == u.doc) with
  | none => rfl
  | some d =>
    have hmem : d ∈ c.docs := List.mem_of_find?_eq_some hd
    have hdoc : d.inForce.containsKey k₁ = d.inForce.containsKey k₂ :=
      Interval.containsKey_congr (fun b hb => h b (by
        simp only [Corpus.breakpoints, List.mem_append, List.mem_flatMap]
        exact Or.inl ⟨d, hmem, hb⟩))
    have hrels : c.rels.any (Relation.blocksAt u k₁) = c.rels.any (Relation.blocksAt u k₂) :=
      any_congr_mem (fun r hr => Relation.blocksAt_congr (fun b hb => h b (by
        simp only [Corpus.breakpoints, List.mem_append, List.mem_flatMap]
        exact Or.inr ⟨r, hr, hb⟩)))
    simp only [hdoc, hrels]

/-- **L2-a, part 1.** Inside one segment the slice is constant. -/
theorem sliceAt_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂)
    (dns : List DocNorm) : sliceAt c k₁ dns = sliceAt c k₂ dns := by
  induction dns with
  | nil => rfl
  | cons dn rest ih => simp only [sliceAt, unitInForce_congr h, ih]

/-- A window of dates `[start, stop)`. -/
structure Window where
  start : Date
  stop : Date
  deriving Repr, DecidableEq

/-- One representative per segment: the window start, and every breakpoint inside the window. -/
def Window.reps (w : Window) (bps : List Nat) : List Nat :=
  w.start.key :: bps.filter (fun b => decide (w.start.key ≤ b) && decide (b < w.stop.key))

/-- The largest element of `l` that is `≤ k` and larger than `acc` (else `acc`). -/
def maxLe (k : Nat) : List Nat → Nat → Nat
  | [], acc => acc
  | b :: bs, acc => maxLe k bs (if b ≤ k ∧ acc < b then b else acc)

private theorem maxLe_ge (k : Nat) : ∀ (l : List Nat) (acc : Nat), acc ≤ maxLe k l acc
  | [], _ => Nat.le_refl _
  | b :: bs, acc => by
    simp only [maxLe]
    by_cases hc : b ≤ k ∧ acc < b
    · simp only [hc, and_self, ↓reduceIte]; have := maxLe_ge k bs b; omega
    · simp only [hc, ↓reduceIte]; exact maxLe_ge k bs acc

private theorem maxLe_le (k : Nat) : ∀ (l : List Nat) (acc : Nat), acc ≤ k → maxLe k l acc ≤ k
  | [], _, h => h
  | b :: bs, acc, h => by
    simp only [maxLe]
    by_cases hc : b ≤ k ∧ acc < b
    · simp only [hc, and_self, ↓reduceIte]; exact maxLe_le k bs b hc.1
    · simp only [hc, ↓reduceIte]; exact maxLe_le k bs acc h

private theorem maxLe_mem (k : Nat) : ∀ (l : List Nat) (acc : Nat), maxLe k l acc = acc ∨ maxLe k l acc ∈ l
  | [], _ => Or.inl rfl
  | b :: bs, acc => by
    simp only [maxLe]
    by_cases hc : b ≤ k ∧ acc < b
    · simp only [hc, and_self, ↓reduceIte]
      rcases maxLe_mem k bs b with h | h
      · exact Or.inr (by rw [h]; exact List.mem_cons_self)
      · exact Or.inr (List.mem_cons_of_mem _ h)
    · simp only [hc, ↓reduceIte]
      rcases maxLe_mem k bs acc with h | h
      · exact Or.inl h
      · exact Or.inr (List.mem_cons_of_mem _ h)

private theorem maxLe_upper (k : Nat) : ∀ (l : List Nat) (acc : Nat), ∀ b ∈ l, b ≤ k → b ≤ maxLe k l acc
  | [], _, _, hb, _ => by simp at hb
  | x :: xs, acc, b, hb, hbk => by
    simp only [maxLe]
    rcases List.mem_cons.mp hb with rfl | hb'
    · by_cases hc : b ≤ k ∧ acc < b
      · simp only [hc, and_self, ↓reduceIte]; exact maxLe_ge k xs b
      · simp only [hc, ↓reduceIte]; have := maxLe_ge k xs acc; omega
    · exact maxLe_upper k xs _ b hb' hbk

/-- **L2-a, part 2.** Every day of the window is in the same segment as one of its representatives. -/
theorem window_complete (w : Window) (bps : List Nat) {k : Nat}
    (h1 : w.start.key ≤ k) (h2 : k < w.stop.key) : ∃ r ∈ w.reps bps, SameSegment bps r k := by
  let inW : Nat → Bool := fun b => decide (w.start.key ≤ b) && decide (b < w.stop.key)
  let r := maxLe k (bps.filter inW) w.start.key
  have hge : w.start.key ≤ r := maxLe_ge k _ _
  have hle : r ≤ k := maxLe_le k _ _ h1
  refine ⟨r, ?_, ?_⟩
  · rcases maxLe_mem k (bps.filter inW) w.start.key with h | h
    · have hr : r = w.start.key := h
      rw [hr]; exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ h
  · intro b hb
    constructor
    · intro hbr; omega
    · intro hbk
      by_cases hs : w.start.key ≤ b
      · have hf : b ∈ bps.filter inW := by
          simp only [List.mem_filter, inW, Bool.and_eq_true, decide_eq_true_eq]
          exact ⟨hb, hs, by omega⟩
        exact maxLe_upper k _ _ b hf hbk
      · omega

/-- **L2-a, usable form.** A check `p` on slices, run once per representative. -/
def checkWindow (c : Corpus) (w : Window) (dns : List DocNorm) (p : Option (List Norm) → Bool) : Bool :=
  (w.reps c.breakpoints).all (fun r => p (sliceAt c r dns))

theorem checkWindow_sound {c : Corpus} {w : Window} {dns : List DocNorm} {p : Option (List Norm) → Bool}
    (h : checkWindow c w dns p = true) {k : Nat} (h1 : w.start.key ≤ k) (h2 : k < w.stop.key) :
    p (sliceAt c k dns) = true := by
  obtain ⟨r, hr, hseg⟩ := window_complete w c.breakpoints h1 h2
  have hpr : p (sliceAt c r dns) = true := List.all_eq_true.mp h r hr
  rwa [sliceAt_congr hseg dns] at hpr

/-- Findings on the corpus data. Empty is required before any Level 2 result is shown. -/
def validateCorpus (c : Corpus) : List String :=
  let known (d : DocId) : Bool := c.docs.any (fun x => x.id == d)
  let dupes := c.docs.filter (fun d => (c.docs.filter (fun x => x.id == d.id)).length > 1)
  let docF := c.docs.flatMap fun d =>
    (if d.issued.valid then [] else [s!"{d.id}: ngày ban hành không hợp lệ"]) ++
    (if d.inForce.since.valid && (d.inForce.until?.all Date.valid) then []
      else [s!"{d.id}: ngày trong khoảng hiệu lực không hợp lệ"]) ++
    (if d.inForce.nonempty then [] else [s!"{d.id}: khoảng hiệu lực rỗng"]) ++
    (if known d.rankSource.doc then [] else [s!"{d.id}: nguồn của bậc «{d.rankSource.doc}» không có trong kho"]) ++
    (if d.inForceSource.doc == d.id then [] else [s!"{d.id}: nguồn hiệu lực phải là điều của chính văn bản"])
  let relF := c.rels.flatMap fun r =>
    (if known r.src.doc then [] else [s!"quan hệ: văn bản nguồn «{r.src.doc}» không có trong kho"]) ++
    (if known r.target.doc then [] else [s!"quan hệ: văn bản đích «{r.target.doc}» không có trong kho"]) ++
    (match r with
      | .repeals _ _ d => if d.valid then [] else ["quan hệ bãi bỏ: ngày không hợp lệ"]
      | .suspends _ _ i =>
        (if i.since.valid && i.until?.all Date.valid then [] else ["quan hệ tạm ngừng: ngày không hợp lệ"]) ++
        (if i.nonempty then [] else ["quan hệ tạm ngừng: khoảng rỗng"])
      | .suspendsPart _ _ i ph =>
        (if i.since.valid && i.until?.all Date.valid then [] else ["quan hệ tạm ngừng một phần: ngày không hợp lệ"]) ++
        (if i.nonempty then [] else ["quan hệ tạm ngừng một phần: khoảng rỗng"]) ++
        (if ph.isEmpty then ["quan hệ tạm ngừng một phần: cụm từ rỗng"] else [])
      | .amends _ _ d => if d.valid then [] else ["quan hệ sửa đổi: ngày không hợp lệ"]
      | .authorizesOverride _ _ _ w _ _ | .declaresPriority _ _ w _ =>
        (if w.since.valid && w.until?.all Date.valid then [] else ["quan hệ ưu tiên: ngày không hợp lệ"]) ++
        (if w.nonempty then [] else ["quan hệ ưu tiên: khoảng rỗng"])
      | .delegates .. | .details .. | .tags .. | .basedOn .. => [])
  (dupes.map fun d => s!"{d.id}: mã văn bản trùng") ++ docF ++ relF

end LexProof
