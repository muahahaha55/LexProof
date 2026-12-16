import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Nghị định 98/2021/NĐ-CP, Điều 1 khoản 2 điểm đ với Điều 48 khoản 1 điểm a, bản N by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 1 khoản 2 là một quy định ngang hàng «không phải xin phép», không phải ngoại lệ chung của cả Nghị định.
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "chua_co_so_luu_hanh", source := "Điều 48 khoản 1 điểm a", domain := .bool }
  , { name := "nhap_chi_de_nghien_cuu_kiem_dinh_dao_tao", source := "Điều 48 khoản 1 điểm a", domain := .bool }
  , { name := "san_pham_ruo_hoac_luo", source := "Điều 1 khoản 2 điểm đ", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("chua_co_so_luu_hanh", 0, 1)
  , ("nhap_chi_de_nghien_cuu_kiem_dinh_dao_tao", 1, 1)
  , ("san_pham_ruo_hoac_luo", 2, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 1"
  , "Điều 1 khoản 2"
  , "Điều 1 khoản 2 điểm đ"
  , "Điều 48"
  , "Điều 48 khoản 1"
  , "Điều 48 khoản 1 điểm a" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "98/2021/NĐ-CP", docType := .decree, effective := ⟨2022, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "48.1.a" .prohibition "nhap_khau_khong_co_giay_phep" (.and (.sit 0) (.sit 1)) [] "Điều 48 khoản 1 điểm a" []
  , nrm "1.2.đ" .permission "nhap_khau_khong_co_giay_phep" (.sit 2) [] "Điều 1 khoản 2 điểm đ" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["nhap_khau_khong_co_giay_phep"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
