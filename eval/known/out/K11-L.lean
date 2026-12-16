import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Dự thảo Luật về văn bản quy phạm pháp luật, bản 14/8/2026, Điều 51 khoản 2, khoản 3 với Điều 8 khoản 3, bản L by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* (none declared)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "so_ngay_tu_khi_ky_den_thoi_diem_co_hieu_luc_cua_noi_dung_duoc_giao", source := "Điều 51 khoản 1", domain := .enum [⟨"dưới 5 ngày", "Điều 51 khoản 1"⟩, ⟨"từ 5 đến dưới 10 ngày", "Điều 51 khoản 1"⟩, ⟨"từ 10 đến dưới 45 ngày", "Điều 51 khoản 1"⟩, ⟨"từ 45 ngày trở lên", "Điều 51 khoản 1"⟩] }
  , { name := "co_quan_ban_hanh_van_ban_chi_tiet", source := "Điều 51 khoản 1", domain := .enum [⟨"trung ương", "Điều 51 khoản 1"⟩, ⟨"địa phương", "Điều 51 khoản 1"⟩] }
  , { name := "thu_tuc_ban_hanh_van_ban_chi_tiet", source := "Điều 51 khoản 2", domain := .enum [⟨"thông thường", "Điều 51 khoản 2"⟩, ⟨"rút gọn hoặc đặc biệt, áp dụng trực tiếp", "Điều 51 khoản 2"⟩, ⟨"rút gọn hoặc đặc biệt, còn văn bản chi tiết hoặc hướng dẫn", "Điều 51 khoản 2"⟩] } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("so_ngay_tu_khi_ky_den_thoi_diem_co_hieu_luc_cua_noi_dung_duoc_giao = dưới 5 ngày", 0, 0)
  , ("so_ngay_tu_khi_ky_den_thoi_diem_co_hieu_luc_cua_noi_dung_duoc_giao = từ 5 đến dưới 10 ngày", 0, 1)
  , ("so_ngay_tu_khi_ky_den_thoi_diem_co_hieu_luc_cua_noi_dung_duoc_giao = từ 10 đến dưới 45 ngày", 0, 2)
  , ("so_ngay_tu_khi_ky_den_thoi_diem_co_hieu_luc_cua_noi_dung_duoc_giao = từ 45 ngày trở lên", 0, 3)
  , ("co_quan_ban_hanh_van_ban_chi_tiet = trung ương", 1, 0)
  , ("co_quan_ban_hanh_van_ban_chi_tiet = địa phương", 1, 1)
  , ("thu_tuc_ban_hanh_van_ban_chi_tiet = thông thường", 2, 0)
  , ("thu_tuc_ban_hanh_van_ban_chi_tiet = rút gọn hoặc đặc biệt, áp dụng trực tiếp", 2, 1)
  , ("thu_tuc_ban_hanh_van_ban_chi_tiet = rút gọn hoặc đặc biệt, còn văn bản chi tiết hoặc hướng dẫn", 2, 2) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 8"
  , "Điều 8 khoản 3"
  , "Điều 51"
  , "Điều 51 khoản 1"
  , "Điều 51 khoản 2"
  , "Điều 51 khoản 2 điểm a"
  , "Điều 51 khoản 2 điểm b" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "DT-VBQPPL", docType := .law, effective := ⟨2026, 8, 14⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "8.3" .obligation "cho_van_ban_chi_tiet_co_hieu_luc_cung_thoi_diem_voi_noi_dung_duoc_giao" .tt [] "Điều 8 khoản 3" []
  , nrm "51.1" .prohibition "cho_van_ban_chi_tiet_co_hieu_luc_cung_thoi_diem_voi_noi_dung_duoc_giao" (.and (.sit 6) (.or (.and (.sit 4) (.or (.sit 0) (.or (.sit 1) (.sit 2)))) (.and (.sit 5) (.or (.sit 0) (.sit 1))))) [] "Điều 51 khoản 1" []
  , nrm "51.2.a" .permission "cho_van_ban_chi_tiet_co_hieu_luc_cung_thoi_diem_voi_noi_dung_duoc_giao" (.sit 7) [] "Điều 51 khoản 2 điểm a" []
  , nrm "51.2.b" .prohibition "cho_van_ban_chi_tiet_co_hieu_luc_cung_thoi_diem_voi_noi_dung_duoc_giao" (.and (.sit 8) (.or (.and (.sit 4) (.or (.sit 0) (.sit 1))) (.and (.sit 5) (.sit 0)))) [] "Điều 51 khoản 2 điểm b" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["cho_van_ban_chi_tiet_co_hieu_luc_cung_thoi_diem_voi_noi_dung_duoc_giao"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
