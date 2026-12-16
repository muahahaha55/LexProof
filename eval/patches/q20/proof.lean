import LexProof.Laws.Law44
import LexProof.Verify.Sunset
import LexProof.Verify.Cases

/-! Bản sửa Q20 (Điều 12, 13 của Luật 44): so `Law44.norms` với bản sau sửa. SINH RA bởi `build.py` từ `proof.template.lean`; không sửa tay.
KHÔNG thuộc thư viện; bản sửa CHƯA được người duyệt. Các định lý chỉ nói về logic, không nói bản sửa đúng luật. -/

namespace Q20
open LexProof LexProof.Laws

private def nrm (id act : String) (c : Cond) (ex : List Cond) (art : String) (refs : List String) : Norm :=
  { id := id, modality := .prohibition, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "44/2019/QH14", docType := .law, effective := ⟨2020, 1, 1⟩, article := art }
  , references := refs }

def qc : Act := "quang_cao_ruou_bia"

/-- Điều 12, lần 2. -/
def new12 : List Norm :=
  [ nrm "Điều 12:12.2.a" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.or (.sit 35) (.or (.sit 36) (.param 2)))) [] "Điều 12 khoản 2 điểm a" []
  , nrm "Điều 12:12.2.b" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.or (.param 3) (.sit 37))) [] "Điều 12 khoản 2 điểm b" []
  , nrm "Điều 12:12.3.a" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.param 4)) [] "Điều 12 khoản 3 điểm a" []
  , nrm "Điều 12:12.3.b" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.sit 38)) [] "Điều 12 khoản 3 điểm b" []
  , nrm "Điều 12:12.3.c.i" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.and (.sit 39) (.param 5))) [] "Điều 12 khoản 3 điểm c nhánh (i)" []
  , nrm "Điều 12:12.3.c.ii" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.and (.sit 39) (.sit 40))) [(.sit 41), (.sit 42)] "Điều 12 khoản 3 điểm c nhánh (ii)" []
  , nrm "Điều 12:12.3.d" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.and (.sit 43) (.and (.sit 44) (.or (.sit 45) (.and (.sit 46) (.param 6)))))) [] "Điều 12 khoản 3 điểm d" []
  , nrm "Điều 12:12.4" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.not (.sit 47))) [] "Điều 12 khoản 4" []
  , nrm "Điều 12:12.5" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))) (.and (.sit 48) (.not (.sit 49)))) [] "Điều 12 khoản 5" [] ]

/-- Điều 13: các lệnh cấm của Điều 12 kéo sang theo đoạn dẫn. -/
def new13 : List Norm :=
  [ nrm "Điều 13:13.dan.12.2.a" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.or (.sit 35) (.or (.sit 36) (.param 2)))) [] "Điều 13" ["Điều 12 khoản 2 điểm a"]
  , nrm "Điều 13:13.dan.12.2.b" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.or (.param 3) (.sit 37))) [] "Điều 13" ["Điều 12 khoản 2 điểm b"]
  , nrm "Điều 13:13.dan.12.3.a" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.param 4)) [] "Điều 13" ["Điều 12 khoản 3 điểm a"]
  , nrm "Điều 13:13.dan.12.3.b" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.sit 38)) [] "Điều 13" ["Điều 12 khoản 3 điểm b"]
  , nrm "Điều 13:13.dan.12.3.c.i" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.and (.sit 39) (.param 5))) [] "Điều 13" ["Điều 12 khoản 3 điểm c"]
  , nrm "Điều 13:13.dan.12.3.c.ii" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.and (.sit 39) (.sit 40))) [(.sit 41), (.sit 42)] "Điều 13" ["Điều 12 khoản 3 điểm c"]
  , nrm "Điều 13:13.dan.12.3.d" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.and (.sit 43) (.and (.sit 44) (.or (.sit 45) (.and (.sit 46) (.param 6)))))) [] "Điều 13" ["Điều 12 khoản 3 điểm d"]
  , nrm "Điều 13:13.dan.12.4" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.not (.sit 47))) [] "Điều 13" ["Điều 12 khoản 4"]
  , nrm "Điều 13:13.dan.12.5" "quang_cao_ruou_bia" (.and (.or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))) (.and (.sit 48) (.not (.sit 49)))) [] "Điều 13" ["Điều 12 khoản 5"] ]

def ids12 : List NormId := ["Điều 12:12.2.a", "Điều 12:12.2.b", "Điều 12:12.3.a", "Điều 12:12.3.b", "Điều 12:12.3.c.i", "Điều 12:12.3.c.ii", "Điều 12:12.3.d", "Điều 12:12.4", "Điều 12:12.5"]
def ids13 : List NormId := ["Điều 13:13.dan.12.2.a", "Điều 13:13.dan.12.2.b", "Điều 13:13.dan.12.3.a", "Điều 13:13.dan.12.3.b", "Điều 13:13.dan.12.3.c.i", "Điều 13:13.dan.12.3.c.ii", "Điều 13:13.dan.12.3.d", "Điều 13:13.dan.12.4", "Điều 13:13.dan.12.5"]

