import LexProof.Verify.Delegation
import LexProof.Verify.Standing
import LexProof.Verify.PartSuspend

/-!
# Level 2: one entry point and the printed report (ADR-0036 §7, ADR-0035 §7 item 5)

`analyzeL2` validates the data **before** looking at anything, then checks one representative per time segment of
the window, and returns one of three values:

* `unknown reasons`: the data has a finding (including a part suspension with no reading), a norm could not be
  placed, or some unit's status is unknown;
* `candidates days`: on some representative day there is a cross-document, delegation or standing finding;
* `consistentOn`: on **every day of the window** there is none (`consistentOn_window`), over the encoded norms and
  relations only.

Theorems: `analyzeL2_unknown_of_invalid` (bad data is never "consistent"), `consistentOn_window` (L2-a carried to
the whole result), `dayOf_congr`.

`render` always prints the window, the review status of the data, what is not encoded, and a **vacuity flag**: when
no two norms of different documents share an act with clashing modalities, "no cross-document conflict" says
nothing about the law.
-/

namespace LexProof

structure L2Input where
  corpus : Corpus
  /-- Atom names of each document, for the delegation scopes. -/
  atomsOf : DocId → List String
  norms : List DocNorm
  /-- Norms that could not be placed at a unit (`docNormsOf`). -/
  placementErrors : List String
  window : Window
  status : DataStatus
  notEncoded : List (String × String)
  /-- How the norms read while part of their unit is suspended (ADR-0037). -/
  partReadings : List PartReading := []

structure DayFindings where
  cross : List CrossFinding
  deleg : List DelegFinding
  standing : List (Relation × Standing)
  deriving Repr, DecidableEq

def DayFindings.clean (d : DayFindings) : Bool := d.cross.isEmpty && d.deleg.isEmpty && d.standing.isEmpty

/-- `unanchored` units are not defects and are left out. -/
def isDefect : DelegFinding → Bool
  | .unanchored _ => false
  | _ => true

/-- Standing findings of the relations that are **acting** at `k` (a suspension outside its interval, or a repeal
before its date, is not reported on that day). -/
def activeStanding (c : Corpus) (k : Nat) : List (Relation × Standing) :=
  (standingFindings c k).filter fun p => p.1.actsAt k

/-- The norms as they read at `k` (part suspensions applied). The fallback is never used by `analyzeL2`, which
first checks that `sliceAtP` is known on every representative. -/
def normsAt (i : L2Input) (k : Nat) : List DocNorm := (applyParts i.corpus i.partReadings k i.norms).getD i.norms

def dayOf (i : L2Input) (k : Nat) : DayFindings :=
  { cross := crossFindings i.corpus k (normsAt i k)
  , deleg := (delegFindings i.corpus k).filter isDefect
  , standing := activeStanding i.corpus k }

def dataFindings (i : L2Input) : List String :=
  validateCorpus i.corpus ++ validateDelegations i.corpus i.atomsOf ++ i.placementErrors ++
    missingReadings i.corpus i.partReadings

inductive L2Result
  | unknown (reasons : List String)
  | candidates (days : List (Nat × DayFindings))
  | consistentOn
  deriving Repr, DecidableEq

def L2Input.reps (i : L2Input) : List Nat := i.window.reps i.corpus.breakpoints

def analyzeL2 (i : L2Input) : L2Result :=
  if !(dataFindings i).isEmpty then .unknown (dataFindings i)
  else if !(i.reps.all fun r => (sliceAtP i.corpus i.partReadings r i.norms).isSome) then
    .unknown ["có đơn vị không xác định được hiệu lực"]
  else if i.reps.all fun r => (dayOf i r).clean then .consistentOn
  else .candidates (i.reps.eraseDups.map fun r => (r, dayOf i r))

/-! ## Theorems -/

theorem analyzeL2_unknown_of_invalid (i : L2Input) (h : dataFindings i ≠ []) :
    analyzeL2 i = .unknown (dataFindings i) := by
  have : (dataFindings i).isEmpty = false := by simpa [List.isEmpty_eq_false_iff] using h
  simp [analyzeL2, this]

private theorem filter_congr_mem {α : Type} {l : List α} {p q : α → Bool}
    (h : ∀ x ∈ l, p x = q x) : l.filter p = l.filter q := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.filter_cons]; rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

private theorem flatMap_congr_fun {α β : Type} {l : List α} {f g : α → List β}
    (h : ∀ x, f x = g x) : l.flatMap f = l.flatMap g := by
  have : f = g := funext h
  rw [this]

