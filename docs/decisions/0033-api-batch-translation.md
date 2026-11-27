# ADR-0033: Dịch theo lô qua API

- **Status**: **Accepted** 2026-11-27 (người phụ trách dự án xác nhận có kinh phí API; trả lời Q3 trong `roadmap.md`)
- **Ngày**: 2026-11-27
- **Liên quan**: [ADR-0024](0024-translation-manual-paste.md) (dán tay), [ADR-0031](0031-scope-down-for-thesis.md), [ADR-0032](0032-open-level-2.md)

## Bối cảnh

Dán tay (ADR-0024) chạy được cho Luật 44 nhưng không đạt quy mô của đầu mục 4 (≥ 3 văn bản, ≥ 300 khoản) và khó tái lập cho bài
báo. Nay có kinh phí gọi API.

## Quyết định

1. Thêm đường dịch theo lô trong `pipeline/` gọi API LLM. Đường dán tay giữ nguyên.
2. **Ranh giới tin cậy không đổi**: đầu ra API đi qua đúng `check` của ADR-0024 và đúng quy trình người duyệt trước khi vào `Laws`.
   API không làm thay bước duyệt nào.
3. Tái lập: mỗi lần chạy ghi model ID chính xác, sha256 của prompt, tham số sinh, thời điểm, và lưu đầu ra thô.
4. Khóa API đọc từ biến môi trường, không ghi vào repo.
5. Chạy thử trên khoảng 30 khoản trước để đo chi phí và tỉ lệ bị `check` bác, rồi mới chạy cả văn bản.
6. Nếu kết quả dùng cho bài ICAIL 2027: điều lệ ICAIL đòi so với ít nhất một mô hình open-weights cùng điều kiện. Đường dịch
   phải cho phép đổi nhà cung cấp mô hình mà không đổi `check`.

## Chưa quyết

- Thư viện client (thêm dependency): hỏi trước khi thêm, theo quy tắc trong `CLAUDE.md`.
- FR4 (sửa lỗi có giới hạn) vẫn Won't cho bản đồ án; có thể mở lại cho bài báo khi đường API chạy ổn.
