import LexProof.Verify.Standing
import LexProof.Laws.Level2Alcohol

/-!
# Level 2: ca C24 under the collision readings — Luật 44, Nghị quyết 66.18, Nghị quyết 206/2025/QH15

**ỨNG VIÊN — DỮ LIỆU LEVEL 2 CHƯA DUYỆT; NHÃN PHẠM VI LÀ GIẢ ĐỊNH ĐỂ HỎI CHUYÊN GIA.** Step S1
(`Level2Alcohol`) took Nghị quyết 66.18's suspensions of Luật 44 as stated. But 66.18 (Government, rank 5) acts on
a law (rank 2): by M1 that does not take effect unless an authorization lets it. Its legal basis names Nghị quyết
206/2025/QH15, whose Điều 4 khoản 2 lets the Government adjust laws for a time, except in the domains of Điều 1
khoản 2. Whether Luật 44 Điều 5 khoản 11 falls in one of those domains is question **Q15**; the tool does not
decide it. So the result is given **per reading and per labelling**, as a table (`c24_table`); no row is chosen.

Sources: `data/level2/alcohol-s3.md`.
-/

namespace LexProof.Level2.C24

open LexProof
open LexProof.Level2.Alcohol (d0 d1 d3)

def d11 : DocId := "206/2025/QH15"

def docD11 : Doc :=
  { id := d11, docType := .other "nghị quyết", issuer := "Quốc hội", rank := 2
  , rankSource := ⟨d0, .unit { article := 4, clause := some 2 }⟩
  , issued := ⟨2025, 6, 24⟩
  -- «có hiệu lực thi hành từ ngày được thông qua đến hết ngày 28 tháng 02 năm 2027»; thông qua 24/6/2025.
  , inForce := { since := ⟨2025, 6, 24⟩, until? := some ⟨2027, 3, 1⟩ }
  , inForceSource := ⟨d11, .unit { article := 7, clause := some 1 }⟩ }

/-- Domains excluded by Nghị quyết 206/2025/QH15 Điều 1 khoản 2. -/
def excluded : List DomainTag :=
  [ "quyền con người, quyền và nghĩa vụ cơ bản của công dân phải do luật định"
  , "hạn chế quyền con người, quyền công dân", "tội phạm và hình phạt", "tố tụng tư pháp"
  , "nguyên tắc cơ bản về tổ chức bộ máy" ]

/-- Facts outside the texts that Điều 4 khoản 2 and Điều 5 require; the tool never checks them. -/
def conditions : List String :=
  [ "Chính phủ báo cáo Ủy ban Thường vụ Quốc hội, Quốc hội tại phiên họp, kỳ họp gần nhất (Điều 4 khoản 2)"
  , "nếu luật không do Chính phủ trình: đã xin ý kiến cơ quan trình luật và báo cáo Ủy ban Thường vụ Quốc hội trước khi ban hành (Điều 4 khoản 2 điểm a)"
  , "nếu điều chỉnh vấn đề luật chưa quy định hoặc tác động lớn: đã xin ý kiến cơ quan có thẩm quyền của Đảng (Điều 4 khoản 2 điểm b)"
  , "dự thảo đã qua Hội đồng thẩm định độc lập (Điều 5 khoản 2)" ]

def authorization : Relation :=
  .authorizesOverride ⟨d11, { article := 4, clause := some 2 }⟩ "Chính phủ" 2
    { since := ⟨2025, 6, 24⟩, until? := some ⟨2027, 3, 1⟩ } excluded conditions

/-- «Căn cứ Nghị quyết số 206/2025/QH15 của Quốc hội …» in the preamble of Nghị quyết 66.18. -/
def basis : Relation := .basedOn ⟨d3, .preamble⟩ d3 d11

private def k11i : UnitRef := ⟨d1, { article := 5, clause := some 11, branch := some "i" }⟩
private def a15 : UnitRef := ⟨d1, { article := 15 }⟩
private def tag (u : UnitRef) (ts : List DomainTag) : Relation := .tags ⟨d1, .unit u.ref⟩ u ts

/-- Three labellings of the two suspended units, to ask Q15 — **assumptions, not data**. -/
inductive Labels | businessOnly | basicRight | none_
  deriving Repr, DecidableEq

def Labels.rels : Labels → List Relation
  | .businessOnly => [tag k11i ["điều kiện kinh doanh"], tag a15 ["điều kiện kinh doanh"]]
  | .basicRight => [tag k11i ["điều kiện kinh doanh", excluded[0]!], tag a15 ["điều kiện kinh doanh"]]
  | .none_ => []

def corpus (l : Labels) : Corpus :=
  { docs := Alcohol.corpus.docs ++ [docD11], rels := Alcohol.corpus.rels ++ [authorization, basis] ++ l.rels }

theorem corpus_valid : (([Labels.businessOnly, .basicRight, .none_].map fun l => validateCorpus (corpus l))) =
    [[], [], []] := by decide +kernel

/-- Is the prohibition of Luật 44 Điều 5 khoản 11 nhánh (i) in force at `d`, under reading `rd` and labelling `l`? -/
def c24 (l : Labels) (rd : Reading) (d : Date) : Option Bool :=
  (sliceAtR (corpus l) rd d.key Alcohol.dns).map fun ns => ns.any (·.id == "Điều 5:5.11.i")

/-- Standing of the suspension of Điều 5 khoản 11 nhánh (i) at `d` (the first relation of the S1 corpus). -/
def standingI (l : Labels) (d : Date) : Option Standing := Alcohol.rels.head?.map (standing (corpus l) d.key)

def mid : Date := ⟨2026, 8, 1⟩

/-- **The table.** While Nghị quyết 66.18 is in force (here 01/8/2026):
* `asStated`: suspended (S1).
* `strict`: in force (M1: the Government's resolution does not act on the law).
* `authorizedOnly`: depends on Q15 — suspended **with conditions** if khoản 11 is only a business condition;
  in force if it is labelled as basic-rights content (excluded domain); **unknown** if unlabelled. -/
theorem c24_table :
    ([Labels.businessOnly, .basicRight, .none_].map fun l =>
      ([Reading.asStated, .authorizedOnly, .strict].map fun rd => c24 l rd mid)) =
    [ [some false, some false, some true]
    , [some false, some true, some true]
    , [some false, none, some true] ] := by decide +kernel

theorem standing_table :
    [standingI .businessOnly mid, standingI .basicRight mid, standingI .none_ mid] =
      [some (.authorized conditions), some .unauthorized, some .unlabelled] := by decide +kernel

/-- Before Nghị quyết 66.18 takes effect, and after it expires, the prohibition is in force under every reading
and labelling. -/
theorem c24_outside :
    ([⟨2026, 6, 30⟩, ⟨2027, 3, 1⟩] : List Date).all (fun d =>
      [Labels.businessOnly, .basicRight, .none_].all fun l =>
        [Reading.asStated, .authorizedOnly, .strict].all fun rd => c24 l rd d == some true) = true := by
  decide +kernel

/-- L2-a: over the window 2026–2027 each row is fixed between breakpoints, so the table above, the two dates
outside, and these representatives describe every day. -/
theorem reps (l : Labels) : (Alcohol.window.reps (corpus l).breakpoints).eraseDups =
    [20260101, 20260701, 20270301] := by
  cases l <;> decide +kernel

end LexProof.Level2.C24
