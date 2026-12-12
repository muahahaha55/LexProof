# Giới thiệu ngắn: Level 2 của LexProof

Dành cho người duyệt và người có chuyên môn luật tham gia dự án. Đọc khoảng 10 phút. Không cần biết lập trình.

## 1. Level 1 và Level 2 khác nhau thế nào

- **Level 1** (đã làm): kiểm xem các quy định **trong một** văn bản có mâu thuẫn nhau không. Văn bản thử là Luật 44/2019/QH14 về
  phòng, chống tác hại của rượu, bia.
- **Level 2** (đang chuẩn bị): kiểm **giữa nhiều** văn bản, **tại một thời điểm**. Câu hỏi là: với một tình huống cụ thể vào một ngày
  cụ thể, những quy định nào đang có hiệu lực và áp dụng; nếu chúng nói ngược nhau (cấm và cho phép, bắt buộc và cấm) thì các quy tắc
  áp dụng pháp luật có quyết được bên nào thắng không; và việc đó có để lộ một chỗ bất ổn giữa các văn bản không.

Các quy tắc áp dụng pháp luật mà công cụ dùng lấy từ Luật Ban hành văn bản quy phạm pháp luật 64/2025/QH15 (sửa bởi 87/2025/QH15),
chủ yếu Điều 4 (hệ thống văn bản) và Điều 58 (áp dụng văn bản), cùng ưu tiên mà chính các văn bản tự ghi.

## 2. Công cụ không làm gì

- **Không** tuyên văn bản nào hợp pháp hay vô hiệu. Khi một văn bản cấp dưới trái văn bản cấp trên, công cụ chỉ báo «có chỗ trái»,
  kèm căn cứ của hai bên.
- **Không** tự quyết các khái niệm mở hay các sự kiện ngoài văn bản (ví dụ «đã báo cáo Ủy ban Thường vụ Quốc hội chưa»). Những chỗ
  đó là câu hỏi cho người.
- **Không** dùng AI để quyết ngày hiệu lực, thứ bậc văn bản hay quan hệ giữa văn bản. Các dữ liệu đó lấy từ chữ văn bản và phải được
  người duyệt.

## 3. Các văn bản trong kho

Một cụm hẹp quanh Luật 44, mọi văn bản tải từ Công báo hoặc Cổng Thông tin điện tử Chính phủ (danh sách và nguồn:
`docs/corpus.md#corpus-level2` mục 1; tệp gốc ở `data/raw/`):

- Luật 44/2019/QH14 (gốc) và Nghị định 24/2020/NĐ-CP quy định chi tiết luật đó.
- Nghị quyết 66.18/2026/NQ-CP (có hiệu lực từ 01/7/2026 đến hết 28/02/2027) và căn cứ của nó, Nghị quyết 206/2025/QH15.
- Nghị định 105/2017/NĐ-CP về kinh doanh rượu, sửa bởi Nghị định 17/2020/NĐ-CP.
- Hai nghị định xử phạt: 98/2020/NĐ-CP (sửa bởi 17/2022 và 24/2025) và 90/2026/NĐ-CP (lĩnh vực y tế).
- Luật Ban hành văn bản quy phạm pháp luật 64/2025/QH15, sửa bởi 87/2025/QH15.

## 4. Bạn sẽ được hỏi gì

Các câu Q8–Q15 trong `docs/review/huong-dan-doi-chieu.md`, mục «Nghị quyết 66.18/2026/NQ-CP». Chúng thuộc ba nhóm:

1. **Vị trí và ngày** (Q8, Q9): một mục nằm ở phụ lục nào, có hiệu lực từ ngày nào. Chỉ cần mở PDF và đối chiếu.
2. **Phạm vi** (Q11, Q12, Q15): một ưu tiên hay một quyền được trao có phủ tới quy định cụ thể này không.
3. **Hệ quả** (Q10, Q13, Q14): trong khoảng thời gian đó, một hành vi còn bị cấm, còn bị phạt không; thứ bậc văn bản đọc thế nào.

Câu hỏi đặt theo **tình huống và ngày cụ thể** là có chủ ý: cùng một hành vi có thể có kết quả khác nhau trước 01/7/2026, trong
khoảng 01/7/2026–28/02/2027, và sau đó.

## 5. Cách trả lời

Như hướng dẫn đối chiếu hiện có: ghi theo **chữ của văn bản**, nêu điều, khoản cụ thể làm căn cứ; ghi «chắc» hay «không chắc»;
«không biết» là câu trả lời hợp lệ. Nếu hai người cùng trả lời, **mỗi người ghi riêng**, không trao đổi trước khi cả hai nộp; những
chỗ khác nhau sẽ được bàn sau, và cả hai câu trả lời ban đầu đều được giữ.

Kết quả ghi vào `docs/review/ket-qua-doi-chieu-TEN-NGAY.md`, như hướng dẫn đối chiếu mục 4.
