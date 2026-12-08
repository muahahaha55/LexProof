import LexProof.Verify.Timeline
import LexProof.Verify.PartSuspend
import LexProof.Laws.Law44

/-!
# Level 2, step S1: Luật 44/2019/QH14 with Nghị quyết 66.18/2026/NQ-CP over time (ca C24)

**ỨNG VIÊN — DỮ LIỆU LEVEL 2 CHƯA DUYỆT.** Every datum below is `proposed`; its source sentence is quoted in
`data/level2/alcohol-s1.md`. Only time slicing is done here (which norms of Luật 44 are in force at a date).
No conflict between documents is decided (S3), and nothing here says whether a document is lawful.

Documents: Luật 44/2019/QH14 (D1), Nghị quyết 66.18/2026/NQ-CP (D3), and the law on legal documents
64/2025/QH15 (D0) as the source of ranks. Relations: three suspensions from D3 Phụ lục I.2 Mục 3 Tiểu mục 3.2
phần B: mục I and II suspend whole units; mục III suspends a phrase inside khoản 1 Điều 16 (`suspendsPart`,
ADR-0037), read through `partReadings`.
-/

namespace LexProof.Level2.Alcohol

open LexProof

def status : DataStatus := .proposed

def d0 : DocId := "64/2025/QH15"
def d1 : DocId := "44/2019/QH14"
def d3 : DocId := "66.18/2026/NQ-CP"

/-- Rank source: D0 Điều 4 (text as replaced by 87/2025/QH15 Điều 1 khoản 1; khoản 2 and khoản 5 have the same
wording and numbering in both versions). Reading the order of the list as rank is question Q14. -/
private def rankOf (k : Nat) : SrcRef := ⟨d0, .unit { article := 4, clause := some k }⟩

def docs : List Doc :=
  [ { id := d0, docType := .law, issuer := "Quốc hội", rank := 2, rankSource := rankOf 2
    , issued := ⟨2025, 2, 19⟩, inForce := { since := ⟨2025, 4, 1⟩ }
    , inForceSource := ⟨d0, .unit { article := 71, clause := some 1 }⟩ }
  , { id := d1, docType := .law, issuer := "Quốc hội", rank := 2, rankSource := rankOf 2
    , issued := ⟨2019, 6, 14⟩, inForce := { since := ⟨2020, 1, 1⟩ }
    , inForceSource := ⟨d1, .unit { article := 36, clause := some 1 }⟩ }
  -- «có hiệu lực thi hành từ ngày 01 tháng 7 năm 2026 đến hết ngày 28 tháng 02 năm 2027»: until 2027-03-01.
  , { id := d3, docType := .other "nghị quyết", issuer := "Chính phủ", rank := 5, rankSource := rankOf 5
    , issued := ⟨2026, 5, 18⟩, inForce := { since := ⟨2026, 7, 1⟩, until? := some ⟨2027, 3, 1⟩ }
    , inForceSource := ⟨d3, .unit { article := 7, clause := some 1 }⟩ } ]

private def d3during : Interval := { since := ⟨2026, 7, 1⟩, until? := some ⟨2027, 3, 1⟩ }
private def annexB (item : String) : SrcRef :=
  ⟨d3, .annex ["Phụ lục I.2", "Mục 3", "Tiểu mục 3.2", "B", item]⟩

def rels : List Relation :=
  [ -- «Không thực hiện quy định “Kinh doanh rượu không có giấy phép hoặc không đăng ký” tại khoản 11 Điều 5»:
    -- the quoted words are branch (i) of khoản 11 in the project notation of `Law44`.
    .suspends (annexB "I") ⟨d1, { article := 5, clause := some 11, branch := some "i" }⟩ d3during
  , -- «Không thực hiện điều kiện quy định tại Điều 15»: read as suspending every encoded norm of Điều 15.
    .suspends (annexB "II") ⟨d1, { article := 15 }⟩ d3during
  , -- «Không thực hiện quy định “Đáp ứng quy định tại khoản 4, khoản 5 Điều 15” tại khoản 1 Điều 16».
    .suspendsPart (annexB "III") ⟨d1, { article := 16, clause := some 1 }⟩ d3during
      "Đáp ứng quy định tại khoản 4, khoản 5 Điều 15" ]

