# ADR-0038: Thiết kế sửa bản mã hóa (b) và đề xuất sửa văn bản (c), Level 1

- **Status**: **Proposed** 2026-12-09
- **Ngày**: 2026-12-09
- **Liên quan**: [ADR-0034](0034-repair-scope.md) (phạm vi: làm (b), (c); điều kiện S1–S4; viết ADR thiết kế trước khi viết mã),
  [ADR-0030](0030-drafting-defects.md) (lỗi soạn thảo), [ADR-0011](0011-trust-boundary-human-approval.md) (cổng người duyệt),
  [ADR-0033](0033-api-batch-translation.md) (dịch qua API, đang hoãn), FR4, FR15, RQ5, RQ6. Khảo sát tài liệu: `related-work.md` mục I.

## Bối cảnh

ADR-0034 chọn hai việc sửa. (b): khi bản mã hóa sai, một bản sửa chỉ tới người duyệt khi kernel đã chứng minh S1 hợp lệ, S2 đúng ca
kích hoạt, S3 cục bộ, S4 không lùi. (c): với một xung đột hay lỗi soạn thảo có chứng minh, công cụ sinh nhiều phương án sửa văn bản từ
một tập toán tử đóng; mỗi phương án có chứng minh hết xung đột, không sinh xung đột mới, và danh sách chính xác tình huống đổi kết quả.

Ba điều đã có trong repo làm nền:

1. **So sánh hai danh sách norm** (`Verify/Sunset.lean`, việc A9): `sunsetDiff` liệt kê id có norm khác nhau; `sunset_frame` chứng minh,
   với **mọi** bảng atom và mọi tình huống, id không được liệt kê thì kết quả không đổi; `change_iff_*` cho tập tình huống đổi chính
   xác. Định lý này không phụ thuộc thời gian: nó so **bất kỳ** hai phiên bản, nên dùng lại được cho S3 và cho «danh sách đổi» của (c).
2. **Kiểm theo cặp có chiếu** (`Verify/AnalyzeProjected.lean`): xung đột được kiểm trên từng cặp cùng act, chỉ trên các atom cặp đó dùng.
   Một bản sửa chỉ đổi vài norm thì chỉ các cặp chứa norm đổi cần kiểm lại.
3. **Bộ chạy ca** (`Verify/Cases.lean`, `CasesScoped.lean`): kết quả của mỗi ca là một định lý.

`Law44` hiện nhất quán, nên (c) chưa có xung đột thật để sửa trên văn bản này; đánh giá trước trên xung đột gieo (`eval/mutation/`).

## Khảo sát (tóm tắt mục I của `related-work.md`)

- Thay đổi chuẩn tắc theo kiểu AGM (Alchourrón, Gärdenfors, Makinson 1985; Boella, Pigozzi, van der Torre 2009, 2016): tìm **một** hệ sau
  sửa thỏa các tiên đề «thay đổi ít nhất». Ở đây công cụ **không chọn**: nó liệt kê phương án và đo chính xác phần đổi. Ta không khẳng
  định các tiên đề AGM; chỉ chứng minh «thành công» (xung đột hết) và «không đổi ngoài vùng khai báo».
- Thứ bậc trong bộ quy phạm (Alchourrón, Makinson 1981): đặt thứ tự ưu tiên giữa các norm để gỡ mâu thuẫn ⇒ toán tử C1, C2.
- Tinh chỉnh bằng ngoại lệ (Maranhão) và «thu hẹp» norm trên vùng xung đột (Vasconcelos, Kollingbaum, Norman 2009) ⇒ toán tử C3, C4.
- Bãi bỏ, hủy bỏ, rút gọn theo thời gian (Governatori, Rotolo 2008–2010; Governatori và cs. 2013): thuộc Level 2, để ADR sau (I6).
- Vòng mã hóa – dịch ngược – sửa có phạm vi (Amrollahi và cs. 2026): gần (b); họ kiểm tương đương bằng solver, ta bằng kernel.

## Các phương án đã xét

