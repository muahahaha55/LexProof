import LexProof.Verify.Timeline
import LexProof.Verify.Fill

/-!
# Level 2: suspending part of a unit (ADR-0037)

`Relation.suspendsPart src t during phrase`: the words `phrase` inside unit `t` have no effect during `during`;
the unit stays in force. How the norms of `t` read without the phrase is an **encoding datum**, a
`PartReading`: a list of atom substitutions (`Norm.substAll`, step S2b), reviewed like any other datum.

* `applyParts c rd k dns`: every norm whose unit is covered by a part suspension acting at `k` is read with the
  substitutions of that suspension. **No reading for an acting suspension ⇒ `none`** (fail closed).
* `sliceAtP` = `applyParts`, then `sliceAt`.

Theorems: `partsAt_congr`, `applyParts_congr`, `sliceAtP_congr` (L2-a still holds), `applyParts_of_no_parts`
(nothing acting ⇒ nothing changes), `applyParts_keeps` (unit, id, act and modality are unchanged; only the
condition and the exceptions change), `applyParts_isSome` (every suspension has a reading ⇒ never unknown).

Not done: the readings «only if authorized» / «strict» of `Verify/Standing.lean` for part suspensions. Atom
indices in a reading are not checked against the module's reader table.
-/

namespace LexProof

structure PartReading where
  target : UnitRef
  phrase : String
  fills : List (Nat × Cond)
  deriving Repr, DecidableEq

/-- The part suspensions acting at `k` on a unit that covers `u`, as (target, phrase). -/
def partsAt (c : Corpus) (u : UnitRef) (k : Nat) : List (UnitRef × String) :=
  c.rels.filterMap fun
    | .suspendsPart _ t i ph => if t.covers u && i.containsKey k then some (t, ph) else none
    | _ => none

def readingFor (rd : List PartReading) (p : UnitRef × String) : Option (List (Nat × Cond)) :=
  (rd.find? fun r => r.target == p.1 && r.phrase == p.2).map (·.fills)

def partFills (c : Corpus) (rd : List PartReading) (u : UnitRef) (k : Nat) : Option (List (Nat × Cond)) :=
  ((partsAt c u k).mapM (readingFor rd)).map List.flatten

def applyParts (c : Corpus) (rd : List PartReading) (k : Nat) : List DocNorm → Option (List DocNorm)
  | [] => some []
  | dn :: rest =>
    match partFills c rd dn.unit k, applyParts c rd k rest with
    | some fs, some l => some (⟨dn.unit, dn.norm.substAll fs⟩ :: l)
    | _, _ => none

def sliceAtP (c : Corpus) (rd : List PartReading) (k : Nat) (dns : List DocNorm) : Option (List Norm) :=
  (applyParts c rd k dns).bind (sliceAt c k)

/-- Data finding: a part suspension with no reading. -/
def missingReadings (c : Corpus) (rd : List PartReading) : List String :=
  c.rels.filterMap fun
    | .suspendsPart _ t _ ph =>
      if (readingFor rd (t, ph)).isSome then none
      else some s!"tạm ngừng một phần «{ph}» tại {t.doc} Điều {t.ref.article}: chưa có cách đọc"
    | _ => none

/-! ## L2-a -/

private theorem filterMap_congr_mem {α β : Type} {l : List α} {f g : α → Option β}
    (h : ∀ x ∈ l, f x = g x) : l.filterMap f = l.filterMap g := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.filterMap_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem partsAt_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂) (u : UnitRef) :
    partsAt c u k₁ = partsAt c u k₂ := by
  unfold partsAt
  apply filterMap_congr_mem
  intro r hr
  cases r with
  | suspendsPart s t i ph =>
    have hi : i.containsKey k₁ = i.containsKey k₂ :=
      Interval.containsKey_congr (fun b hb => h b (by
        simp only [Corpus.breakpoints, List.mem_append, List.mem_flatMap]
        exact Or.inr ⟨_, hr, by simpa [Relation.endpoints] using hb⟩))
    simp only [hi]
  | _ => rfl

theorem applyParts_congr {c : Corpus} {rd : List PartReading} {k₁ k₂ : Nat}
    (h : SameSegment c.breakpoints k₁ k₂) (dns : List DocNorm) :
    applyParts c rd k₁ dns = applyParts c rd k₂ dns := by
  induction dns with
  | nil => rfl
  | cons dn rest ih => simp only [applyParts, partFills, partsAt_congr h, ih]

theorem sliceAtP_congr {c : Corpus} {rd : List PartReading} {k₁ k₂ : Nat}
    (h : SameSegment c.breakpoints k₁ k₂) (dns : List DocNorm) :
    sliceAtP c rd k₁ dns = sliceAtP c rd k₂ dns := by
  simp only [sliceAtP, applyParts_congr h dns]
  cases applyParts c rd k₂ dns with
  | none => rfl
  | some l => exact sliceAt_congr h l