def old12 : List Norm := Law44.norms.filter fun n => ids12.contains n.id

/-- `Law44.norms` sau sửa. -/
def patched : List Norm := (Law44.norms.filter fun n => !ids12.contains n.id) ++ new12 ++ new13

abbrev A := atomsOf Law44.tS Law44.tP Law44.rS Law44.rP

/-! ## Số lượng -/
theorem count_old : Law44.norms.length = 77 := by decide +kernel
theorem count_new : patched.length = 86 := by decide +kernel
theorem old12_length : old12.length = 9 := by decide +kernel

/-! ## S1: hợp lệ, không sinh xung đột -/

theorem valid : pfindings Law44.tS Law44.tP Law44.rS Law44.rP Law44.catalog patched = [] := by decide +kernel

/-- Ngoài hành vi quảng cáo, danh sách norm không đổi. -/
theorem others_same : (patched.filter fun n => n.act != qc) = (Law44.norms.filter fun n => n.act != qc) := by decide +kernel

/-- Hành vi quảng cáo chỉ có lệnh cấm, nên không có cặp nào có thể xung đột (vùng mù: điều này không nói điều kiện đúng). -/
theorem no_clash : hasClashPair patched qc = false := by decide +kernel

/-- Sau sửa, không cặp norm nào xung đột ở bất kỳ tình huống nào. -/
theorem no_conflict : ∀ n₁ ∈ patched, ∀ n₂ ∈ patched, ∀ (π : Valuation Law44.tP) (s : Valuation Law44.tS), ¬ Conflict A n₁ n₂ π s := by
  intro n₁ h₁ n₂ h₂ π s hc
  have hact : n₁.act = n₂.act := hc.1
  by_cases h : n₁.act = qc
  · exact not_conflict_of_noClashAct no_clash h₁ h₂ h (hact ▸ h) π s hc
  · have key : ∀ n ∈ patched, n.act ≠ qc → n ∈ Law44.norms := by
      intro n hn hne
      have : n ∈ patched.filter fun n => n.act != qc := List.mem_filter.2 ⟨hn, by simpa using hne⟩
      rw [others_same] at this
      exact (List.mem_filter.1 this).1
    exact Law44.no_conflict n₁ (key n₁ h₁ h) n₂ (key n₂ h₂ (hact ▸ h)) π s hc

/-! ## S3: cục bộ -/

/-- Chỉ 18 id thay đổi: 9 của Điều 12, 9 mới của Điều 13. -/
theorem changed_ids : (sunsetDiff Law44.norms patched).all (fun x => ids12.contains x || ids13.contains x) = true := by decide +kernel

/-- Mọi norm khác giữ nguyên kết quả ở mọi tình huống. -/
theorem frame {x : NormId} (h₁ : x ∉ ids12) (h₂ : x ∉ ids13) (π : Valuation Law44.tP) (s : Valuation Law44.tS) :
    appliesId A π s Law44.norms x = appliesId A π s patched x := by
  refine sunset_frame (fun hx => ?_) A π s
  have := List.all_eq_true.1 changed_ids x hx
  simp at this
  exact this.elim h₁ h₂

/-! ## Không mất lệnh cấm nào: chỗ nào trước đây Điều 12 cấm thì sau sửa vẫn cấm -/

/-- Phạm vi của Điều 12 lần 1, Điều 12 lần 2, và Điều 13. -/
def scOld : Cond := .sit 33
def sc12 : Cond := .or (.and (.sit 12) (.sit 33)) (.and (.sit 13) (.sit 50))
def sc13 : Cond := .or (.and (.sit 12) (.and (.sit 34) (.sit 2))) (.and (.sit 13) (.sit 51))

/-- Từng cặp: ba norm (cũ, mới 12, mới 13) có cùng phần nội dung `b` và cùng ngoại lệ, chỉ khác phạm vi. -/
def sameBody (o x y : Norm) : Bool :=
  match o.condition with
  | .and _ b => o.condition == .and scOld b && x.condition == .and sc12 b && y.condition == .and sc13 b &&
      x.exceptions == o.exceptions && y.exceptions == o.exceptions
  | _ => false

theorem same_bodies : ((old12.zip (new12.zip new13)).all fun t => sameBody t.1 t.2.1 t.2.2) = true ∧ old12.length = new12.length ∧
    old12.length = new13.length := by decide +kernel

