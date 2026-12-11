# Đo việc đọc câu hỏi bằng lời (ADR-0040)

Ghi **trước khi chạy** (2026-12-11).

**Đo gì.** Với mỗi câu hỏi của `questions.json` (20 câu về Luật 44), `askwords.extract` (model đọc câu hỏi thành hành vi và sự
kiện) được so với đáp án: hành vi đúng không; trong các sự kiện câu hỏi **nói rõ**, bao nhiêu đúng, sai giá trị, hay bị bỏ
trống; bao nhiêu sự kiện model điền thêm mà câu hỏi không nói rõ («thêm»; có thể là suy luận hợp lý, có thể là đoán); bao nhiêu
bị bộ lọc căn cứ bỏ. Không đo câu trả lời cuối: câu trả lời luôn do Lean tính trên các sự kiện người dùng xác nhận.

**Giới hạn phải nói trước.** Câu hỏi và đáp án do AI viết repo soạn, cùng người đã viết câu lệnh cho model: đây là phép đo hồi quy,
không phải phép đo độc lập. Một bộ câu hỏi do người dùng thật viết là việc sau. Câu hỏi chỉ về Luật 44 (đã duyệt).

**Dự đoán (Qwen3.5-9B trên máy):** hành vi đúng ≥ 16/20 (lỗi dễ gặp: chọn `ban_ruou_bia` thay cho hành vi hẹp hơn như máy bán
tự động, tài trợ); sự kiện nói rõ đúng ≥ 75%, sai ≤ 2; «thêm» khoảng 1 mỗi câu (kiểu suy «tối thứ Bảy» thành ngoài giờ làm việc);
khoảng 30 phút.

Chạy: `python eval/askwords/run.py`
