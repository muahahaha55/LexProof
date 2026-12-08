import LexProof.Verify.Sunset
import LexProof.Laws.Level2Alcohol

/-!
# Sunset of Nghị quyết 66.18/2026/NQ-CP (research idea I2, task A9): what changes on 01/3/2027

**DỰ ĐOÁN, GHI TRƯỚC NGÀY 28/02/2027. DỮ LIỆU LEVEL 2 CHƯA DUYỆT.** Computed from the S1 corpus
(`Level2Alcohol`, reading «as stated»: every suspension of D3 takes effect as written). The plain-language
prediction and how it will be checked are in `data/level2/sunset-66-18.md`.

`before` = the norms of Luật 44 as they read on 28/02/2027 (last day of D3), `after` = on 01/3/2027. By
`sunset_complete`, a situation can change outcome only on the ten ids of `diff_eq`; by `shapes` nine are norms
that come back and one (`Điều 16:16.1`) changes its condition, so `change_iff_added` and `change_iff_changed`
give the exact situations: those where a returning norm applies, and those where the two readings of 16.1
differ.
-/

namespace LexProof.Level2.Sunset

open LexProof
open LexProof.Level2.Alcohol

def before? : Option (List Norm) := sliceAtP corpus partReadings (Date.key ⟨2027, 2, 28⟩) dns
def after? : Option (List Norm) := sliceAtP corpus partReadings (Date.key ⟨2027, 3, 1⟩) dns

theorem known : before?.isSome = true ∧ after?.isSome = true := by decide +kernel

def before : List Norm := before?.getD []
def after : List Norm := after?.getD []

theorem diff_eq : sunsetDiff before after =
    ["Điều 16:16.1", "Điều 5:5.11.i", "Điều 15:15.1", "Điều 15:15.1.p", "Điều 15:15.2", "Điều 15:15.2.p",
     "Điều 15:15.3", "Điều 15:15.3.p", "Điều 15:15.4", "Điều 15:15.4.p"] := by decide +kernel

/-- How many norms each listed id has before and after: 16.1 is changed, the other nine come back. -/
theorem shapes : (sunsetDiff before after).map (fun x =>
      ((before.filter (·.id == x)).length, (after.filter (·.id == x)).length)) =
    [(1, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1)] := by decide +kernel

/-- 16.1 on each side: unless «Điều 18» (reader 85, `l2_dap_ung_quy_dinh_dieu_18`) before; unless «khoản 4,
khoản 5 Điều 15 và Điều 18» (reader 57) after. -/
theorem c161 : ((before.filter (·.id == "Điều 16:16.1")).map (·.condition),
      (after.filter (·.id == "Điều 16:16.1")).map (·.condition)) =
    ([.and (.sit 56) (.not (.sit 85))], [.and (.sit 56) (.not (.sit 57))]) := by decide +kernel

/-- **Completeness on this corpus**: for any atom table and point, a change of whether a norm applies between
28/02/2027 and 01/3/2027 is on one of the ten ids. -/
theorem complete {S P : Type} {A : Atoms S P} {π : P} {s : S} {x : NormId}
    (h : appliesId A π s before x ≠ appliesId A π s after x) : x ∈ (["Điều 16:16.1", "Điều 5:5.11.i",
      "Điều 15:15.1", "Điều 15:15.1.p", "Điều 15:15.2", "Điều 15:15.2.p", "Điều 15:15.3", "Điều 15:15.3.p",
      "Điều 15:15.4", "Điều 15:15.4.p"] : List NormId) := by
  rw [← diff_eq]
  exact sunset_complete h

end LexProof.Level2.Sunset