def corpus : Corpus := { docs := docs, rels := rels }

/-- What this module does not encode, and why. Each item can make a result below wrong in the real world. -/
def notEncoded : List (String × String) :=
  [ ("cách đọc mục III của D3 Phụ lục I.2 Mục 3 Tiểu mục 3.2 phần B",
      "giả định atom «đáp ứng khoản 4, khoản 5 Điều 15 và Điều 18» đúng khi và chỉ khi cả hai phần đúng, nên bỏ cụm từ thì còn «đáp ứng Điều 18» (chưa ai duyệt); các cách đọc «chỉ khi có căn cứ», «chặt» chưa áp cho tạm ngừng một phần")
  , ("D3 Điều 7 khoản 4",
      "một mục của D3 hết hiệu lực sớm khi có văn bản khác về thủ tục hành chính có hiệu lực trước 28/02/2027; kho chưa có văn bản như vậy, nên ngày kết thúc là 01/3/2027 chỉ đúng nếu không có văn bản đó")
  , ("D11 (Nghị quyết 206/2025/QH15) Điều 7 khoản 2",
      "quy định tương ứng của D3 chấm dứt khi luật được sửa hay ban hành mới; như trên")
  , ("D3 Điều 7 khoản 3",
      "ưu tiên của D3 là việc của bước S3 (xử lý xung đột), không phải của lát cắt thời gian")
  , ("đọc mục II là tạm ngừng mọi norm Điều 15",
      "«điều kiện quy định tại Điều 15»: chưa ai duyệt cách đọc này; khoản 5 Điều 15 (giao Chính phủ quy định) không có norm trong `Law44` nên không bị ảnh hưởng") ]

/-- The Level 1 norms of Luật 44 placed at their units. -/
def placed : List DocNorm × List String := docNormsOf d1 Laws.Law44.norms
def dns : List DocNorm := placed.1

/-- Every norm of `Law44` is placed; none is dropped. -/
theorem all_placed : placed.2 = [] := by decide +kernel

theorem corpus_valid : validateCorpus corpus = [] := by decide +kernel

/-- Atom of the reading of mục III, Level 2 only (not in `Law44`): the part of khoản 1 Điều 16 that stays. -/
def tPart : AtomTable :=
  [ { name := "l2_dap_ung_quy_dinh_dieu_18"
    , source := "Điều 16 khoản 1 (phần còn lại khi bỏ cụm từ theo Nghị quyết 66.18 Phụ lục I.2 Mục 3 Tiểu mục 3.2 phần B mục III)"
    , domain := .bool } ]

/-- Reader index of a `Law44` reader, by name; the new atom's reader comes right after `Law44.rS`. -/
def readerOf (name : String) : Nat := Laws.Law44.rS.findIdx (·.1 == name)
def partReader : Nat := Laws.Law44.rS.length

/-- Mục III, read: the atom «đáp ứng khoản 4, khoản 5 Điều 15 và Điều 18» becomes «đáp ứng Điều 18». -/
def partReadings : List PartReading :=
  [ { target := ⟨d1, { article := 16, clause := some 1 }⟩, phrase := "Đáp ứng quy định tại khoản 4, khoản 5 Điều 15"
    , fills := [(readerOf "dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18", .sit partReader)] } ]

theorem reader_found : (readerOf "dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18", partReader) = (57, 85) := by
  decide +kernel

theorem parts_read : missingReadings corpus partReadings = [] := by decide +kernel

/-- The condition of norm `Điều 16:16.1` at a date, with the part suspension applied. -/
def cond161 (d : Date) : Option (Option Cond) :=
  (sliceAtP corpus partReadings d.key dns).map fun l => (l.find? (·.id == "Điều 16:16.1")).map (·.condition)

