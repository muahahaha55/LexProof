# Bộ «mâu thuẫn đã biết»: kiểm LexProof bằng lỗi người khác đã chỉ ra

Lập 2026-12-11 (AI soạn, **chưa ai kiểm**). Mục đích: đo khả năng tìm lỗi của LexProof bằng một đáp án **độc lập** với người làm
repo: các chỗ mâu thuẫn trong **một** văn bản đã được công bố (bài tạp chí luật, báo cáo rà soát của cơ quan nhà nước, văn bản
sửa đổi nêu lý do). Kết quả trên Luật 44 hiện chỉ cho thấy «không có mâu thuẫn» trên phần gần như rỗng; mâu thuẫn tìm được
đến giờ đều là mâu thuẫn tự gieo (`eval/mutation/`, `eval/entailment/`).

## Cách làm

1. Thu thập ứng viên, mỗi ứng viên có: văn bản, các điều khoản bị nói là mâu thuẫn, câu trích của nguồn, đường dẫn, ngày.
2. Một người học luật kiểm từng ứng viên (nguồn có thật, đúng văn bản đang có hiệu lực khi nguồn viết, đúng điều khoản).
3. Phân loại theo mô hình của LexProof:
   - **D (deontic, Level 1):** hai quy định cấm / bắt buộc / cho phép cùng một việc trong cùng tình huống, không có ưu tiên.
     LexProof phải tìm ra: đây là phép đo chính (tỉ lệ tìm lại).
   - **R (dẫn chiếu, Level 1):** dẫn chiếu tới điều khoản không có hay sai. LexProof có kiểm dẫn chiếu treo.
   - **S (lỗi soạn thảo, FR14):** quy định không bao giờ áp dụng, quy định bị quy định khác che hết, ngoại lệ không bao giờ xảy ra.
   - **X (Level 2):** mâu thuẫn giữa hai văn bản. Để dành cho Level 2.
   - **N (ngoài mô hình):** định nghĩa không khớp, thang chế tài không hợp lý, chính sách. LexProof không nhằm tìm loại này;
     đếm để báo cáo tỉ lệ loại lỗi nằm ngoài mô hình (một kết quả trung thực, không phải thất bại).
4. Với mỗi ứng viên loại D, R, S: mã hóa đúng các điều khoản liên quan (qua quy trình thường: bảng thuật ngữ, dịch, duyệt), chạy
   LexProof, ghi «tìm thấy / không tìm thấy / không mã hóa được (lý do)». Không sửa mã hóa sau khi biết kết quả.

## Ứng viên đã thu (lượt tìm đầu, 2026-12-11)

| # | Văn bản | Điều khoản | Nguồn nói gì | Loại dự kiến | Nguồn |
|---|---|---|---|---|---|
| K1 | Bộ luật Hình sự 2015 | Điều 8 khoản 1 với Điều 9, 10, 11, 20 | Điều 8 nói tội phạm do người hoặc pháp nhân thương mại thực hiện; các điều về lỗi, phân loại chỉ nói về cá nhân | N | tapchitoaan.vn, «Vướng mắc trong xử lý trách nhiệm hình sự của pháp nhân thương mại phạm tội» |
| K2 | Bộ luật Hình sự 2015 | Điều 78 khoản 1 | «mâu thuẫn ngay trong nội tại của điều luật»: đình chỉ hoạt động khi gây thiệt hại tính mạng nhưng lại nói «có khả năng khắc phục» | N | như trên |
| K3 | Bộ luật Hình sự 2015 | Điều 80 với Điều 78 | hình phạt bổ sung (cấm kinh doanh) nặng hơn hình phạt chính (đình chỉ có thời hạn) | N | như trên |

