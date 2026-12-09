# ADR-0039: Hệ thống web chạy trên máy: tải văn bản lên, tách, dịch, kiểm, duyệt, báo cáo (Level 1)

- **Status**: **Accepted** 2026-12-09 (người phụ trách dự án đồng ý trong phiên làm việc: hệ thống trên localhost; duyệt ngay trên
  trang web; dịch bằng dán tay trước, thử model mở chạy trên máy; fine-tune để sau khi có dữ liệu duyệt)
- **Ngày**: 2026-12-09
- **Liên quan**: [ADR-0011](0011-trust-boundary-human-approval.md) (cổng người duyệt), [ADR-0033](0033-api-batch-translation.md)
  (dịch qua API, vẫn hoãn), [ADR-0034](0034-repair-scope.md) (chatbot để sau; đây **không** phải chatbot), FR3, FR5, FR9, N7.

## Bối cảnh

Repo chỉ có lõi Lean và các lệnh dòng lệnh. Không ai ngoài người viết repo thử được công cụ. Đường đi đã có đủ mảnh nhưng gắn cứng vào
Luật 44: bộ tách (`segment.py`) ghim sha256 và dòng đầu trang Công báo của một tệp; câu lệnh dịch (`translate.py`) ghi cứng tên văn bản;
`run.py`, `report.py`, `promote.py` có bảng văn bản cố định.

Máy hiện có: RTX 4050 Laptop 6 GB, RAM 16 GB. Đủ **chạy** model mở 7–8B nén 4-bit; không đủ **train** model như vậy. Dữ liệu đã duyệt:
15 điều, 77 norm, một văn bản: quá ít để fine-tune.

## Quyết định

1. **Một máy chủ web bằng thư viện chuẩn Python** (`pipeline/web.py`, `http.server`), chỉ nghe `127.0.0.1`. Không thêm gói. Trang
   HTML do máy chủ dựng, không framework. Dữ liệu làm việc ở `eval/web/<mã>/` (git bỏ qua), không ghi vào `data/raw` hay `reports/`.
2. **Các bước**, mỗi bước dùng lại công cụ đã có, không viết lại logic:
   - tải lên PDF có lớp chữ (`pdftotext -layout`), `.docx` (đọc XML trong tệp nén), hoặc `.txt`; PDF ảnh quét bị **từ chối** kèm lý do
     (không OCR);
   - tách bằng `segment.segment` với mẫu dòng đầu trang và dòng kết thúc **chung**, cho phép văn bản không có chương; hiện các kiểm S1–S5;
     hành vi cũ cho Luật 44 không đổi;
   - dịch từng điều qua một **ô cắm**: (a) dán tay: trang hiện câu lệnh, người dán câu trả lời; (b) model mở chạy trên máy qua Ollama
     (`http://127.0.0.1:11434`, gọi bằng `urllib`); (c) API: để sau (ADR-0033);
   - `translate.check` từng bản dịch; bản có phát hiện bị từ chối, nêu lý do;
   - Lean chạy trên bản nháp (`run.py`): kết quả **Evaluated**, nhãn «BẢN NHÁP, CHƯA DUYỆT», ba giá trị, cờ rỗng;
   - duyệt trên web: mỗi norm cạnh chữ luật, chấp nhận hoặc bác kèm lý do, tên người duyệt; trang ghi phiếu đúng định dạng
     `promote.py sheet`; chỉ `promote.py` (đã có kiểm sha256) đưa vào `LexProof/Laws/` và build.
3. **Ranh giới tin cậy không đổi.** Máy chủ, bộ tách, model đều không tin cậy. Không gì vào `Laws` nếu chưa qua phiếu duyệt hoàn chỉnh.
   Mọi kết quả trước khi duyệt mang nhãn bản nháp. Model mở hay dán tay đều cho cùng định dạng JSON, cùng bị `check` và người duyệt.
4. **Mỗi lần duyệt được lưu** (bản dịch, sha256, chấp nhận/bác, lý do, nguồn dịch: dán tay hay model nào). Đây là dữ liệu cho việc
   fine-tune sau này và cho phép đo «tỉ lệ norm được chấp nhận theo nguồn dịch».
5. **Fine-tune để sau**: khi có vài trăm norm đã duyệt từ ít nhất 2–3 văn bản. Lúc đó viết ADR riêng (dữ liệu, cách chia tập, thước đo).

## Hệ quả

- Làm theo từng phần, mỗi phần có test: (i) tải lên, tách, dịch dán tay, kiểm, chạy Lean; (ii) model mở; (iii) duyệt và `promote`.
- Bộ tách, câu lệnh dịch, `run.py` nhận văn bản đăng ký lúc chạy, không chỉ Luật 44.
- Giới hạn: PDF quét không dùng được; bộ tách dựa vào cách trình bày «Chương / Điều / khoản / điểm» chuẩn, văn bản lạ có thể tách
  sai (S1–S5 báo, người xem); thời gian Lean tăng theo số norm (Luật 44 gộp: khoảng 330 giây).
- Cài Ollama và tải model mở là thay đổi trên máy (người phụ trách dự án đã đồng ý 2026-12-09); không phải phụ thuộc của repo.
