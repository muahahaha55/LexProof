import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Dự thảo Luật Viên chức (sửa đổi), bản trình thông qua 10/12/2025, Điều 8 khoản 5 với Điều 13 khoản 1, bản N by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* «Hợp đồng làm việc» ở 8.5 và «hợp đồng lao động hoặc hợp đồng dịch vụ» ở 13.1 là cùng một việc: ký hợp đồng để làm cho đơn vị khác.
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "phap_luat_nganh_khong_cam", source := "Điều 13 khoản 1", domain := .bool }
  , { name := "khong_xung_dot_loi_ich", source := "Điều 13 khoản 1", domain := .bool }
  , { name := "khong_vi_pham_dao_duc_nghe_nghiep", source := "Điều 13 khoản 1", domain := .bool }
  , { name := "thoa_thuan_trong_hop_dong_lam_viec", source := "Điều 13 khoản 1", domain := .enum [⟨"có, và không trái", "Điều 13 khoản 1"⟩, ⟨"có, và trái", "Điều 13 khoản 1"⟩, ⟨"chưa có", "Điều 13 khoản 1"⟩] }
  , { name := "duoc_dong_y_bang_van_ban", source := "Điều 13 khoản 1", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("phap_luat_nganh_khong_cam", 0, 1)
  , ("khong_xung_dot_loi_ich", 1, 1)
  , ("khong_vi_pham_dao_duc_nghe_nghiep", 2, 1)
  , ("thoa_thuan_trong_hop_dong_lam_viec = có, và không trái", 3, 0)
  , ("thoa_thuan_trong_hop_dong_lam_viec = có, và trái", 3, 1)
  , ("thoa_thuan_trong_hop_dong_lam_viec = chưa có", 3, 2)
  , ("duoc_dong_y_bang_van_ban", 4, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 8"
  , "Điều 8 khoản 5"
  , "Điều 13"
  , "Điều 13 khoản 1" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "DT-VC", docType := .law, effective := ⟨2025, 12, 10⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "8.5" .prohibition "ky_hop_dong_lam_cho_don_vi_khac" .tt [] "Điều 8 khoản 5" []
  , nrm "13.1" .permission "ky_hop_dong_lam_cho_don_vi_khac" (.and (.sit 0) (.and (.sit 1) (.and (.sit 2) (.or (.sit 3) (.and (.sit 5) (.sit 6)))))) [] "Điều 13 khoản 1" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["ky_hop_dong_lam_cho_don_vi_khac"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