theorem legal_lt : ∀ {ds vs : List Nat} {i d : Nat}, legalVals ds vs = true → ds[i]? = some d → vs.getD i 0 < d
  | [], _, i, d, _, h => by simp at h
  | _ :: _, [], _, _, h, _ => by simp [legalVals] at h
  | d' :: ds, v :: vs, 0, d, h, hi => by
      simp [legalVals] at h hi
      simpa [hi] using h.1
  | d' :: ds, v :: vs, i + 1, d, h, hi => by
      simp [legalVals] at h hi
      simpa using legal_lt h.2 hi

theorem bool_of_two {t : AtomTable} (s : Valuation t) {i : Nat} (h : t.sizes[i]? = some 2) : s.get i = 0 ∨ s.get i = 1 := by
  have := legal_lt s.h h
  have h' : s.get i < 2 := this
  omega

theorem drink (s : Valuation Law44.tS) : s.get 8 = 0 ∨ s.get 8 = 1 := bool_of_two s (by decide +kernel)
theorem wine (s : Valuation Law44.tS) : s.get 28 = 0 ∨ s.get 28 = 1 := bool_of_two s (by decide +kernel)
theorem strong (s : Valuation Law44.tS) : s.get 1 = 0 ∨ s.get 1 = 1 := bool_of_two s (by decide +kernel)
theorem beer (s : Valuation Law44.tS) : s.get 44 = 0 ∨ s.get 44 = 1 := bool_of_two s (by decide +kernel)

section Scopes
variable (π : Valuation Law44.tP) (s : Valuation Law44.tS)
theorem r33 : Cond.eval A π s (.sit 33) = some (s.get 28 == 0) := rfl
theorem r34 : Cond.eval A π s (.sit 34) = some (s.get 28 == 1) := rfl
theorem r12 : Cond.eval A π s (.sit 12) = some (s.get 8 == 0) := rfl
theorem r13 : Cond.eval A π s (.sit 13) = some (s.get 8 == 1) := rfl
theorem r2 : Cond.eval A π s (.sit 2) = some (s.get 1 == 0) := rfl
theorem r50 : Cond.eval A π s (.sit 50) = some (s.get 44 == 0) := rfl
theorem r51 : Cond.eval A π s (.sit 51) = some (s.get 44 == 1) := rfl

theorem eOld : scOld.eval A π s = some (s.get 28 == 0) := r33 π s
theorem e12 : sc12.eval A π s = some ((s.get 8 == 0 && s.get 28 == 0) || (s.get 8 == 1 && s.get 44 == 0)) := by
  simp only [sc12, Cond.eval.eq_7, Cond.eval.eq_6, r12, r13, r33, r50]
theorem e13 : sc13.eval A π s = some ((s.get 8 == 0 && (s.get 28 == 1 && s.get 1 == 0)) || (s.get 8 == 1 && s.get 44 == 1)) := by
  simp only [sc13, Cond.eval.eq_7, Cond.eval.eq_6, r12, r13, r34, r2, r51]
end Scopes

/-- Một norm có điều kiện `phạm vi ∧ b` áp dụng khi và chỉ khi phạm vi đúng, `b` đúng và không ngoại lệ nào đúng. -/
theorem applies_and {n : Norm} {sc b : Cond} {v : Bool} (hn : n.condition = .and sc b) (π : Valuation Law44.tP) (s : Valuation Law44.tS)
    (hv : sc.eval A π s = some v) :
    n.applies A π s = some true ↔ v = true ∧ b.eval A π s = some true ∧ Cond.evalAny A π s n.exceptions = some false := by
  unfold Norm.applies
  rw [hn, Cond.eval.eq_6, hv]
  cases hb : b.eval A π s with
  | none => simp
  | some x =>
    cases he : Cond.evalAny A π s n.exceptions with
    | none => simp
    | some y => cases v <;> cases x <;> cases y <;> simp

theorem sameBody_spec {o x y : Norm} (h : sameBody o x y = true) :
    ∃ b, o.condition = .and scOld b ∧ x.condition = .and sc12 b ∧ y.condition = .and sc13 b ∧
      x.exceptions = o.exceptions ∧ y.exceptions = o.exceptions := by
  unfold sameBody at h
  cases hc : o.condition <;> rw [hc] at h <;> simp only [Bool.false_eq_true] at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨_, h.1.1.1.1, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

