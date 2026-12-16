import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Nghị định 60/2021/NĐ-CP, Điều 4 khoản 3 điểm b với Điều 37 khoản 1, bản N by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Phải trình Hội đồng nhân dân ban hành thì Ủy ban nhân dân không được tự ban hành.
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  []

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  []

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 4"
  , "Điều 4 khoản 3"
  , "Điều 4 khoản 3 điểm b"
  , "Điều 37"
  , "Điều 37 khoản 1" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "60/2021/NĐ-CP", docType := .decree, effective := ⟨2021, 6, 21⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "4.3.b" .prohibition "uy_ban_nhan_dan_tu_ban_hanh_danh_muc" .tt [] "Điều 4 khoản 3 điểm b" []
  , nrm "37.1" .obligation "uy_ban_nhan_dan_tu_ban_hanh_danh_muc" .tt [] "Điều 37 khoản 1" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["uy_ban_nhan_dan_tu_ban_hanh_danh_muc"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
