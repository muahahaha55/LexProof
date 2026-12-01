# eval/nq66 — thu thập và trích hàng loạt cho loạt nghị quyết 66.x (công cụ không tin cậy)

- `list509.py`: đọc hết danh sách «Nghị quyết của Chính phủ» trên vanban.chinhphu.vn (phân trang ASP.NET).
- `dlcb.py`: tải mọi tệp đính kèm từ các trang Công báo đã lưu, có thử lại.
- `extract.py`: trích heuristic (nghị quyết, động từ, luật, đơn vị) kèm câu gốc; độ phủ thấp, chưa đo.
- `rows.json`: kết quả trích lần chạy 2026-12-01 (188 dòng).

Kết quả và giới hạn: `data/level2/nq66-ung-vien.md`. Chạy với `python -I`, tệp tải về để trong một thư mục trống riêng.
