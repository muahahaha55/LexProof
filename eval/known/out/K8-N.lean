import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Bộ luật Tố tụng hình sự 2015, Điều 252 khoản 5 (dẫn Điều 206) với Điều 451 khoản 1, bản N by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Cụm «ngoài các trường hợp bắt buộc…» nghĩa là trong các trường hợp của Điều 206, Tòa án không được tự trưng cầu.
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "co_can_cu_cho_rang_bi_cao_khong_co_nang_luc_trach_nhiem_hinh_su", source := "Điều 451 khoản 1", domain := .bool }
  , { name := "thuoc_truong_hop_bat_buoc_o_dieu_206", source := "Điều 206", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("co_can_cu_cho_rang_bi_cao_khong_co_nang_luc_trach_nhiem_hinh_su", 0, 1)
  , ("thuoc_truong_hop_bat_buoc_o_dieu_206", 1, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 206"
  , "Điều 252"
  , "Điều 252 khoản 5"
  , "Điều 451"
  , "Điều 451 khoản 1" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "101/2015/QH13", docType := .law, effective := ⟨2018, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "252.5" .permission "toa_an_tu_trung_cau_giam_dinh" (.not (.sit 1)) [] "Điều 252 khoản 5" []
  , nrm "252.5.ngoai" .prohibition "toa_an_tu_trung_cau_giam_dinh" (.sit 1) [] "Điều 252 khoản 5" []
  , nrm "451.1" .obligation "toa_an_tu_trung_cau_giam_dinh" (.sit 0) [] "Điều 451 khoản 1" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["toa_an_tu_trung_cau_giam_dinh"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
