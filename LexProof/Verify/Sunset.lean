import LexProof.Core.Norm

/-!
# Sunset diff: which situations change outcome between two dates (research idea I2)

Given the norms in force before (`b`) and after (`a`) a date, `sunsetDiff b a` lists the norm ids whose norms
differ (added, removed, or changed in condition or exceptions). Theorems, for **every** atom table and every
point `(π, s)`:

* `sunset_complete`: if whether norm id `x` applies changes, then `x` is listed (the list is complete);
* `change_iff_added`: for an id only in `a`, the outcome changes exactly when the new norm applies;
* `change_iff_removed`: for an id only in `b`, exactly when the old norm applied;
* `change_iff_changed`: for an id with one norm on each side, exactly when the two differ in applying.

So the exact set of situations whose outcome changes is the union, over the listed ids, of the conditions
above: each is a condition of the encoding, not a sample.

`appliesId` reads `applies = some true`; a malformed condition (`none`) counts as «does not apply». Laws modules
reject malformed conditions before analysis (`analyzeP`), but a Level 2 reading that adds an atom is not checked
against the tables (ADR-0037).
-/

namespace LexProof

variable {S P : Type}

/-- Some norm with id `x` in `l` applies at `(π, s)`. -/
def appliesId (A : Atoms S P) (π : P) (s : S) (l : List Norm) (x : NormId) : Bool :=
  (l.filter (·.id == x)).any fun n => n.applies A π s == some true

/-- Ids whose norms differ between `b` and `a`. -/
def sunsetDiff (b a : List Norm) : List NormId :=
  ((b ++ a).map (·.id)).eraseDups.filter fun x => b.filter (·.id == x) != a.filter (·.id == x)

theorem mem_sunsetDiff {b a : List Norm} {x : NormId} :
    x ∈ sunsetDiff b a ↔ b.filter (·.id == x) ≠ a.filter (·.id == x) := by
  constructor
  · intro h
    simp only [sunsetDiff, List.mem_filter, bne_iff_ne, ne_eq] at h
    exact h.2
  · intro h
    simp only [sunsetDiff, List.mem_filter, bne_iff_ne, ne_eq, List.mem_eraseDups, List.mem_map, List.mem_append]
    refine ⟨?_, h⟩
    cases hb : b.filter (·.id == x) with
    | cons n _ =>
      have hn : n ∈ b.filter (·.id == x) := by rw [hb]; simp
      simp only [List.mem_filter, beq_iff_eq] at hn
      exact ⟨n, Or.inl hn.1, hn.2⟩
    | nil =>
      cases ha : a.filter (·.id == x) with
      | nil => rw [hb, ha] at h; exact absurd rfl h
      | cons n _ =>
        have hn : n ∈ a.filter (·.id == x) := by rw [ha]; simp
        simp only [List.mem_filter, beq_iff_eq] at hn
        exact ⟨n, Or.inr hn.1, hn.2⟩

/-- An id that is not listed has the same outcome before and after, at every point. -/
theorem sunset_frame {b a : List Norm} {x : NormId} (hx : x ∉ sunsetDiff b a) (A : Atoms S P) (π : P) (s : S) :
    appliesId A π s b x = appliesId A π s a x := by
  have : b.filter (·.id == x) = a.filter (·.id == x) := by
    rcases Classical.em (b.filter (·.id == x) = a.filter (·.id == x)) with h | h
    · exact h
    · exact absurd (mem_sunsetDiff.mpr h) hx
  simp only [appliesId, this]

/-- **Completeness**: every change of outcome is on a listed id. -/
theorem sunset_complete {b a : List Norm} {x : NormId} {A : Atoms S P} {π : P} {s : S}
    (h : appliesId A π s b x ≠ appliesId A π s a x) : x ∈ sunsetDiff b a := by
  rcases Classical.em (x ∈ sunsetDiff b a) with hx | hx
  · exact hx
  · exact absurd (sunset_frame hx A π s) h

theorem change_iff_added {b a : List Norm} {x : NormId} {n : Norm} {A : Atoms S P} {π : P} {s : S}
    (hb : b.filter (·.id == x) = []) (ha : a.filter (·.id == x) = [n]) :
    appliesId A π s b x ≠ appliesId A π s a x ↔ n.applies A π s = some true := by
  simp only [appliesId, hb, ha]
  cases hv : n.applies A π s with
  | none => simp [hv]
  | some v => cases v <;> simp [hv]

theorem change_iff_removed {b a : List Norm} {x : NormId} {o : Norm} {A : Atoms S P} {π : P} {s : S}
    (hb : b.filter (·.id == x) = [o]) (ha : a.filter (·.id == x) = []) :
    appliesId A π s b x ≠ appliesId A π s a x ↔ o.applies A π s = some true := by
  simp only [appliesId, hb, ha]
  cases hv : o.applies A π s with
  | none => simp [hv]
  | some v => cases v <;> simp [hv]

theorem change_iff_changed {b a : List Norm} {x : NormId} {o n : Norm} {A : Atoms S P} {π : P} {s : S}
    (hb : b.filter (·.id == x) = [o]) (ha : a.filter (·.id == x) = [n]) :
    appliesId A π s b x ≠ appliesId A π s a x ↔
      (o.applies A π s == some true) ≠ (n.applies A π s == some true) := by
  simp only [appliesId, hb, ha, List.any_cons, List.any_nil, Bool.or_false]

end LexProof
