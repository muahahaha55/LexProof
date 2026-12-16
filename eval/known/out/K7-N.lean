import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Bộ luật Tố tụng hình sự 2015, Điều 90 khoản 1 điểm b với Điều 206 khoản 5, bản N by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Danh sách ở Điều 206 là đóng: tiền không bị nghi là giả thì được phép không giám định.
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "vat_chung", source := "Điều 90 khoản 1 điểm b", domain := .enum [⟨"tiền", "Điều 90 khoản 1 điểm b"⟩, ⟨"vàng, bạc, kim khí quý, đá quý, đồ cổ", "Điều 90 khoản 1 điểm b"⟩, ⟨"chất nổ, chất cháy, chất độc, vũ khí", "Điều 90 khoản 1 điểm b"⟩, ⟨"vật khác", "Điều 90 khoản 1 điểm b"⟩] }
  , { name := "co_can_cu_nghi_la_tien_gia", source := "Điều 206 khoản 5", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("vat_chung = tiền", 0, 0)
  , ("vat_chung = vàng, bạc, kim khí quý, đá quý, đồ cổ", 0, 1)
  , ("vat_chung = chất nổ, chất cháy, chất độc, vũ khí", 0, 2)
  , ("vat_chung = vật khác", 0, 3)
  , ("co_can_cu_nghi_la_tien_gia", 1, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 90"
  , "Điều 90 khoản 1"
  , "Điều 90 khoản 1 điểm b"
  , "Điều 206"
  , "Điều 206 khoản 5" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "101/2015/QH13", docType := .law, effective := ⟨2018, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "90.1.b" .prohibition "khong_trung_cau_giam_dinh_vat_chung" (.or (.sit 0) (.or (.sit 1) (.sit 2))) [] "Điều 90 khoản 1 điểm b" []
  , nrm "206.5" .prohibition "khong_trung_cau_giam_dinh_vat_chung" (.or (.and (.sit 0) (.sit 4)) (.or (.sit 1) (.sit 2))) [] "Điều 206 khoản 5" []
  , nrm "206.5.ngoai" .permission "khong_trung_cau_giam_dinh_vat_chung" (.and (.sit 0) (.not (.sit 4))) [] "Điều 206 khoản 5" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["khong_trung_cau_giam_dinh_vat_chung"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
