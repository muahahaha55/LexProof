# ADR-0035: Định nghĩa Level 2 — nhất quán giữa các văn bản, theo thời gian

- **Status**: **Accepted** 2026-11-28 (người phụ trách dự án duyệt cùng ngày; soạn theo yêu cầu «xác định lại chính xác level tiếp theo»)
- **Ngày**: 2026-11-28
- **Liên quan**: [ADR-0032](0032-open-level-2.md) (mở Level 2), [ADR-0034](0034-repair-scope.md) (sửa (b), (c); chatbot sau Level 2),
  [corpus-level2.md](../corpus-level2.md) (kho D1–D8, quan hệ R1–R7), [research-plan.md](../research-plan.md) mục 8

## Bối cảnh

ADR-0032 mở Level 2 bằng một dòng («thứ bậc, sau thắng trước, ngày hiệu lực, dẫn chiếu chéo») nhưng chưa nói Level 2 hỏi câu gì,
trả lời bằng gì, và khi nào thì xong. Kho cụm rượu, bia (2026-11-28) cho thấy các quan hệ thật giữa văn bản (R1–R7) rộng hơn bốn chữ
đó: văn bản dưới điền tham số mở của văn bản trên, mở rộng danh mục, có điều khoản chuyển tiếp, và có văn bản cấp dưới tạm ngừng văn
bản cấp trên trong một khoảng thời gian (Nghị quyết 66.18/2026/NQ-CP với Luật 44). Chưa có định nghĩa thì không viết được ADR thiết
kế `Core`, và cũng không biết khi nào «Level 2 xong» (ADR-0034 lấy mốc đó để bàn chatbot).

## Quyết định

### 1. Câu hỏi của Level 2

> Cho một tập văn bản đã mã hóa, **tại một thời điểm**, với **một tình huống**: những norm nào đang có hiệu lực và áp dụng; nếu chúng
> cho modality xung khắc trên cùng hành vi thì quy tắc xử lý xung đột (thứ bậc, sau thắng trước, ưu tiên khai báo) có quyết được không,
> quyết theo hướng nào, và việc quyết đó có để lộ một khuyết tật giữa văn bản không?

Level 1 là trường hợp riêng: một văn bản, một thời điểm, không có quy tắc giữa văn bản.

### 2. Đầu vào (mọi mục là dữ liệu có nguồn, người duyệt; không suy ra bằng LLM)

| Đối tượng | Nội dung |
|---|---|
| Văn bản | mã, hình thức (luật, nghị quyết, nghị định…), cơ quan ban hành, **bậc hiệu lực**, ngày ban hành, khoảng hiệu lực `[từ, đến)` |
| Hiệu lực theo đơn vị | khi một văn bản khác sửa, bãi bỏ hay **tạm ngừng** một đơn vị (`ClauseRef`) trong một khoảng thời gian, khoảng hiệu lực của đơn vị đó khác khoảng của cả văn bản |
| Quan hệ giữa văn bản | `delegates` (đơn vị của văn bản trên giao một tập atom hoặc tham số cho văn bản dưới, ví dụ «Chính phủ quy định»), `details` (văn bản dưới nhận ủy quyền đó), `amends`, `repeals`, `suspends` (có khoảng thời gian), `cites` |
| Quy tắc xử lý xung đột | M1 bậc cao hơn thắng; M2 cùng cơ quan thì văn bản sau thắng; M3 ưu tiên trong một văn bản (Level 1, đã có); M4 **ưu tiên do văn bản tự khai báo** (ví dụ Điều 7 Nghị quyết 66.18). Mỗi quy tắc giữ ID điều khoản nguồn; M1, M2 lấy từ luật về ban hành văn bản quy phạm pháp luật hiện hành, số hiệu và điều phải tra trên nguồn chính thức trước khi mã hóa |
| Đồng nhất atom giữa văn bản | bảng ánh xạ: atom hay act của văn bản này là cùng một khái niệm với atom của văn bản kia. Đây là dữ liệu trung thực (G2), có người duyệt, không phải mặc định theo tên |

### 3. Tình huống và thời gian

Tình huống Level 2 là một cặp `(s, t)`: `s` là tình huống Level 1 trên bảng atom hợp nhất, `t` là thời điểm. Thời gian vẫn là miền
hữu hạn: các ngày mốc (đầu và cuối mọi khoảng hiệu lực trong kho) chia trục thời gian thành hữu hạn đoạn, và trong một đoạn tập norm
có hiệu lực không đổi. Điều khoản chuyển tiếp («đã được cấp phép **trước** ngày Nghị định này có hiệu lực») là atom gắn với một ngày
mốc. Việc «một đại diện cho mỗi đoạn là đủ» phải được **chứng minh**, không được giả định (mục 6).

### 4. Đầu ra: kết quả ba giá trị và các loại phát hiện

Vẫn ba giá trị: **phát hiện** / **nhất quán trên phần đã mã hóa, trong cửa sổ thời gian W** / **không biết**. Phát hiện Level 2 được
phân loại:

| Mã | Phát hiện | Ý nghĩa |
|---|---|---|
| X1 | Mâu thuẫn chưa giải quyết | hai norm có hiệu lực tại `(s, t)` xung khắc, không quy tắc nào xếp được thứ tự |
| X2 | Vi phạm thứ bậc | xung khắc được M1 quyết (văn bản trên thắng), nhưng chính việc văn bản dưới trái văn bản trên là một khuyết tật cần báo |
| X3 | Thay thế ngầm | xung khắc được M2 quyết (văn bản sau thắng) mà văn bản sau không nói rõ là sửa hay bãi bỏ; báo để người xem |
| X4 | Quy tắc xử lý xung đột bất đồng | M4 nói một hướng, M1 nói hướng kia (Nghị quyết 66.18 với Luật 44). Kết quả là **không biết**, kèm kết luận dưới từng cách đọc quy tắc |
| X5 | Dẫn chiếu, ủy quyền treo giữa văn bản | ủy quyền không có văn bản nhận tại `t`; dẫn chiếu tới đơn vị không tồn tại, đã bãi bỏ hay đang bị tạm ngừng |
| X6 | Vượt phạm vi ủy quyền | văn bản dưới quy định atom hay act không nằm trong tập được giao |
| X7 | Định nghĩa lệch | cùng một thuật ngữ được hai văn bản định nghĩa khác nhau trên phần đã mã hóa |

Báo riêng, mức ưu tiên thấp hơn, không gộp vào kết luận nhất quán (giống FR14 ở Level 1): **chế tài lệch** (hành vi bị cấm mà không
có chế tài, hoặc bị phạt mà không bị cấm), **khoảng trống thời gian** (một đoạn thời gian mà hành vi đã mã hóa không có quy định).

Kết quả Level 1 của từng văn bản giữ nguyên và in riêng. Phát hiện Level 2 không bao giờ sửa kết luận Level 1.

### 5. Ngoài phạm vi Level 2

- Quyết định một văn bản có hợp pháp hay không. Công cụ báo X2, X4, X6 kèm căn cứ hai bên; **không** tuyên văn bản nào vô hiệu.
- Thông tư, văn bản của địa phương, án lệ, Hiến pháp: để sau, chỉ thêm bằng một ADR.
- Dự thảo. Văn bản hợp nhất (VBHN) chỉ dùng để đối chiếu, không phải nguồn norm.
- Khái niệm mở (vẫn là tham số), và mọi quyết định về cách đọc (vẫn do người).

### 6. Bảo đảm cần có trước khi kết quả Level 2 là kết luận

Trước khi có đủ ba định lý dưới đây, mọi kết quả Level 2 chỉ là **ứng viên**, báo riêng (CLAUDE.md, ADR-0032):

- **L2-a (thời gian):** với cửa sổ W, kiểm một đại diện cho mỗi đoạn giữa các ngày mốc tương đương với kiểm mọi `t` trong W.
- **L2-b (chiếu):** phép chiếu và tìm kiếm của Level 1 vẫn đúng khi norm mang văn bản và khoảng hiệu lực.
- **L2-c (xử lý xung đột):** phân loại X1–X4 mà công cụ báo trùng với định nghĩa ngữ nghĩa của nó; với X4, kết luận dưới từng cách
  đọc quy tắc là định lý riêng.

Không `sorry`, không thêm axiom, như mọi phần khác.

### 7. Khi nào «Level 2 xong»

Level 2 xong (mốc ADR-0034 dùng để bàn chatbot) khi đủ cả năm điều:

1. ADR thiết kế `Core` cho Level 2 được chấp nhận, mã viết xong, L2-a, L2-b, L2-c được kernel chứng minh, `#audit_axioms` qua.
2. Ít nhất D1 (Luật 44) và D2 (Nghị định 24/2020) mã hóa với siêu dữ liệu đã duyệt; D3 (Nghị quyết 66.18) mã hóa ít nhất ba đơn vị
   tạm ngừng.
3. Mỗi loại quan hệ R1–R4 có ít nhất một ca đã duyệt chạy qua; R5–R7 có ít nhất ứng viên.
4. Có bộ ca Level 2 với nhãn độc lập của người gán nhãn (như FR12).
5. `analyzeReport` in phát hiện Level 2 tách khỏi Level 1, kèm trạng thái duyệt và cửa sổ thời gian.

## Hệ quả

- Sửa phần Scope trong `CLAUDE.md` cho trỏ tới ADR này.
- ADR thiết kế `Core` (văn bản, bậc, khoảng hiệu lực, quan hệ, quy tắc xử lý xung đột, bảng đồng nhất atom, ngày mốc) viết tiếp theo,
  dựa trên mục 2–4; chưa viết mã trước đó.
- Thêm đơn vị nhỏ hơn khoản vào `ClauseRef` (lỗi khóa trùng của bộ ca `Law44`) trở nên cần hơn: `suspends` và `amends` tác động tới
  từng đơn vị.
- Việc tra luật về ban hành văn bản quy phạm pháp luật hiện hành (cho M1, M2) đi vào kho như một văn bản D0.
- Yêu cầu Level 2 là FR16 trong `requirements.md` (thêm 2026-11-28, khi ADR này được chấp nhận).