Nhận xét sau lượt tìm đầu: báo chí và cơ quan nhà nước khẳng định có «quy định mâu thuẫn ngay trong cùng một văn bản» (ví dụ
phỏng vấn TS. Phan Chí Hiếu, Báo Pháp luật Việt Nam, 24/3/2025), nhưng **ví dụ cụ thể có ghi điều khoản thì hiếm**, và các ví dụ
tìm được đều thuộc loại N. Mâu thuẫn loại D có ghi điều khoản cần tìm có hệ thống hơn: Tạp chí Nghiên cứu lập pháp, Tạp chí
Tòa án nhân dân, Tạp chí Dân chủ và Pháp luật, báo cáo rà soát theo Nghị quyết 206/2025/QH15, và chính các nghị quyết 66.x
(nêu «vướng mắc» của từng điều luật). Việc này cần một người học luật; AI chỉ làm lượt lọc đầu.

## Nguồn nên tìm tiếp (lượt tìm thứ hai, 2026-12-11)

- **Báo cáo giải trình, tiếp thu, chỉnh lý dự thảo luật** (Ủy ban thường vụ Quốc hội, đoàn đại biểu Quốc hội, cơ quan soạn thảo):
  ghi thẳng ý kiến kiểu «khoản X không thống nhất với khoản Y Điều Z» và cách đã sửa. Vì cả **dự thảo** lẫn **bản thông qua** đều
  công khai, đây là đáp án có ghi điều khoản: chạy LexProof trên dự thảo và xem nó có tìm ra đúng chỗ người góp ý đã chỉ, rồi
  kiểm bản thông qua không còn chỗ đó. Ví dụ tìm được: báo cáo giải trình dự thảo Luật Viễn thông (sửa đổi), dự thảo Luật Nhà giáo;
  chưa đọc, chưa biết có ca loại D không.
- Tạp chí Nghiên cứu lập pháp (lapphap.vn), Tạp chí Tòa án nhân dân, Tạp chí Dân chủ và Pháp luật: bài «bất cập» thường trích
  điều khoản; phần lớn là loại N hoặc X, cần lọc.
- Báo cáo rà soát theo Nghị quyết 206/2025/QH15 và các nghị quyết 66.x: phần lớn là X (giữa văn bản), dành cho Level 2.

## Ứng viên AI tự nhận ra khi đọc (KHÔNG phải đáp án độc lập)

Ghi riêng để không lẫn với phần trên: đây là giả thuyết của người làm repo, dùng để thử công cụ, không dùng để đo.

| # | Văn bản | Điều khoản | Giả thuyết |
|---|---|---|---|
| A1 | Luật 91/2025/QH15 | Điều 4 khoản 5 với Điều 14 khoản 2 | bên kiểm soát «phải kịp thời thực hiện» yêu cầu của chủ thể, nhưng «không thực hiện» yêu cầu xóa, hủy trong các trường hợp Điều 19 |
| A2 | Nghị định 105/2017/NĐ-CP | Điều 5 khoản 1, 2 với Điều 17 khoản 1 | rượu phải được công bố hợp quy / phù hợp an toàn thực phẩm trước khi lưu thông (không có ngoại lệ ở Điều 5), nhưng người nấu rượu thủ công bán để chế biến lại «không bắt buộc phải công bố chất lượng» |
| A3 | Nghị định 105/2017/NĐ-CP | Điều 18 khoản 2 điểm b với Điều 30 khoản 1 | thương nhân phân phối được bán rượu cho phân phối, bán buôn, bán lẻ…; nhưng rượu bán thành phẩm nhập khẩu «chỉ được bán» cho doanh nghiệp sản xuất công nghiệp (có thể là quy định riêng thắng quy định chung) |

## Liên quan

Một sản phẩm trong nước (trợ lý ảo CLS, vjst.vn 23/6/2025) quảng bá khả năng so «giữa các điều khoản trong cùng một văn bản để
phát hiện mâu thuẫn nội tại», dùng AI; chưa thấy công bố phương pháp hay số đo. Cần ghi vào khảo sát liên quan (`related-work.md`).
