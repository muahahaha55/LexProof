import LexProof.Verify.Conflict

/-!
# Level 2, step S2b: filling an open atom with the content a lower document gives it (ADR-0036 §3, R1)

A law leaves an atom open («theo quy định của Chính phủ»); a decree gives its content as a condition `d`. A
**fill** `(i, d)` replaces every `.sit i` by `d` (`Cond.subst`, `Norm.substAll`).

**What a fill means** (`eval_subst`, `applies_substAll`, `conflict_substAll_iff`): at every point where the
link «atom `i` has the value of `d`» holds, the filled norms behave exactly as the original ones. So the
filled module is the original module **restricted to the points where the links hold**; nothing else
changes (id, act, modality, priority, source are untouched).

Fail closed: `d` may itself read `.sit i` (a partial fill: «inside the decree's scope the atom is `d`,
outside it stays open»), and the theorems still hold.
-/

namespace LexProof

namespace Cond

variable {S P : Type}

/-- Replace every `.sit i` by `d`. -/
def subst (i : Nat) (d : Cond) : Cond → Cond
  | .tt => .tt
  | .ff => .ff
  | .sit j => if j = i then d else .sit j
  | .param j => .param j
  | .not c => .not (subst i d c)
  | .and a b => .and (subst i d a) (subst i d b)
  | .or a b => .or (subst i d a) (subst i d b)

/-- Apply several fills, left to right. -/
def substAll (fs : List (Nat × Cond)) (c : Cond) : Cond := fs.foldl (fun c f => subst f.1 f.2 c) c

/-- The link of a fill holds at `(π, s)`. -/
def Linked (A : Atoms S P) (π : P) (s : S) (f : Nat × Cond) : Prop :=
  (Cond.sit f.1).eval A π s = f.2.eval A π s

theorem eval_subst {A : Atoms S P} {π : P} {s : S} {i : Nat} {d : Cond}
    (h : (Cond.sit i).eval A π s = d.eval A π s) : ∀ c : Cond, (subst i d c).eval A π s = c.eval A π s
  | .tt => rfl
  | .ff => rfl
  | .sit j => by
    by_cases hj : j = i
    · subst hj; simp only [subst, ↓reduceIte]; exact h.symm
    · simp only [subst, hj, ↓reduceIte]
  | .param _ => rfl
  | .not c => by simp only [subst, eval, eval_subst h c]
  | .and a b => by simp only [subst, eval, eval_subst h a, eval_subst h b]
  | .or a b => by simp only [subst, eval, eval_subst h a, eval_subst h b]

theorem eval_substAll {A : Atoms S P} {π : P} {s : S} :
    ∀ (fs : List (Nat × Cond)), (∀ f ∈ fs, Linked A π s f) →
      ∀ c : Cond, (c.substAll fs).eval A π s = c.eval A π s
  | [], _, _ => rfl
  | f :: fs, h, c => by
    simp only [substAll, List.foldl_cons]
    have := eval_substAll fs (fun g hg => h g (List.mem_cons_of_mem _ hg)) (subst f.1 f.2 c)
    simp only [substAll] at this
    rw [this, eval_subst (h f List.mem_cons_self) c]

theorem evalAny_substAll {A : Atoms S P} {π : P} {s : S} {fs : List (Nat × Cond)}
    (h : ∀ f ∈ fs, Linked A π s f) : ∀ cs : List Cond,
      evalAny A π s (cs.map (substAll fs)) = evalAny A π s cs
  | [] => rfl
  | c :: cs => by simp only [List.map_cons, evalAny, eval_substAll fs h c, evalAny_substAll h cs]

end Cond

/-- Fill the open atoms of a norm. Everything but the condition and the exceptions is unchanged. -/
def Norm.substAll (fs : List (Nat × Cond)) (n : Norm) : Norm :=
  { n with condition := n.condition.substAll fs, exceptions := n.exceptions.map (Cond.substAll fs) }

theorem Norm.applies_substAll {S P : Type} {A : Atoms S P} {π : P} {s : S} {fs : List (Nat × Cond)}
    (h : ∀ f ∈ fs, Cond.Linked A π s f) (n : Norm) :
    (n.substAll fs).applies A π s = n.applies A π s := by
  simp only [Norm.applies, Norm.substAll, Cond.eval_substAll fs h, Cond.evalAny_substAll h]

/-- Where the links hold, two filled norms conflict exactly when the original norms do. -/
theorem conflict_substAll_iff {S P : Type} {A : Atoms S P} {π : P} {s : S} {fs : List (Nat × Cond)}
    (h : ∀ f ∈ fs, Cond.Linked A π s f) (n₁ n₂ : Norm) :
    Conflict A (n₁.substAll fs) (n₂.substAll fs) π s ↔ Conflict A n₁ n₂ π s := by
  simp only [Conflict, Norm.applies_substAll h]
  rfl

end LexProof