theorem crossFindings_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂)
    (dns : List DocNorm) : crossFindings c k₁ dns = crossFindings c k₂ dns := by
  have hu : ∀ u, isOnAt c k₁ u = isOnAt c k₂ u := fun u => by simp only [isOnAt, unitInForce_congr h u]
  have hc : clashCandidates c k₁ dns = clashCandidates c k₂ dns := by
    unfold clashCandidates
    exact filter_congr_mem (fun p _ => by cases p; simp only [hu])
  unfold crossFindings
  rw [hc]
  exact flatMap_congr_fun (fun p => by cases p; simp only [resolve_congr h])

theorem standingFindings_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂) :
    standingFindings c k₁ = standingFindings c k₂ := by
  have : (fun r => (r, standing c k₁ r)) = (fun r => (r, standing c k₂ r)) :=
    funext fun r => by rw [standing_congr h r]
  simp only [standingFindings, this]

theorem activeStanding_congr {c : Corpus} {k₁ k₂ : Nat} (h : SameSegment c.breakpoints k₁ k₂) :
    activeStanding c k₁ = activeStanding c k₂ := by
  unfold activeStanding
  rw [standingFindings_congr h]
  apply filter_congr_mem
  intro p hp
  have hr : p.1 ∈ c.rels := by
    simp only [standingFindings, List.mem_filter, List.mem_map] at hp
    obtain ⟨⟨r, hr, he⟩, -⟩ := hp
    rw [← he]; exact hr
  exact Relation.actsAt_congr (fun b hb => h b (by
    simp only [Corpus.breakpoints, List.mem_append, List.mem_flatMap]
    exact Or.inr ⟨p.1, hr, hb⟩))

theorem dayOf_congr {i : L2Input} {k₁ k₂ : Nat} (h : SameSegment i.corpus.breakpoints k₁ k₂) :
    dayOf i k₁ = dayOf i k₂ := by
  simp only [dayOf, normsAt, applyParts_congr h, crossFindings_congr h, delegFindings_congr h, activeStanding_congr h]

/-- **Consistent means every day.** If the result is `consistentOn`, the data had no finding and on every day of
the window the slice is known and there is no cross-document, delegation or standing finding. -/
theorem consistentOn_window {i : L2Input} (h : analyzeL2 i = .consistentOn) {k : Nat}
    (h1 : i.window.start.key ≤ k) (h2 : k < i.window.stop.key) :
    dataFindings i = [] ∧ (sliceAtP i.corpus i.partReadings k i.norms).isSome = true ∧ (dayOf i k).clean = true := by
  unfold analyzeL2 at h
  split at h
  · cases h
  rename_i hv
  split at h
  · cases h
  rename_i hs
  split at h
  rotate_left
  · cases h
  rename_i hc
  obtain ⟨r, hr, hseg⟩ := window_complete i.window i.corpus.breakpoints h1 h2
  have hs' : (i.reps.all fun r => (sliceAtP i.corpus i.partReadings r i.norms).isSome) = true := by
    cases hb : (i.reps.all fun r => (sliceAtP i.corpus i.partReadings r i.norms).isSome) with
    | true => rfl
    | false => rw [hb] at hs; exact absurd rfl hs
  refine ⟨by simpa [List.isEmpty_iff] using hv, ?_, ?_⟩
  · rw [← sliceAtP_congr hseg]
    exact List.all_eq_true.mp hs' r hr
  · rw [← dayOf_congr hseg]
    exact List.all_eq_true.mp hc r hr

/-! ## Printing -/

/-- Pairs of norms of different documents on one act with clashing modalities, at any time. -/
def crossPairs (dns : List DocNorm) : Nat :=
  (dns.flatMap fun x => dns.filter fun y =>
    x.unit.doc != y.unit.doc && x.norm.act == y.norm.act && Incompatible x.norm.modality y.norm.modality).length / 2

private def dateText (k : Nat) : String := s!"{k % 100}/{k / 100 % 100}/{k / 10000}"

private def relText : Relation → String
  | .suspends s t _ => s!"{s.doc} tạm ngừng {t.doc} Điều {t.ref.article}"
  | .repeals s t _ => s!"{s.doc} bãi bỏ {t.doc} Điều {t.ref.article}"
  | .amends s t _ => s!"{s.doc} sửa đổi {t.doc} Điều {t.ref.article}"
  | .suspendsPart s t _ ph => s!"{s.doc} tạm ngừng cụm từ «{ph}» trong {t.doc} Điều {t.ref.article}"
  | r => s!"{r.src.doc}"