/-- Before and after D3: 16.1 forbids e-commerce sales unless khoản 4, khoản 5 Điều 15 **and** Điều 18 are met;
during D3 (first and last day): unless Điều 18 is met. The norm stays in force throughout. -/
theorem c161_over_time :
    (([⟨2026, 6, 30⟩, ⟨2026, 7, 1⟩, ⟨2027, 2, 28⟩, ⟨2027, 3, 1⟩] : List Date).map cond161) =
      [some (some (.and (.sit 56) (.not (.sit 57)))), some (some (.and (.sit 56) (.not (.sit 85)))),
       some (some (.and (.sit 56) (.not (.sit 85)))), some (some (.and (.sit 56) (.not (.sit 57))))] := by
  decide +kernel

/-- Ids of the norms of Luật 44 in force at a date. -/
def inForceIds (d : Date) : Option (List NormId) := (sliceAt corpus d.key dns).map (·.map (·.id))

private def hasC24 (d : Date) : Option Bool := (inForceIds d).map (·.contains "Điều 5:5.11.i")

/-- C24: the prohibition of Điều 5 khoản 11 branch (i) is in force the day before D3 takes effect… -/
theorem c24_before : hasC24 ⟨2026, 6, 30⟩ = some true := by decide +kernel
/-- … not in force on its first and on its last day … -/
theorem c24_first_day : hasC24 ⟨2026, 7, 1⟩ = some false := by decide +kernel
theorem c24_last_day : hasC24 ⟨2027, 2, 28⟩ = some false := by decide +kernel
/-- … and in force again the day after it expires. -/
theorem c24_after : hasC24 ⟨2027, 3, 1⟩ = some true := by decide +kernel

/-- Sunset diff (I2, at the level of norms in force): norms that come back into force when D3 expires. -/
def sunsetBack : Option (List NormId) := do
  let before ← inForceIds ⟨2027, 2, 28⟩
  let after ← inForceIds ⟨2027, 3, 1⟩
  pure (after.filter (fun n => !before.contains n))

theorem sunset_back :
    sunsetBack = some ["Điều 5:5.11.i", "Điều 15:15.1", "Điều 15:15.1.p", "Điều 15:15.2", "Điều 15:15.2.p",
      "Điều 15:15.3", "Điều 15:15.3.p", "Điều 15:15.4", "Điều 15:15.4.p"] := by decide +kernel

/-- The window of the thesis work: 2026-01-01 to 2028-01-01. -/
def window : Window := { start := ⟨2026, 1, 1⟩, stop := ⟨2028, 1, 1⟩ }

/-- Three segments matter in the window (the repeated keys come from the three relations). -/
theorem window_reps : window.reps corpus.breakpoints =
    [20260101, 20260701, 20270301, 20260701, 20270301, 20260701, 20270301, 20260701, 20270301] := by
  decide +kernel

/-- No unit has an unknown status on any day of the window (by L2-a: checked on the representatives only). -/
theorem slice_known_in_window {k : Nat} (h1 : window.start.key ≤ k) (h2 : k < window.stop.key) :
    (sliceAt corpus k dns).isSome = true :=
  checkWindow_sound (p := Option.isSome) (by decide +kernel) h1 h2

def report : List String :=
  [ "LEVEL 2 — BƯỚC S1 (lát cắt thời gian). ỨNG VIÊN: dữ liệu Level 2 chưa duyệt; chưa xử lý xung đột giữa văn bản."
  , s!"Cửa sổ: {window.start.key}–{window.stop.key} (nửa mở). Các mốc đại diện: {window.reps corpus.breakpoints}"
  , s!"Norm trở lại hiệu lực khi Nghị quyết 66.18 hết hạn (01/3/2027): {sunsetBack}"
  , "Không mã hóa:" ] ++ notEncoded.map (fun (a, b) => s!"  - {a}: {b}")

end LexProof.Level2.Alcohol
