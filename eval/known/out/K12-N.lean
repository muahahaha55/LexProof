import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Dự thảo Luật Kiến trúc (bản VCCI góp ý, trước Luật 40/2019), Điều 21 khoản 2 với Điều 22 khoản 2, bản N by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Được miễn đăng ký hành nghề thì được làm chủ nhiệm, chủ trì thiết kế khi chưa đăng ký.
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "co_giai_thuong_hoac_da_chu_nhiem_chu_tri_nhieu_do_an", source := "Điều 21 khoản 2", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("co_giai_thuong_hoac_da_chu_nhiem_chu_tri_nhieu_do_an", 0, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 21"
  , "Điều 21 khoản 2"
  , "Điều 22"
  , "Điều 22 khoản 2" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "DT-KT", docType := .law, effective := ⟨2018, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "21.2" .permission "chu_nhiem_chu_tri_khi_chua_dang_ky" (.sit 0) [] "Điều 21 khoản 2" []
  , nrm "22.2" .prohibition "chu_nhiem_chu_tri_khi_chua_dang_ky" .tt [] "Điều 22 khoản 2" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["chu_nhiem_chu_tri_khi_chua_dang_ky"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