theorem Relation.actsAt_congr {r : Relation} {k₁ k₂ : Nat} (h : ∀ b ∈ r.endpoints, (b ≤ k₁ ↔ b ≤ k₂)) :
    r.actsAt k₁ = r.actsAt k₂ := by
  cases r with
  | repeals s t d => have h1 := h d.key (by simp [Relation.endpoints]); simp [Relation.actsAt, h1]
  | amends s t d => have h1 := h d.key (by simp [Relation.endpoints]); simp [Relation.actsAt, h1]
  | suspends s t i =>
    simp only [Relation.actsAt]
    rw [Interval.containsKey_congr (i := i) (fun b hb => h b (by simpa [Relation.endpoints] using hb))]
  | suspendsPart s t i ph =>
    simp only [Relation.actsAt]
    rw [Interval.containsKey_congr (i := i) (fun b hb => h b (by simpa [Relation.endpoints] using hb))]
  | _ => rfl

/-! ## What `applyParts` changes -/

theorem Norm.substAll_nil (n : Norm) : n.substAll [] = n := by
  cases n with
  | mk id m a cond ex pr src refs =>
    have : ex.map (Cond.substAll []) = ex := by
      induction ex with
      | nil => rfl
      | cons e t ih => simp only [List.map_cons, ih]; rfl
    simp only [Norm.substAll, this]
    rfl

/-- No part suspension acts on any of the units at `k`: nothing changes. -/
theorem applyParts_of_no_parts {c : Corpus} {rd : List PartReading} {k : Nat} :
    ∀ {dns : List DocNorm}, (∀ dn ∈ dns, partsAt c dn.unit k = []) → applyParts c rd k dns = some dns
  | [], _ => rfl
  | dn :: rest, h => by
    have h1 : partFills c rd dn.unit k = some [] := by
      simp [partFills, h dn (by simp)]
    have h2 : applyParts c rd k rest = some rest :=
      applyParts_of_no_parts (fun d hd => h d (List.mem_cons_of_mem _ hd))
    simp only [applyParts, h1, h2, Norm.substAll_nil]

/-- Units, ids, acts and modalities are kept, in order. -/
theorem applyParts_keeps {c : Corpus} {rd : List PartReading} {k : Nat} :
    ∀ {dns l : List DocNorm}, applyParts c rd k dns = some l →
      l.map (fun d => (d.unit, d.norm.id, d.norm.act, d.norm.modality)) =
        dns.map (fun d => (d.unit, d.norm.id, d.norm.act, d.norm.modality))
  | [], l, h => by simp only [applyParts, Option.some.injEq] at h; subst h; rfl
  | dn :: rest, l, h => by
    simp only [applyParts] at h
    split at h
    · rename_i fs l' _ hr
      simp only [Option.some.injEq] at h
      subst h
      simp only [List.map_cons, applyParts_keeps hr]
      rfl
    · cases h

private theorem mapM_isSome {α β : Type} {f : α → Option β} :
    ∀ {l : List α}, (∀ x ∈ l, (f x).isSome = true) → (l.mapM f).isSome = true
  | [], _ => rfl
  | a :: t, h => by
    obtain ⟨b, hb⟩ := Option.isSome_iff_exists.mp (h a (by simp))
    have ht : (t.mapM f).isSome = true := mapM_isSome (fun x hx => h x (List.mem_cons_of_mem _ hx))
    obtain ⟨bs, hbs⟩ := Option.isSome_iff_exists.mp ht
    simp [List.mapM_cons, hb, hbs]

/-- Every part suspension has a reading: `applyParts` is never unknown. -/
theorem applyParts_isSome {c : Corpus} {rd : List PartReading} {k : Nat} (hm : missingReadings c rd = []) :
    ∀ dns : List DocNorm, (applyParts c rd k dns).isSome = true
  | [] => rfl
  | dn :: rest => by
    have hf : (partFills c rd dn.unit k).isSome = true := by
      unfold partFills
      rw [Option.isSome_map]
      apply mapM_isSome
      intro p hp
      simp only [partsAt, List.mem_filterMap] at hp
      obtain ⟨r, hr, hpr⟩ := hp
      cases r with
      | suspendsPart s t i ph =>
        simp only at hpr
        split at hpr
        · simp only [Option.some.injEq] at hpr
          subst hpr
          have : (readingFor rd (t, ph)).isSome = true := by
            cases hx : (readingFor rd (t, ph)).isSome with
            | true => rfl
            | false =>
              have hmem : (missingReadings c rd).length > 0 := by
                unfold missingReadings
                apply List.length_pos_of_mem
                exact List.mem_filterMap.mpr ⟨_, hr, by simp only [hx, Bool.false_eq_true, ↓reduceIte]; rfl⟩
              rw [hm] at hmem
              cases hmem
          exact this
        · cases hpr
      | _ => cases hpr
    obtain ⟨fs, hfs⟩ := Option.isSome_iff_exists.mp hf
    obtain ⟨l, hl⟩ := Option.isSome_iff_exists.mp (applyParts_isSome (k := k) hm rest)
    simp only [applyParts, hfs, hl, Option.isSome_some]

end LexProof