1. **Kiểm cả module sau sửa từ đầu** (`analyzeP` trên toàn bộ). Đơn giản nhưng `Law44` build khoảng 330 giây mỗi bản sửa; mỗi vòng (b)
   và mỗi phương án (c) phải chờ như vậy. Giữ làm **kiểm cuối** cho bản người duyệt chấp nhận, không làm vòng lặp chính.
2. **Kiểm tăng dần** (chọn): chứng minh một lần rằng cặp không chứa norm đổi thì kết quả không đổi; mỗi bản sửa chỉ kiểm cặp chứa norm
   đổi, ca, và vùng đổi.
3. **Để LLM tự kiểm** (hỏi lại LLM bản sửa có đúng không). Không phải chứng minh; bác.

## Quyết định

### 1. Phần chung: `Verify/Patch.lean`

- `Patch` = danh sách norm thay thế, norm thêm, id bỏ (dữ liệu, in được, so được bằng `DecidableEq`). `Patch.apply ns`.
- `normDiff` = `sunsetDiff` đổi tên cho đúng nghĩa chung (giữ tên cũ làm bí danh). Định lý dùng lại: `frame`, `complete`, `change_iff_*`.
- **Vùng đổi của một id**: điều kiện `changeCond o n` = «`o` áp dụng khác `n` áp dụng», dựng thành `Cond` (thêm/bỏ: chính điều kiện áp
  dụng của norm). Định lý: tại mọi điểm, `changeCond` đúng ⇔ kết quả của id đó đổi. In bằng lời như phản ví dụ (FR9), và **đếm** số
  điểm trên phép chiếu xuống các atom của hai norm (kích thước vùng đổi, độ đo của RQ5, RQ6).
- **Kiểm xung đột tăng dần**: định lý `projHits_patch`: tập cặp xung đột của module sau sửa = cặp xung đột cũ không chứa id đổi ∪ cặp
  xung đột mới có chứa id đổi. Nên «không xung đột mới» chỉ cần kiểm cặp chứa id đổi.

### 2. (b) Sửa bản mã hóa: `Verify/RepairB.lean`

Đầu vào: module nháp (bảng atom, bộ đọc, norm), tín hiệu kích hoạt (một trong: `check` bác, `pfindings` khác rỗng, người duyệt bác có lý
do, một ca cho kết quả khác nhãn chuyên gia), bản sửa (`Patch`, có thể kèm atom mới), và **tập id được phép đổi** `D` (khai báo trước
khi xem bản sửa: các norm của khoản bị bác, hoặc norm trong kết quả của ca kích hoạt).

Một hàm `repairCheck : Bool`, tính bằng `decide +kernel`, và định lý `repairCheck_sound` cho bốn mệnh đề:

- **S1 hợp lệ**: `pfindings` của module sau sửa rỗng (bảng, bộ đọc, tham chiếu, chu trình ưu tiên).
- **S2 đúng ca**: ca kích hoạt cho đúng nhãn đã ghi. Nhãn là của người (chuyên gia hay người duyệt), không bao giờ của LLM.
- **S3 cục bộ**: `normDiff` cũ và mới ⊆ `D`; theo `frame`, mọi id ngoài `D` giữ nguyên kết quả **tại mọi tình huống**. In vùng đổi và
  kích thước của từng id trong `D`.
- **S4 không lùi**: mọi ca đạt trước khi sửa vẫn đạt; ca ngoài phạm vi vẫn được báo là ngoài phạm vi, không tính là đạt.

Vòng lặp nằm ngoài Lean (`pipeline/repair.py`, không tin cậy): sinh bản sửa (LLM hoặc người) → ghi tệp Lean kiểm → `lake env lean` →
nếu `repairCheck` sai, gửi lại lý do (mệnh đề nào sai, ca nào) → tối đa **N = 3** vòng; hết vòng thì khoản vào `notEncoded` với lý do
(FR4). Bản qua cả bốn vẫn chỉ là **đề xuất**: phải qua `translate.py check` và phiếu người duyệt như bản dịch đầu (ADR-0011).

### 3. (c) Đề xuất sửa văn bản: `Verify/RepairC.lean`

