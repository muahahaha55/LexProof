# Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15: bản dịch nháp (bắt đầu 2026-12-16)

**Bản nháp, chưa ai duyệt, không đi vào `Laws`.** Khác `eval/laws10/` ở chỗ bảng thuật ngữ (79 mục) và quan hệ giữa các hành vi
(17 nhận, 1 bác) đã được Vũ Đức Phong duyệt. Bản dịch do Qwen3.5-9B làm trên máy, theo công thức của `eval/laws10/README.md`.

- Dịch 24 điều: mọi điều được một act của bảng thuật ngữ dẫn làm nguồn, trừ Điều 2 (giải thích từ ngữ). 15 điều còn lại
  (1, 2, 3, 5, 6, 8, 9, 12, 18, 24, 30, 34, 35, 36, 39) **chưa mã hóa**, kết quả không nói gì về chúng.
- Chạy: `python eval/laws10/run.py --laws eval/law91/laws.json`.

## Dự đoán, ghi trước khi chạy

1. Ít nhất 22/24 điều qua `translate.check`.
2. Tổng số norm từ 110 đến 200.
3. Có xung đột, và ít nhất 80% số cặp là lỗi bản dịch khi đối chiếu với văn bản.
4. Lỗi nhiều nhất vẫn là điều kiện sai hoặc bị bỏ.

## Trạng thái: dừng giữa chừng (2026-12-16)

Dừng theo quyết định của chủ dự án, vì máy quá chậm (khoảng 1,9 token/giây, GPU bị giới hạn 10 W). **Chưa chạy Lean, chưa so được với dự đoán.**
Đã thử 4/24 điều: Điều 11 (3 norm) và Điều 14 (13 norm) qua `check`; Điều 7 và Điều 19 bị ngắt ở giới hạn 1 giờ, không có kết quả.
Đọc lại Điều 11 với văn bản: cả 3 norm sai điều kiện. Điều 14 chưa đối chiếu. Điều 16 mới có nhãn bước 1.
