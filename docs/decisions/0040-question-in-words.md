# ADR-0040: Hỏi bằng lời qua model chạy trên máy (Qwen3.5-9B), câu trả lời do kernel tính

- **Status**: **Accepted** 2026-12-10 (người phụ trách dự án chọn «cả hai»: trang đọc kết quả, và hỏi bằng lời thường qua
  Qwen3.5-9B). Thay một phần [ADR-0034](0034-repair-scope.md): phần «chatbot để sau Level 2».
- **Liên quan**: [ADR-0039](0039-local-web-system.md) (web trên máy), [ADR-0011](0011-trust-boundary-human-approval.md) (biên tin
  cậy), [ADR-0019](0019-back-translation-renderer.md) (câu tất định), B1 (`pipeline/ask.py`).

## Bối cảnh

ADR-0034 hoãn mọi giao diện hỏi đáp tới khi Level 2 xong. Ngày 2026-12-10 người phụ trách dự án muốn người dùng **đọc** được
các kết quả đã kiểm bằng Lean kernel và **hỏi** bằng tiếng Việt thường qua web, dùng model mở Qwen3.5-9B chạy trên máy. Đã có:
`ask.py` (chọn sự kiện từ bảng atom → bộ chạy ca có định lý → câu trả lời tất định, xuất chứng minh kernel).

Rủi ro chính: model 9B đọc sai câu hỏi (lần đo W2: dịch sai nghĩa Điều 16 cả 5 lần) hoặc nói một câu trả lời trái với điều
kernel đã tính.

## Quyết định

1. **Model chỉ đổi câu hỏi thành sự kiện, không bao giờ trả lời.** Đầu ra của model bị ràng buộc bằng lược đồ JSON: hành vi là
   một id trong danh sách act của module; mỗi sự kiện là một nhãn trong miền của atom hoặc «không rõ». Không có id hay nhãn
   nào ngoài bảng đã duyệt.
2. **Người dùng xác nhận.** Sự kiện model rút ra được điền sẵn vào biểu mẫu của trang hỏi, kèm câu trích từ câu hỏi làm căn cứ
   cho từng sự kiện; người dùng sửa hoặc giữ rồi mới bấm hỏi. Sự kiện «không rõ» để trống, nên kết quả có thể là «không biết»
   (fail closed); model không được điền mặc định.
3. **Câu trả lời luôn là câu tất định** của `ask.render`, tính bằng `runCase` và có thể xuất chứng minh kernel. Không có lời diễn
   giải tự do của model trong bản này; nếu sau này thêm, nó phải hiện bên dưới câu tất định, ghi «không kiểm chứng», và không
   được thay nó.
4. **Trang đọc kết quả** (`pipeline/readout.py`, `/read`) không dùng model: chỉ gom trạng thái duyệt, báo cáo `analyzeReport`,
   các định lý của module cùng tiên đề Lean báo, câu đọc lại của từng norm và các khoản không mã hóa.
5. Đây là giao diện, **không phải đóng góp nghiên cứu** (giữ tinh thần ADR-0034): không đưa vào claim của bài báo ngoài việc mô
   tả hệ thống. Đối tượng đầu tiên vẫn là người làm luật.

## Hệ quả

- Lỗi đọc câu hỏi của model chỉ làm sai **câu hỏi** (người dùng thấy và sửa được), không làm sai **câu trả lời** cho câu hỏi đã
  xác nhận. Không có gì của model vào `Laws`.
- Chất lượng rút sự kiện chưa được đo; trước khi giới thiệu cho người ngoài cần một bộ câu hỏi có đáp án sự kiện (việc sau).
- Chậm: mỗi câu hỏi một lần gọi model (vài chục giây trên GPU 6 GB) cộng một lần chạy Lean.
