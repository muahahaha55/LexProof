# Mâu thuẫn đã được công bố: LexProof tìm lại được bao nhiêu (B8)

Ghi **trước khi chạy Lean** (2026-12-16). Cách làm chung: `docs/experiments.md#known-defects`. Mọi mã hóa ở đây do AI soạn, **chưa ai
duyệt**; kết quả Lean là đường nháp (Evaluated), không phải định lý kernel.

## Câu hỏi

Người khác (báo, đại biểu Quốc hội, VCCI, chuyên gia) đã nói hai khoản của **cùng một văn bản** mâu thuẫn nhau. Khi mã hóa đúng các
khoản đó:

1. Theo chữ, không thêm cách đọc nào, Lean có thấy xung đột không?
2. Nếu không, phải thêm cách đọc nào thì mới có?
3. Sau khi luật được sửa (hoặc sửa theo đề nghị của người nêu), xung đột có hết không?

## Nguồn tìm

Tìm ngày 2026-12-16 (Firecrawl và WebSearch): các cụm «mâu thuẫn với khoản…», «trong cùng một văn bản», «của Dự thảo» trên trang của Quốc
hội, Chính phủ, Bộ Tư pháp, VCCI/VIB Online, Tạp chí Nghiên cứu lập pháp, Tạp chí Luật sư, Viện kiểm sát, Báo Đại biểu Nhân dân. Đây là
lượt tìm theo từ khóa, không phải mẫu ngẫu nhiên, nên tỉ lệ dưới đây không suy ra cho mọi mâu thuẫn.

## Ứng viên mới (K1–K3 ở `docs/experiments.md`)

