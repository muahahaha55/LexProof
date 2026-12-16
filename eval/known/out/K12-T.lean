import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Dự thảo Luật Kiến trúc (bản VCCI góp ý, trước Luật 40/2019), Điều 21 khoản 2 với Điều 22 khoản 2, bản T by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* (none declared)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "co_chung_chi_hanh_nghe", source := "Điều 21 khoản 1", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("co_chung_chi_hanh_nghe", 0, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 21"
  , "Điều 21 khoản 1"
  , "Điều 21 khoản 2" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "DT-KT", docType := .law, effective := ⟨2018, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "21.1" .prohibition "chu_tri_thiet_ke" (.not (.sit 0)) [] "Điều 21 khoản 1" []
  , nrm "21.2" .permission "tham_gia_dich_vu_kien_truc" (.not (.sit 0)) [] "Điều 21 khoản 2" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["chu_tri_thiet_ke", "tham_gia_dich_vu_kien_truc"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