Đầu vào: một cặp xung đột có chứng minh `(n₁, n₂)` (`pairHit`), hoặc một chứng nhân lỗi soạn thảo (ADR-0030). Tập toán tử **đóng**,
mỗi toán tử sinh tối đa một phương án, theo thứ tự cố định (không xếp hạng):

| Mã | Toán tử | Áp cho |
|---|---|---|
| C1 | `n₁` ưu tiên hơn `n₂` (thêm vào `priority`) | xung đột |
| C2 | `n₂` ưu tiên hơn `n₁` | xung đột |
| C3 | thêm ngoại lệ cho `n₁` đúng trên vùng xung đột (điều kiện áp dụng của `n₂`) | xung đột |
| C4 | thêm ngoại lệ cho `n₂` trên vùng xung đột | xung đột |
| C5 | thu hẹp điều kiện của một norm bằng một điều kiện **do người đưa** (công cụ chỉ kiểm, không sinh) | xung đột |
| C6 | bỏ norm chết (không bao giờ áp dụng) | lỗi soạn thảo |
| C7 | bỏ ngoại lệ không bao giờ kích hoạt | lỗi soạn thảo |
| C8 | sửa đích dẫn chiếu treo sang một đơn vị **do người đưa**, có trong danh mục | dẫn chiếu treo |

Mỗi phương án kèm ba định lý (tính bằng `decide +kernel` trên module nhỏ hoặc theo cặp):

- **thành công**: cặp `(n₁, n₂)` sau sửa không còn xung đột (hoặc chứng nhân lỗi soạn thảo không còn);
- **không xung đột mới** trên phần đã mã hóa (`projHits_patch`, chỉ cặp chứa id đổi);
- **danh sách đổi**: `normDiff` và vùng đổi của từng id, in bằng lời. C6, C7 phải có vùng đổi **rỗng** (bỏ thứ không bao giờ có tác
  dụng thì không tình huống nào đổi); nếu khác rỗng thì phương án bị loại.

Kết luận duy nhất được in: «phương án này hết xung đột đó trên phần đã mã hóa, và chỉ đổi kết quả ở các tình huống sau». Công cụ không
chọn, không xếp hạng theo giá trị pháp lý, không viết câu chữ sửa luật; nếu LLM viết câu chữ tiếng Việt thì ghi «chưa kiểm». Phương án
không bao giờ vào `Laws` (chỉ ở `eval/` hoặc `reports/`).

### 4. Đánh giá (RQ5, RQ6), ghi trước khi chạy

- (b): dùng lại đột biến Level 1 (`eval/mutation/`): các mutant «vô hình» làm ít nhất một ca đổi (77 mutant, `docs/mutation-posthoc-cases.md`)
  là lỗi dịch gieo có ca kích hoạt sẵn. Đo: số sửa được trong N vòng, số vòng, bản sửa trùng bản gốc hay chỉ cùng kết quả trên ca, kích
  thước vùng đổi. Người duyệt chấm một mẫu bản sửa.
- (c): xung đột gieo bằng M1, M2 đã bị phát hiện trong `eval/mutation/`. Đo: số phương án có đủ ba định lý, kích thước vùng đổi; về sau
  người học luật đánh giá phương án chấp nhận được (RQ6).

## Hệ quả

- Thứ tự làm: `Verify/Patch.lean` (phần chung, có định lý) → (c) trên xung đột gieo → (b) với bản sửa do người viết → (b) với LLM khi có
  quyết định về API (P5). Mỗi bước có `lake build` xanh và ca thử.
- Không đổi `Core`. Không đổi các module `Laws` đã duyệt.
- Trust base thêm: nhãn của ca kích hoạt (S2) và tập `D` (S3) do người khai báo; điều kiện do người đưa ở C5, C8.
- Không có: sửa ở Level 2 (bãi bỏ rõ ràng, điều khoản chuyển tiếp, thu hẹp ủy quyền: ý tưởng I6), để ADR sau khi Level 2 xong.
- Chưa giải quyết: «thay đổi ít nhất» theo nghĩa AGM; ta chỉ đo và in phần đổi, không tối ưu nó.