| # | Văn bản | Điều khoản | Nguồn | Loại dự kiến | Mã hóa |
|---|---|---|---|---|---|
| K4 | Nghị định 60/2021 | 4.3.b với 37.1 | [Đại biểu Nhân dân 04/12/2023](https://daibieunhandan.vn/khac-phuc-nhung-diem-venh-10325782.html) | D | có |
| K5 | Dự thảo Luật Viên chức 2025 | 8.5 với 13.1 | [đại biểu Quốc hội 22/10/2025](https://daibieunhandan.vn/de-xuat-them-hinh-thuc-thu-viec-de-tuyen-dung-vien-chuc-tot-hon-10392401.html) | D | có |
| K6 | Dự thảo Luật Đầu tư kinh doanh 29/8/2025 | 25.2 với 26.1.b | [VCCI 22/9/2025](https://www.vcci.com.vn/tin-tuc/du-thao-luat-dau-tu-kinh-doanh-lo-ngai-phinh-giay-phep-con) | D | có |
| K7 | Bộ luật Tố tụng hình sự 2015 | 90.1.b với 206.5 | [VKSND tối cao 13/8/2024](https://vksndtc.gov.vn/tin-tuc/cong-tac-kiem-sat/kien-nghi-hoan-thien-mot-so-quy-dinh-cua-bo-luat-t-d10-t12394.html) | D | có |
| K8 | Bộ luật Tố tụng hình sự 2015 | 252.5 với 451.1 | [Tạp chí Luật sư 21/10/2025](https://lsvn.vn/trung-cau-giam-dinh-phap-y-tam-than-va-bien-phap-bat-buoc-chua-benh-vuong-mac-bat-cap-va-kien-nghi-a164888.html) | D | có |
| K9 | Nghị định 98/2021 | 1.2.đ với 48.1.a | [Diễn đàn Doanh nghiệp 04/8/2025](https://diendandoanhnghiep.vn/nhan-dien-ach-tac-phap-luat-kinh-doanh-chong-cheo-quy-dinh-ve-nhap-khau-thiet-bi-y-te-10158516.html) | D | có |
| K10 | Dự thảo Luật Quản lý thuế (trước 38/2019) | 49.2 với 145.3 | [VCCI](https://vibonline.com.vn/bao_cao/vcci_-gop-y-du-thao-luat-quan-ly-thue-sua-doi) | D | có, nhưng không tìm được bản dự thảo |
| K11 | Dự thảo Luật văn bản quy phạm pháp luật 14/8/2026 | 51.2, 51.3 với 8.3 | [Đinh Dũng Sỹ 22/8/2026](https://xaydungchinhsach.chinhphu.vn/trao-doi-gop-y-du-an-luat-ve-van-ban-quy-pham-phap-luat-119260822095104709.htm) | D | có |
| K12 | Dự thảo Luật Kiến trúc (trước 40/2019) | 21.2 với 22.2 | [VCCI](https://vibonline.com.vn/bao_cao/gop-y-du-thao-luat-kien-truc) | D | có, theo trích dẫn của nguồn |
| K13 | Dự thảo Luật Thi hành án dân sự 2025 | 98.1 với 99.1.b | [đại biểu Quốc hội 05/11/2025](https://daibieunhandan.vn/ro-quy-dinh-de-bao-dam-thong-nhat-kha-thi-trong-thi-hanh-an-dan-su-10394450.html) | N: hiệu lực của quyết định làm mất quyền khiếu nại, không phải cấm khiếu nại | không |
| K14 | Dự thảo Luật Tài nguyên, môi trường biển 2026 | 75.4 với 75.5.d | [Phó Chủ tịch Quốc hội 24/10/2026](https://daibieunhandan.vn/pho-chu-tich-quoc-hoi-nguyen-khac-dinh-chong-cheo-mau-thuan-khong-biet-ap-dung-theo-luat-nao-thi-khong-duoc-10440272.html) | không biết: nguồn không nêu nội dung, không tìm được dự thảo | không |
| K15 | Dự thảo Luật Tiếp cận thông tin | 1.1 với 32.1 | [lapphap.vn](https://lapphap.vn/phan-tich-so-sanh-noi-dung-cua-du-thao-luat-tiep-can-thong-tin-voi-mot-so-luat-mau-ve-tu-do-tiep-can-thong-tin-10437376.html) | N: phạm vi điều chỉnh hẹp hơn quyền được trao | không |
| K16 | Dự thảo nghị định sửa Nghị định 139/2007 | 6.3 với 6.4 | [VCCI](https://vibonline.com.vn/bao_cao/ban-ra-soat-nhung-y-kien-duoc-tiep-thu-va-khong-tiep-thu-cua-du-thao-nghi-dinh-sua-doi-bo-sung-nghi-dinh-1392007nd-cp-huong-dan-thi-hanh-luat-doanh-nghiep) | N: hai định nghĩa vốn điều lệ | không |
| K17 | như K16 | 19.3 với 19.4, 19.8 | như K16 | không biết: nguồn không nêu nội dung 19.4, 19.8 | không |
| K18 | Dự thảo Luật Ban hành văn bản QPPL (bản cũ) | 71.2 với 10.1 | [lapphap.vn](https://lapphap.vn/ban-ve-tham-quyen-va-quy-trinh-ban-hanh-van-ban-quy-pham-phap-luat-cua-cac-co-quan-nha-nuoc-o-trung-uong-10437222.html) | N: hai nghĩa vụ có thời hạn không cùng làm được; mô hình chỉ so cấm với bắt buộc/cho phép | không |
| K19 | Dự thảo Luật Phòng, chống tham nhũng 2018 | 20.1 với 20.3 | [biên bản thảo luận 21/11](https://quochoi.vn/content/tintuc/Lists/News/Attachments/34260/BienBan21-11s.doc) | N: phân công thẩm quyền | không |

## Quy tắc mã hóa (cố định trước khi chạy; `cases.py`)

- **E1.** Chỉ mã hóa các khoản nguồn nêu, cộng khoản mà chúng dẫn thẳng tới. Điều kiện lấy đúng chữ luật.
- **E2.** «Phải làm X» gặp «không phải làm X»: mô hình không có tính chất «được miễn», nên cả hai được viết trên hành vi *bỏ qua X*: «phải»
  thành cấm bỏ qua, «không phải» thành được phép bỏ qua.
- **E3.** «Chỉ được X với một» thành cấm X với cái thứ hai.
- **E4.** Hai việc luật gọi bằng hai tên khác nhau là hai hành vi khác nhau.
- **E5.** «Nghị định này không áp dụng đối với…» là ngoại lệ của mọi quy định trong văn bản.
- **E6.** Cách đọc chỉ được thêm ở bản N và phải ghi thành một câu.

Ba bản của mỗi ca: **L** theo chữ; **N** thêm cách đọc mà người nêu ngầm dùng; **T** sau khi sửa, dùng cùng cách đọc với N.

## Dự đoán

| Ca | L | N | T |
|---|---|---|---|
| K4, K5, K6, K7, K8, K12 | nhất quán | xung đột | nhất quán |
| K9 | nhất quán | xung đột | không có bản sửa |
| K10 | xung đột theo trích dẫn (tính là «không biết», vì nguồn lược điều kiện) | như L | nhất quán |
| K11 | **xung đột** | không cần | **vẫn xung đột** ở văn bản ban hành theo thủ tục thông thường (8.1.b với 63.1) |

Tóm lại: theo chữ, Lean chỉ tìm lại 1 ca (K11) trong 8 ca có chữ luật để kiểm.

## Giới hạn, nói trước

- Người mã hóa (AI) **đã biết** hai khoản nào bị nói là mâu thuẫn, và viết dự đoán khi đã thấy mã hóa. Đây không phải phép đo mù; bản N
  được dựng để có xung đột nên N ra xung đột không phải bằng chứng gì. Thông tin nằm ở L và T, và ở câu `reading`.
- Chỉ mã hóa hai đến bốn khoản mỗi ca. Khoản khác của văn bản có thể giải quyết xung đột.
- Chữ luật K7, K8, K9, K10 (bản sửa), K12 (bản sửa) lấy từ trang thứ cấp hethongphapluat.com, K4 từ caselaw.vn, bản sửa của K4 từ bài của
  Tạp chí Tòa án nhân dân; chưa đối chiếu Công báo.
- Người duyệt phải xác nhận: cách đọc ở N có hợp lý không, và L có đúng chữ luật không.

Chạy: `python eval/known/run.py`.
