import LexProof.Verify.Delegation
import LexProof.Laws.Level2Alcohol

/-!
# Level 2, step S2: what Luật 44/2019/QH14 delegates to the Government, and what Nghị định 24/2020/NĐ-CP gives

**ỨNG VIÊN — DỮ LIỆU LEVEL 2 CHƯA DUYỆT.** Every datum is `proposed`; source sentences are quoted in
`data/level2/alcohol-s2.md`. This module checks the **interface** only (which delegations exist, which units of
the decree receive them, which encoded open atoms they give). It does not check the **content** of the decree
against the law (S2b), and it never says a document is lawful or not.

Corpus: the S1 corpus (Luật 44, Nghị quyết 66.18, Luật 64/2025) plus Nghị định 24/2020/NĐ-CP (D2). The delegating
units are the eight places of Luật 44 with «Chính phủ quy định» or «theo quy định của Chính phủ».
-/

namespace LexProof.Level2.Delegation

open LexProof
open LexProof.Level2.Alcohol (d0 d1 d3)

def status : DataStatus := .proposed

def d2 : DocId := "24/2020/NĐ-CP"

def docD2 : Doc :=
  { id := d2, docType := .decree, issuer := "Chính phủ", rank := 5
  , rankSource := ⟨d0, .unit { article := 4, clause := some 5 }⟩
  , issued := ⟨2020, 2, 24⟩, inForce := { since := ⟨2020, 2, 24⟩ }
  , inForceSource := ⟨d2, .unit { article := 26 }⟩ }

private def u1 (a : Nat) (k : Option Nat := none) (p : Option String := none) (b : Option String := none) : UnitRef :=
  ⟨d1, { article := a, clause := k, point := p, branch := b }⟩
private def u2 (a : Nat) (k : Option Nat := none) : UnitRef := ⟨d2, { article := a, clause := k }⟩
private def at1 (n : String) : AtomRef := ⟨d1, n⟩

def atomExc1821 : AtomRef := at1 "thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21"
def atomSizeDist : AtomRef := at1 "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can"
def atomWarning : AtomRef := at1 "quang_cao_co_canh_bao_tac_hai_ruou_bia"
def atomAgeFilter : AtomRef := at1 "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap"
def atomOnlineMinor : AtomRef := at1 "thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia"

/-- The interface: Luật 44's delegations to the Government. `scope` lists the encoded open atoms of `Law44`. -/
def delegations : List Relation :=
  [ .delegates "L44.9.2" (u1 9 (some 2)) "Chính phủ" []
  , .delegates "L44.10.7" (u1 10 (some 7)) "Chính phủ" []
  , .delegates "L44.12.3.c" (u1 12 (some 3) (some "c") (some "ii")) "Chính phủ" [atomExc1821]
  , .delegates "L44.12.6" (u1 12 (some 6)) "Chính phủ" [atomSizeDist, atomWarning, atomAgeFilter]
  , .delegates "L44.15.5" (u1 15 (some 5)) "Chính phủ" []
  , .delegates "L44.16.3" (u1 16 (some 3)) "Chính phủ" [atomOnlineMinor]
  , .delegates "L44.26.3" (u1 26 (some 3)) "Chính phủ" []
  , .delegates "L44.28.3" (u1 28 (some 3)) "Chính phủ" [] ]

/-- The implementation in Nghị định 24/2020/NĐ-CP. Điều 15–25 (trách nhiệm quản lý nhà nước) are covered by the
decree's own scope clause (Điều 1) but match no delegating unit of Luật 44: `fills = none`. -/
def receivers : List Relation :=
  [ .details (u2 3) (some "L44.10.7") []
  , .details (u2 4) (some "L44.9.2") []
  , .details (u2 14) (some "L44.9.2") []
  , .details (u2 5 (some 1)) (some "L44.12.3.c") [atomExc1821]
  , .details (u2 5 (some 2)) (some "L44.12.6") [atomSizeDist]
  , .details (u2 5 (some 3)) (some "L44.12.6") [atomWarning]
  , .details (u2 5 (some 4)) (some "L44.12.6") [atomAgeFilter]
  , .details (u2 6) (some "L44.16.3") [atomOnlineMinor] ] ++
  ((List.range 7).map fun i => .details (u2 (7 + i)) (some "L44.26.3") []) ++
  ((List.range 11).map fun i => .details (u2 (15 + i)) none [])

def corpus : Corpus :=
  { docs := Alcohol.corpus.docs ++ [docD2], rels := Alcohol.corpus.rels ++ delegations ++ receivers }

