# eval/law44-cases — bộ ca cho `Law44` (FR12), BẢN NHÁP

Bộ tình huống để đo bản mã hóa `LexProof/Laws/Law44.lean` với nhãn **độc lập** của người gán nhãn
(`docs/review/huong-dan-gan-nhan.md`, nhiệm vụ 1). Nhãn người gán là đáp án chuẩn; nhãn AI trong tệp này chỉ là một baseline.

| Tệp | Việc |
|---|---|
| `model.py` | đọc bảng atom, act, norm, `notEncoded` từ `Law44.lean`; giá trị mặc định của atom và câu «giả định chung» in trên phiếu (hai thứ phải khớp nhau) |
| `cases_draft.py` | các ca: tình huống bằng lời, câu hỏi, atom tình huống nêu, nhãn AI, khóa phạm vi |
| `build.py record` | ghi sha256 của `cases_draft.py` vào `RECORD.md` **trước** khi chạy với mã hóa |
| `build.py run` | kiểm ca, sinh `Run.lean`, chạy `lake env lean --run`, sinh khóa và hai phiếu mù |
| `Run.lean`, `run_output.txt` | sinh ra; tệp nháp, không thuộc thư viện |

Đầu ra: `docs/review/law44-cases-key.md` (khóa, **không** gửi người gán nhãn), `docs/review/phieu-tinh-huong-A1.md`,
`-A2.md` (phiếu mù, thứ tự xáo riêng, mã trung tính Q01–Q70 chung cho hai phiếu để đối chiếu bất đồng).

## Quy tắc

- Mọi atom mà tình huống không nêu lấy giá trị mặc định, và mặc định phải khớp câu «giả định chung» in đầu phiếu. Atom
  không có giá trị bình thường rõ ràng có mặc định `None`: ca phải nêu, nếu không thì runner báo `underspecified`.
- Phiếu không được chứa số điều, khoản, điểm, tên atom, mã ca nội bộ hay nhãn nào: `build.py` kiểm và dừng nếu lọt.
- Khóa phạm vi là điều khoản của một norm, một mục `notEncoded`, hoặc một điều ngoài module; phạm vi do `runCaseScoped`
  quyết, không có bảng ngoại lệ. `noNormApplies` luôn đi kèm trạng thái phạm vi.
- Sửa `cases_draft.py` sau lần chạy đầu thì phải `record` lại kèm lý do; lịch sử nằm trong `RECORD.md`.

## Giới hạn đã biết (đợt 1, 2026-11-28)

- **Người soạn đợt 1 là AI và đã đọc module trước khi soạn ca.** Kết quả 63/63 ca trong phạm vi trùng nhãn AI vì vậy
  gần như không có giá trị bằng chứng.
- **Khóa trùng giữa phần mã hóa và phần không mã hóa.** `Điều 14`, `Điều 18` và `Điều 17 khoản 1` vừa là điều khoản
  của một norm vừa là một mục `notEncoded` (một câu khác của cùng đơn vị). Điều 14 và 18 không có khoản, nên `ClauseRef`
  không có đơn vị nhỏ hơn để tách. Hệ quả: 4 ca (L25, L43, L50, L51) ra `outOfScope` dù phần chúng kiểm đã được mã hóa.
  Đây là fail closed, không phải kết quả sai, nhưng làm mất ca. Sửa cần thêm đơn vị «câu» hoặc tương đương vào
  `ClauseRef`, tức đổi `Core`: phải có ADR trước.
- Bộ ca chỉ có 70 ca; người gán nhãn tự viết thêm 15 ca mỗi người (nhiệm vụ 1b).