/-- Điều 12 cũ cấm ở đâu thì Điều 12 mới hoặc Điều 13 mới cấm ở đó. -/
theorem cover {o x y : Norm} (h : sameBody o x y = true) (π : Valuation Law44.tP) (s : Valuation Law44.tS)
    (ho : o.applies A π s = some true) : x.applies A π s = some true ∨ y.applies A π s = some true := by
  obtain ⟨b, h₁, h₂, h₃, h₄, h₅⟩ := sameBody_spec h
  rw [applies_and h₁ π s (eOld π s)] at ho
  rw [applies_and h₂ π s (e12 π s), applies_and h₃ π s (e13 π s), h₄, h₅]
  obtain ⟨hs, hb, he⟩ := ho
  simp only [hb, he, and_true]
  rcases drink s with d | d <;> rcases beer s with e | e <;> simp_all

/-- Ngược lại, chỗ **mới** bị cấm đúng là: rượu từ 5,5 đến dưới 15 độ, hoặc bia mà trước đây «độ cồn của rượu» ghi từ 5,5 độ. -/
theorem only_new {o x y : Norm} (h : sameBody o x y = true) (π : Valuation Law44.tP) (s : Valuation Law44.tS)
    (hn : x.applies A π s = some true ∨ y.applies A π s = some true) (ho : ¬ o.applies A π s = some true) :
    (s.get 8 = 0 ∧ s.get 28 = 1 ∧ s.get 1 = 0) ∨ (s.get 8 = 1 ∧ s.get 28 = 1) := by
  obtain ⟨b, h₁, h₂, h₃, h₄, h₅⟩ := sameBody_spec h
  rw [applies_and h₁ π s (eOld π s)] at ho
  rw [applies_and h₂ π s (e12 π s), applies_and h₃ π s (e13 π s), h₄, h₅] at hn
  rcases drink s with d | d <;> rcases wine s with w | w <;> rcases strong s with c | c <;> rcases beer s with e | e <;> simp_all

theorem zip_covers : (old12.all fun o => (old12.zip (new12.zip new13)).any fun t => t.1 == o) = true ∧
    ((old12.zip (new12.zip new13)).all fun t => new12.contains t.2.1 && new13.contains t.2.2) = true := by decide +kernel

/-- **Không lùi**: mọi lệnh cấm của Điều 12 lần 1, ở mọi tình huống nó áp dụng, vẫn có một norm của bản sửa cấm. -/
theorem not_weaker : ∀ o ∈ old12, ∀ (π : Valuation Law44.tP) (s : Valuation Law44.tS), o.applies A π s = some true →
    ∃ m ∈ patched, m.act = qc ∧ m.modality = .prohibition ∧ m.applies A π s = some true := by
  intro o ho π s hs
  obtain ⟨t, ht, hto⟩ := List.any_eq_true.1 (List.all_eq_true.1 zip_covers.1 o ho)
  have hto : t.1 = o := by simpa using hto
  have hb := List.all_eq_true.1 same_bodies.1 t ht
  have hm := List.all_eq_true.1 zip_covers.2 t ht
  simp only [Bool.and_eq_true, List.contains_iff_mem] at hm
  have hq : ∀ n ∈ new12 ++ new13, n.act = qc ∧ n.modality = .prohibition := by
    have : ((new12 ++ new13).all fun n => n.act == qc && n.modality == .prohibition) = true := by decide +kernel
    intro n hn
    simpa using List.all_eq_true.1 this n hn
  rcases cover hb π s (hto ▸ hs) with h | h
  · exact ⟨_, by simp [patched, hm.1], (hq _ (by simp [hm.1])).1, (hq _ (by simp [hm.1])).2, h⟩
  · exact ⟨_, by simp [patched, hm.2], (hq _ (by simp [hm.2])).1, (hq _ (by simp [hm.2])).2, h⟩

/-! ## S2: ca kích hoạt -/

/-- Quảng cáo rượu vang 10 độ, không có cảnh báo tác hại; mọi sự kiện khác để giá trị đầu. -/
def trigger : Option (Valuation Law44.tS) :=
  buildVal Law44.tS [("loai_do_uong", "rượu"), ("do_con_nguong_5_5", "từ 5,5 độ trở lên"), ("do_con", "dưới 15 độ"),
    ("quang_cao_co_canh_bao_tac_hai_ruou_bia", "sai")]
def noParams : Option (Valuation Law44.tP) := buildVal Law44.tP []

def answers (ns : List Norm) : Option (List NormId) :=
  match noParams, trigger with
  | some π, some s => some ((applyingNorms A ns qc π s).map (·.id))
  | _, _ => none

theorem trigger_before : answers Law44.norms = some [] := by decide +kernel
theorem trigger_after : answers patched = some ["Điều 13:13.dan.12.4"] := by decide +kernel

end Q20

#print axioms Q20.valid
#print axioms Q20.no_conflict
#print axioms Q20.frame
#print axioms Q20.not_weaker
#print axioms Q20.only_new
#print axioms Q20.trigger_after
