# Dự đoán: điều gì đổi khi Nghị quyết 66.18/2026/NQ-CP hết hiệu lực (ý tưởng I2, việc A9)

- Ghi ngày **2026-12-08**, trước mốc 28/02/2027. Không sửa phần 1–3 sau ngày này; kết quả đối chiếu ghi ở phần 5.
- Module: `LexProof/Laws/Level2Sunset.lean`, SHA-256 `1bd10cda97e707fbdf04a83d61c55a520dff0052d03143384dbf629ce65f48e4`
  (đọc CRLF thành LF), dựa trên `Level2Alcohol.lean` (phiếu `alcohol-s1.md`).
- Trạng thái dữ liệu: **proposed**, chưa ai duyệt. Đây là dự đoán của công cụ trên phần đã mã hóa, **không** phải ý kiến pháp lý.

## 1. Dự đoán

Nếu không có văn bản nào khác chạm các quy định dưới đây trước ngày 01/3/2027 (điều kiện ở phần 2), thì từ **01/3/2027** so với ngày
**28/02/2027**, trên phần đã mã hóa của Luật 44/2019/QH14, kết quả đổi ở **đúng mười norm**, không norm nào khác (định lý `complete`):

| Norm | Đổi thế nào | Tình huống đổi kết quả (chính xác theo bản mã hóa) |
|---|---|---|
| Điều 5 khoản 11 nhánh (i) | **cấm trở lại** | kinh doanh rượu mà không có giấy phép hoặc không đăng ký kinh doanh |
| Điều 15 khoản 1 (cấm, được phép) | điều kiện cấp phép **trở lại** | cấp phép sản xuất rượu công nghiệp từ 5,5 độ: cấm khi thiếu một trong các điều kiện a–d; được phép khi đủ |
| Điều 15 khoản 2 (cấm, được phép) | như trên | cấp phép sản xuất rượu thủ công từ 5,5 độ nhằm kinh doanh (trừ trường hợp khoản 3) |
| Điều 15 khoản 3 (cấm, được phép) | như trên | hộ gia đình, cá nhân bán rượu thủ công từ 5,5 độ cho cơ sở có giấy phép để chế biến lại |
| Điều 15 khoản 4 (cấm, được phép) | như trên | cấp phép mua bán rượu từ 5,5 độ: cấm khi thiếu đăng ký kinh doanh hoặc điều kiện theo loại hình |
| Điều 16 khoản 1 | điều kiện **rộng ra lại** | bán rượu, bia qua thương mại điện tử **đáp ứng Điều 18 nhưng không đáp ứng khoản 4, khoản 5 Điều 15**: được bán tới 28/02/2027, **bị cấm** từ 01/3/2027 |

Dòng Điều 16 khoản 1 dùng giả định của dòng A-III (atom cũ đúng khi và chỉ khi cả hai phần đúng). Bản mã hóa coi hai atom là độc lập,
nên tập chính xác của định lý còn gồm tổ hợp «không đáp ứng Điều 18 nhưng đáp ứng cả câu», không xảy ra được theo giả định đó.

Theo định lý `change_iff_added`, `change_iff_changed`: với chín norm trở lại, kết quả đổi **đúng khi** norm đó áp dụng; với khoản 1
Điều 16, đúng khi hai cách đọc cho kết quả khác nhau.

## 2. Dự đoán dựa trên những gì (sai ở đâu thì dự đoán sai)

1. **Cách đọc «như văn bản ghi»**: mọi mục tạm ngừng của Nghị quyết 66.18 có hiệu lực. Nếu tạm ngừng chỉ có hiệu lực khi có căn cứ
   (câu Q15 chưa trả lời), kết quả là **không biết** (`Laws/Level2C24.lean`, bảng `c24_table`).
2. **Hết hiệu lực sớm**: Điều 7 khoản 4 Nghị quyết 66.18 và Điều 7 khoản 2 Nghị quyết 206/2025/QH15. Nếu luật, nghị quyết, nghị định
   … có quy định tương ứng có hiệu lực trước 28/02/2027, mục tương ứng hết hiệu lực sớm hơn: điều đổi vẫn như trên nhưng **ngày** khác.
3. **Không có văn bản kéo dài** Nghị quyết 66.18 hay thay thế nó từ 01/3/2027. Nếu có, dự đoán sai và phải thêm văn bản đó vào kho.
4. **Cách đọc mục II** (tạm ngừng mọi norm Điều 15) và **mục III** (dòng A-III của `alcohol-s1.md`) chưa được duyệt.
5. Chỉ phần đã mã hóa: 15/36 điều của Luật 44; các nghị quyết 66.x khác và các nghị định chưa có norm trong kho.

## 3. Cách đối chiếu sau ngày 01/3/2027 (ghi trước)

1. Tra Công báo và Cơ sở dữ liệu quốc gia về văn bản pháp luật, khoảng 18/5/2026–15/3/2027: văn bản nào sửa Luật 44, sửa hoặc kéo dài
   Nghị quyết 66.18, hoặc có quy định thay thế Phụ lục I.2 Mục 3 (giấy phép kinh doanh rượu, điều kiện Điều 15, Điều 16 khoản 1).
2. Với mỗi văn bản tìm được: nó làm điều kiện 2 hay 3 ở phần 2 sai không; nếu sai, dự đoán tính là **sai vì thiếu dữ liệu**, ghi riêng
   với **sai vì công cụ**.
3. Một người học luật (không phải người viết dự đoán) đọc bảng phần 1 và trả lời từng dòng: «đúng / sai / không chắc» (câu hỏi RQ8).
4. Ghi kết quả vào phần 5, không sửa phần 1–3.

## 4. Giới hạn

- Định lý đầy đủ (`complete`) nói về **bản mã hóa**: nó không nói bản mã hóa khớp luật.
- Một norm có điều kiện sai chỉ số atom (không được kiểm, ADR-0037) bị coi là «không áp dụng».
- Ngày tính theo `Date.key`; «đến hết ngày 28/02/2027» là `until 01/3/2027`.

## 5. Kết quả đối chiếu (điền sau 01/3/2027)

| Bước | Ngày | Người | Kết quả |
|---|---|---|---|
| 1 | | | |
| 2 | | | |
| 3 | | | |