private def standingText : Standing → String
  | .ok => "được"
  | .authorized cs => s!"có trao quyền, kèm {cs.length} điều kiện chưa kiểm"
  | .unauthorized => "KHÔNG có trao quyền khớp"
  | .unlabelled => "không biết: đơn vị bị tác động chưa có nhãn phạm vi đã duyệt"
  | .unknown => "không biết: thiếu văn bản"

private def delegText : DelegFinding → String
  | .dangling d => s!"X5 chỗ giao {d} không có văn bản nhận TRONG KHO"
  | .atomUnfilled d a => s!"X5 chỗ giao {d}: atom {a.name} không đơn vị nào nhận"
  | .outsideScope u d a => s!"X6 {u.doc} Điều {u.ref.article} ngoài phạm vi {d}: {a.name}"
  | .wrongIssuer u d iss => s!"X6 {u.doc} sai cơ quan ban hành cho {d}: {iss}"
  | .unknownDeleg u d => s!"lỗi dữ liệu: {u.doc} dẫn ủy quyền không có: {d}"
  | .unanchored u => s!"{u.doc} Điều {u.ref.article} không khớp chỗ giao"
  | .unknownStatus u => s!"không biết hiệu lực: {u.doc} Điều {u.ref.article}"

private def crossText : CrossFinding → String
  | .unresolved a b => s!"X1 chưa giải quyết: {a} / {b}"
  | .hierarchy l h => s!"X2 văn bản dưới ({l}) trái văn bản trên ({h})"
  | .implicitRepeal e l => s!"X3 thay thế ngầm: {e} bởi {l}"
  | .disagree a b => s!"X4 quy tắc bất đồng (không biết): {a} / {b}"
  | .conditional w l cs => s!"{w} thắng {l} có điều kiện ({cs.length} mục chưa kiểm)"
  | .unknown a b => s!"không biết: {a} / {b}"

private def dayLines (d : Nat × DayFindings) : List String :=
  [s!"  Từ {dateText d.1}:"] ++
  (if d.2.clean then ["    (không phát hiện)"] else []) ++
  d.2.cross.map (fun f => "    " ++ crossText f) ++
  d.2.deleg.map (fun f => "    " ++ delegText f) ++
  d.2.standing.map (fun (r, s) => s!"    Tác động lên văn bản bậc cao: {relText r}: {standingText s}")

/-- Insertion sort of the days by date, for printing only. -/
private def sortDays (l : List (Nat × DayFindings)) : List (Nat × DayFindings) :=
  l.foldr (fun d acc => acc.takeWhile (fun e => e.1 < d.1) ++ [d] ++ acc.dropWhile (fun e => e.1 < d.1)) []

def renderL2 (i : L2Input) : List String :=
  [ "BÁO CÁO LEVEL 2 (nhiều văn bản, theo thời gian). Không phải tư vấn pháp lý; không tuyên văn bản nào vô hiệu."
  , match i.status with
    | .proposed => "DỮ LIỆU LIÊN VĂN BẢN CHƯA DUYỆT: mọi mục dưới đây là ỨNG VIÊN."
    | .reviewed who _ => s!"Dữ liệu liên văn bản đã duyệt: {who}."
  , s!"Cửa sổ: {dateText i.window.start.key} đến trước {dateText i.window.stop.key}."
  , s!"Văn bản trong kho: {i.corpus.docs.map (·.id)}"
  , s!"Norm đã mã hóa: {i.norms.length}, của {(i.norms.map (·.unit.doc)).eraseDups}" ] ++
  (if crossPairs i.norms == 0 then
    ["CẢNH BÁO RỖNG: không cặp norm nào của hai văn bản khác nhau cùng hành vi mà trái tính chất; «không có xung đột giữa norm» KHÔNG nói gì về luật."]
   else [s!"Cặp norm liên văn bản có thể trái nhau: {crossPairs i.norms}."]) ++
  (match analyzeL2 i with
    | .unknown rs => "KẾT QUẢ: KHÔNG BIẾT" :: rs.map ("  " ++ ·)
    | .consistentOn => ["KẾT QUẢ: nhất quán trên phần đã mã hóa, trong cửa sổ."]
    | .candidates days => "KẾT QUẢ: CÓ PHÁT HIỆN ỨNG VIÊN" :: (sortDays days).flatMap dayLines) ++
  ["Không mã hóa:"] ++ i.notEncoded.map (fun (a, b) => s!"  - {a}: {b}")

end LexProof
