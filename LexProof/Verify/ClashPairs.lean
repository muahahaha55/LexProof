import LexProof.Verify.AnalyzeProjected

/-!
# A cheaper way to prove `consistentOn`

**Additive.** `analyzeP` is unchanged and stays the definition of the result. `analyzeP` enumerates the
partial valuations of every same-act pair, also of pairs whose modalities are compatible or which explicit
priority resolves: those pairs cannot conflict at any point. `clashHits` enumerates only the others, and
`projHits_eq_clashHits` proves that the list of hits is the same. `consistentOn_of_clashHits` therefore gives
the very statement `analyzeP … = .consistentOn …`, with less work for the kernel.
-/

namespace LexProof

/-- The modalities of the pair clash and no explicit priority resolves it. -/
def mayClash (n₁ n₂ : Norm) : Bool :=
  Incompatible n₁.modality n₂.modality && !(Norm.resolved n₁ n₂)

/-- `projHits`, searching only the pairs that may clash. -/
def clashHits (ts tp : AtomTable) (rs rp : List ReaderSpec) (ns : List Norm) : List ProjHit :=
  (pairsOf ns).filterMap fun p => if mayClash p.1 p.2 then pairHit ts tp rs rp p.1 p.2 else none

/-- A pair that may not clash has no hit, whatever its conditions say. -/
theorem pairHit_eq_none_of_not_mayClash {ts tp : AtomTable} {rs rp : List ReaderSpec} {n₁ n₂ : Norm}
    (h : mayClash n₁ n₂ = false) : pairHit ts tp rs rp n₁ n₂ = none := by
  cases hp : pairHit ts tp rs rp n₁ n₂ with
  | none => rfl
  | some hit =>
    obtain ⟨_, _, _, _, _, _, hc⟩ := pairHit_some hp
    simp only [projConflictT, Bool.and_eq_true] at hc
    have : mayClash n₁ n₂ = true := by
      simp only [mayClash, Bool.and_eq_true]
      exact ⟨hc.1.2, hc.2⟩
    rw [h] at this
    exact absurd this (by simp)

/-- Both searches return the same hits, in the same order. -/
theorem projHits_eq_clashHits (ts tp : AtomTable) (rs rp : List ReaderSpec) (ns : List Norm) :
    projHits ts tp rs rp ns = clashHits ts tp rs rp ns := by
  unfold projHits clashHits
  congr 1
  funext p
  cases h : mayClash p.1 p.2 with
  | true => simp
  | false => simp [pairHit_eq_none_of_not_mayClash h]

/-- No finding and no hit among the pairs that may clash: `analyzeP` returns `consistentOn`. -/
theorem consistentOn_of_clashHits {ts tp : AtomTable} {rs rp : List ReaderSpec} {catalog : List String}
    {ns : List Norm} (hf : pfindings ts tp rs rp catalog ns = []) (hh : clashHits ts tp rs rp ns = []) :
    analyzeP ts tp rs rp catalog ns = .consistentOn (projScope ts tp rs rp ns) := by
  rw [← projHits_eq_clashHits] at hh
  simp only [analyzeP, hf, hh]

end LexProof
