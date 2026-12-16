import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Dự thảo Luật Quản lý thuế (sửa đổi) (trước Luật 38/2019), Điều 49 khoản 2 với Điều 145 khoản 3, bản L by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* KHÔNG TÌM ĐƯỢC bản dự thảo; điều kiện của 145.3 bị nguồn lược bỏ, nên kết quả L tính là «không biết».
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "thoi_diem_khai_bo_sung", source := "Điều 49 khoản 2", domain := .enum [⟨"trước khi công bố quyết định thanh tra, kiểm tra", "Điều 49 khoản 2"⟩, ⟨"trong khi thanh tra, kiểm tra", "Điều 49 khoản 2"⟩, ⟨"sau kết luận", "Điều 49 khoản 2"⟩] } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("thoi_diem_khai_bo_sung = trước khi công bố quyết định thanh tra, kiểm tra", 0, 0)
  , ("thoi_diem_khai_bo_sung = trong khi thanh tra, kiểm tra", 0, 1)
  , ("thoi_diem_khai_bo_sung = sau kết luận", 0, 2) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 49"
  , "Điều 49 khoản 2"
  , "Điều 145"
  , "Điều 145 khoản 3" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "DT-QLT", docType := .law, effective := ⟨2018, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "49.2" .permission "xu_phat_nguoi_nop_thue_da_khai_bo_sung" (.sit 1) [] "Điều 49 khoản 2" []
  , nrm "145.3" .prohibition "xu_phat_nguoi_nop_thue_da_khai_bo_sung" .tt [] "Điều 145 khoản 3" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["xu_phat_nguoi_nop_thue_da_khai_bo_sung"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
