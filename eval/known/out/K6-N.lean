import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Dự thảo Luật Đầu tư kinh doanh, bản 29/8/2025, Điều 25 khoản 2 với Điều 26 khoản 1 điểm b, bản N by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Bỏ qua câu «trừ trường hợp…» của 25.2, như cách VCCI tóm tắt khoản này.
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "hinh_thuc_lua_chon_nha_dau_tu", source := "Điều 25 khoản 1", domain := .enum [⟨"đấu giá quyền sử dụng đất", "Điều 25 khoản 1"⟩, ⟨"đấu thầu lựa chọn nhà đầu tư", "Điều 25 khoản 1"⟩, ⟨"chấp thuận nhà đầu tư", "Điều 25 khoản 1"⟩] }
  , { name := "du_an_thuoc_dieu_27_hoac_28", source := "Điều 26 khoản 1", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("hinh_thuc_lua_chon_nha_dau_tu = đấu giá quyền sử dụng đất", 0, 0)
  , ("hinh_thuc_lua_chon_nha_dau_tu = đấu thầu lựa chọn nhà đầu tư", 0, 1)
  , ("hinh_thuc_lua_chon_nha_dau_tu = chấp thuận nhà đầu tư", 0, 2)
  , ("du_an_thuoc_dieu_27_hoac_28", 1, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 2"
  , "Điều 26"
  , "Điều 26 khoản 1"
  , "Điều 26 khoản 1 điểm b" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "DT-DTKD", docType := .law, effective := ⟨2025, 8, 29⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "25.2" .prohibition "dau_gia_dau_thau_khi_chua_co_chap_thuan_chu_truong" (.or (.sit 0) (.sit 1)) [] "Điều 25 khoản 2" []
  , nrm "26.1.b" .permission "dau_gia_dau_thau_khi_chua_co_chap_thuan_chu_truong" (.and (.or (.sit 0) (.sit 1)) (.not (.sit 3))) [] "Điều 26 khoản 1 điểm b" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["dau_gia_dau_thau_khi_chua_co_chap_thuan_chu_truong"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