def law44Atoms : List String := Laws.Law44.tS.map (·.name)

theorem corpus_valid : validateCorpus corpus = [] := by decide +kernel
theorem delegations_valid : validateDelegations corpus (fun d => if d == d1 then law44Atoms else []) = [] := by
  decide +kernel

def window : Window := { start := ⟨2020, 1, 1⟩, stop := ⟨2028, 1, 1⟩ }

/-- The findings on each representative day, without the `unanchored` items (listed apart below). -/
def timeline : List (Nat × List DelegFinding) :=
  (window.reps corpus.breakpoints).map fun r =>
    (r, (delegFindings corpus r).filter fun | .unanchored _ => false | _ => true)

/-- Before the decree takes effect (2020-01-01 to 2020-02-23) every delegation of Luật 44 is dangling in the
corpus; from 2020-02-24 only Điều 15 khoản 5 and Điều 28 khoản 3 are, and during Nghị quyết 66.18 only Điều 28
khoản 3 (Điều 15, with its khoản 5, is suspended). No atom is unfilled, no receiver is outside its scope. -/
theorem timeline_eq : timeline =
    [ (20200101, [.dangling "L44.9.2", .dangling "L44.10.7", .dangling "L44.12.3.c", .dangling "L44.12.6",
        .dangling "L44.15.5", .dangling "L44.16.3", .dangling "L44.26.3", .dangling "L44.28.3"])
    , (20250401, [.dangling "L44.15.5", .dangling "L44.28.3"])
    , (20200101, [.dangling "L44.9.2", .dangling "L44.10.7", .dangling "L44.12.3.c", .dangling "L44.12.6",
        .dangling "L44.15.5", .dangling "L44.16.3", .dangling "L44.26.3", .dangling "L44.28.3"])
    , (20260701, [.dangling "L44.28.3"]), (20270301, [.dangling "L44.15.5", .dangling "L44.28.3"])
    , (20200224, [.dangling "L44.15.5", .dangling "L44.28.3"])
    , (20260701, [.dangling "L44.28.3"]), (20270301, [.dangling "L44.15.5", .dangling "L44.28.3"])
    , (20260701, [.dangling "L44.28.3"]), (20270301, [.dangling "L44.15.5", .dangling "L44.28.3"])
    , (20260701, [.dangling "L44.28.3"]), (20270301, [.dangling "L44.15.5", .dangling "L44.28.3"]) ] := by
  decide +kernel

/-- Units of the decree that detail the law with no delegating unit identified (reported apart, not defects). -/
theorem unanchored_today :
    ((delegFindings corpus (Date.key ⟨2026, 11, 29⟩)).filter fun | .unanchored _ => true | _ => false).length
      = 11 := by decide +kernel

/-- What this module does not encode, and why. -/
def notEncoded : List (String × String) :=
  [ ("nội dung của các đơn vị nhận (S2b)",
      "ở module này chỉ kiểm giao diện (ai nhận, nhận atom nào); nội dung điền vào 5 atom mở ở `Laws/Level2Fill.lean` (bước S2b)")
  , ("Nghị định 105/2017 (sửa bởi 17/2020) với Luật 44 Điều 15 khoản 5",
      "có thể là văn bản nhận; chưa ghi quan hệ vì chưa ai đọc xác nhận (câu hỏi Q16)")
  , ("văn bản xử phạt với Luật 44 Điều 28 khoản 3",
      "Nghị định 117/2020 (tới 14/5/2026, ngoài kho) và Nghị định 90/2026 (từ 15/5/2026) có thể là văn bản nhận; chưa ghi quan hệ ở bước này")
  , ("Nghị định 24/2020 Điều 15–25",
      "không khớp chỗ giao nào của Luật 44; có thể dựa trên thẩm quyền chung của Chính phủ theo luật về ban hành văn bản (lúc ban hành là Luật 80/2015, ngoài kho); công cụ không kiểm thẩm quyền đó") ]

def report : List String :=
  [ "LEVEL 2 — BƯỚC S2 (giao diện ủy quyền). ỨNG VIÊN: dữ liệu chưa duyệt; «treo» nghĩa là không có văn bản nhận TRONG KHO." ] ++
  timeline.map (fun (r, fs) => s!"  {r}: {repr fs}") ++ [ "Không mã hóa:" ] ++ notEncoded.map (fun (a, b) => s!"  - {a}: {b}")

end LexProof.Level2.Delegation
