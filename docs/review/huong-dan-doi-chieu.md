# Hướng dẫn cho người duyệt

Mục lục:

- [Việc cần người — danh sách gộp (cập nhật 2026-11-30)](#viec-can-nguoi)
- [Hướng dẫn đối chiếu cho người duyệt](#huong-dan-doi-chieu)
- [Hướng dẫn tiếp theo cho Phong (cập nhật 2026-11-18)](#huong-dan-tiep-theo)
- [Phiếu chọn cách đọc: 44/2019/QH14, module Law44](#chon-cach-doc-44-2019-QH14)

<a id="viec-can-nguoi"></a>

## Việc cần người — danh sách gộp (cập nhật 2026-11-30)

Tệp này gom **mọi việc đang chờ người** của Level 1 và Level 2, chia theo vai, theo thứ tự nên làm. AI không làm được các việc này:
chúng là bằng chứng duy nhất cho độ trung thực (G2) và cho đáp án chuẩn (FR12). Quy tắc vai ở `docs/conventions.md` mục 8:

- **Người duyệt** (đã thấy bản nháp AI, ví dụ Phong): đối chiếu dữ liệu với chữ văn bản, trả lời câu hỏi cách đọc. Không làm người
  gán nhãn độc lập, không phân xử bất đồng giữa người gán nhãn.
- **Người gán nhãn độc lập** (A1, A2): chưa từng xem kho mã, phiếu duyệt hay bản nháp AI. Trả lời tình huống để làm đáp án chuẩn.
- **Người phụ trách dự án** (bạn): chọn người, gửi gói tài liệu, thu kết quả, quyết những việc ghi ở mục 3.

Thời gian ghi trong bảng là **ước lượng chưa đo**; người làm ghi giờ thật.

### 1. Người duyệt (Phong; người duyệt thứ hai nếu có)

Làm theo thứ tự. Mỗi việc có tệp riêng; kết quả ghi thẳng vào tệp đó (phần «Người duyệt» cuối tệp) hoặc vào
`docs/review/ket-qua-doi-chieu-TEN-NGAY.md`.

| # | Việc | Tệp | Mở khóa cái gì | Ước lượng |
|---|---|---|---|---|
| R1 | Trả lời **Q15, Q11** (Nghị quyết 66.18 có được tạm ngừng Luật 44 Điều 5 khoản 11 không: phạm vi ưu tiên, phạm vi được trao quyền của Nghị quyết 206) | `huong-dan-doi-chieu.md` mục Nghị quyết 66.18; bảng ở `data/level2/alcohol-s3.md` mục 4 | bảng C24 từ 9 ô còn 1 hàng; chạy S3 trên kho thật | 1 giờ |
| R2 | Trả lời **Q14** (thứ bậc văn bản theo Luật 64/2025 Điều 4) và **Q20** (Điều 13 có kéo Điều 12 sang rượu 5,5–15 độ không) | như trên; `data/level2/alcohol-s2b.md` mục 4 | Q14: dữ liệu bậc hết `proposed`; Q20: quyết có sửa bản mã hóa `Law44` không | 1 giờ |
| R3 | Duyệt phiếu nguồn **S1** (11 dòng: ngày, bậc, ba quan hệ tạm ngừng và cách đọc mục III) | `data/level2/alcohol-s1.md` | dữ liệu thời gian của C24 thành đã duyệt | 30 phút |
| R4 | Duyệt phiếu nguồn **S3** (Nghị quyết 206: hiệu lực, trao quyền, 5 lĩnh vực loại trừ, căn cứ) | `data/level2/alcohol-s3.md` | cùng R1 | 30 phút |
| R5 | Duyệt phiếu nguồn **S2** (8 chỗ Luật 44 giao Chính phủ, các đơn vị nhận trong Nghị định 24/2020) và trả lời **Q16–Q18** | `data/level2/alcohol-s2.md` | X5, X6 thành kết quả có dữ liệu đã duyệt | 45 phút |
| R6 | Duyệt **bản dịch S2b** (14 atom của Nghị định 24/2020, 5 điều kiện điền) và trả lời **Q19** | `data/level2/alcohol-s2b.md` | 4 tình huống quảng cáo thành kết quả có dữ liệu đã duyệt | 1,5 giờ |
| R7 | Trả lời các câu còn lại **Q8–Q10, Q12, Q13** và xem lại **Q1** với chữ Nghị định 105/2017 Điều 4 khoản 2 | `huong-dan-doi-chieu.md` | Q13: chế tài trong ca C24; Q1: có thể là ứng viên sửa `Law44` | 1,5 giờ |
| R8 | Duyệt bản nháp **kho văn bản** (bảng D0–D11, bản đồ ủy quyền, quan sát mục 5–7) | `docs/corpus.md#corpus-level2` | kho Level 2 hết là «bản nháp AI» | 1 giờ |
| R9 | Chấm **30 dòng mẫu**: Nghị quyết 66.18, 66.19 «không thực hiện» quy định của luật có rơi vào lĩnh vực mà Nghị quyết 206 loại trừ không; và đọc 7 ứng viên U1–U7 (đúng / sai / không chắc) | `phieu-nq66-mau.md`; `data/level2/nq66-ung-vien.md` mục 3 | phép đo đầu tiên trên dữ liệu thật quy mô lớn: độ chính xác của ứng viên và của bộ trích | 1,5 giờ |

Câu hỏi về **cách đọc** (Q11, Q14, Q15, Q19, Q20) nên có **hai người duyệt trả lời riêng**, không trao đổi trước khi cả hai nộp.

### 2. Người gán nhãn độc lập (A1, A2; không phải Phong)

Trước khi gửi: người đó ký `huong-dan-gan-nhan.md#mau-dong-y-tham-gia` (bạn điền phần đầu, mục 3). Gói gửi **chỉ gồm** các tệp nêu dưới và PDF Công báo; không
cho vào repo.

| # | Việc | Gửi | Hạn đề xuất | Ước lượng |
|---|---|---|---|---|
| A-1 | Luật 44, nhiệm vụ 1, 1b, 2 (70 tình huống, tự viết 15 tình huống, tự tìm mâu thuẫn) | `huong-dan-gan-nhan.md`, `phieu-tinh-huong-A1.md` (cho A1) hoặc `phieu-tinh-huong-A2.md` (cho A2), PDF Luật 44 | 15/01/2027 | 8–11 giờ |
| A-2 | Luật 44, nhiệm vụ 3 (đánh giá ứng viên) | gửi sau, khi có nhãn A-1 | 15/02/2027 | 2–4 giờ |
| A-3 | **Level 2**, 14 tình huống nhiều văn bản tại một ngày | `gioi-thieu-level-2.md`, `phieu-level2-dot1.md`, PDF các văn bản nêu trong phiếu (`data/raw/`) | 15/02/2027 | 2–3 giờ |
| A-4 | Thảo luận các ca hai người khác nhau, ghi nhãn chung (giữ nhãn ban đầu) | danh sách ca bất đồng do bạn gửi | 28/02/2027 | 1–2 giờ |

**Không gửi**: `../../eval/law44-cases/key.md`, `../../eval/baseline/level2-cases-key.md`, các phiếu `duyet-*`, `data/level2/*`, bản nháp AI.

### 3. Người phụ trách dự án (bạn)

| # | Việc | Ghi chú |
|---|---|---|
| P1 | Chốt người mới làm vai nào | chưa xem gì của dự án → có thể là A1 hoặc A2; đã xem → người duyệt thứ hai (mục 1) |
| P2 | Điền phần đầu phiếu đồng ý (người phụ trách, liên hệ, người hướng dẫn khoa học) rồi gửi cho A1, A2 | `huong-dan-gan-nhan.md#mau-dong-y-tham-gia` dòng 5, 7 |
| P3 | Gửi gói cho Phong (mục 1) và cho A1, A2 (mục 2); thu kết quả | kết quả người duyệt: `ket-qua-doi-chieu-TEN-NGAY.md`; nhãn người gán nhãn: giữ nguyên tệp họ gửi |
| P4 | Quyết có gộp nhánh `level2-corpus` vào `main` không | toàn bộ Level 2 và kho văn bản đang ở nhánh đó |
| P5 | Còn mở từ trước: ai đứng đồng tác giả bài báo | `docs/roadmap.md` (Q2) |

### 4. Sau khi có kết quả (AI làm)

- R1, R2, R4 xong → gán nhãn phạm vi đã duyệt, chạy S3 trên C24, bảng còn một hàng.
- R3–R6 xong → chuyển trạng thái dữ liệu Level 2 sang đã duyệt, ghi tên người duyệt và sha256.
- Q20, Q1 trả lời → nếu cần sửa `Law44`: đề xuất bản vá có chứng minh (sửa bản mã hóa, loại (b) ADR-0034), người duyệt quyết.
- A-1, A-3 xong → tính độ đồng thuận (kappa), so với kết quả của công cụ (`../../eval/law44-cases/key.md`, `../../eval/baseline/level2-cases-key.md`).

<a id="huong-dan-doi-chieu"></a>

## Hướng dẫn đối chiếu cho người duyệt

LexProof là một công cụ kiểm tra xem các điều khoản trong **một văn bản luật** có mâu thuẫn nhau không. Văn bản đang thử là **Luật Phòng, chống tác hại của rượu, bia số 44/2019/QH14**. Máy chỉ kiểm tra được phần *logic* trên dữ liệu đã nhập. Máy **không** biết dữ liệu đó có đúng ý của luật hay không. Chỗ đó chỉ người đọc luật mới đánh giá được, và đó là việc nhờ bạn.

Bạn không cần đọc hay chạy code. Mọi thứ bạn cần đều là tệp văn bản và PDF.

### Nguyên tắc

- Ghi theo **chữ của luật**, không đoán ý người soạn. Nếu chữ chưa đủ để quyết thì ghi «**không biết**» (đây là câu trả lời hợp lệ và có ích).
- Không viết «đúng luật» hay «hợp pháp». Chỉ ghi: khớp / không khớp / không chắc, kèm lý do.
- Không sửa tệp `.lean` hay `.py`. Kết quả của bạn ghi vào một tệp riêng (xem mục 4).

### 1. Đối chiếu bản chữ của luật với văn bản chính thức

Hiện bản chữ dùng trong dự án là **bản trích từ PDF Công báo số 559 + 560 (17/7/2019)**, chưa từng được so với nguồn chính thức.

- Toàn văn 36 điều có ở mục 2 của **`eval/cases/ai-draft.pdf`** (các điều có nền vàng là điều quan trọng nhất), hoặc tệp `data/extracted/44-2019-QH14.txt`.
- Hãy so với văn bản chính thức (Công báo hoặc Cổng thông tin điện tử Chính phủ), ít nhất các điều: **5, 10, 11, 15, 16, 19, 32, 33, 36**. Ghi lại bất kỳ chỗ nào lệch chữ hoặc lệch số khoản.
- Kiểm tra luật **còn hiệu lực và chưa được sửa đổi** từ 2019, và xem có văn bản mới thay thế Nghị quyết 66.18/2026/NQ-CP (mục dưới) chưa.

#### Nghị quyết 66.18/2026/NQ-CP (đã kiểm tra một phần, ngày 2026-11-18)

Nghị quyết của Chính phủ ngày 18/5/2026 **có thật** (Cổng thông tin điện tử Chính phủ, vanban.chinhphu.vn, số ký hiệu 66.18/2026/NQ-CP). Theo Điều 7 của nghị quyết, nó **chỉ có hiệu lực từ 01/7/2026 đến hết 28/02/2027**; trong thời gian đó, quy định của nghị quyết được ưu tiên hơn văn bản khác nếu hai bên khác nhau, và quy định tương ứng hết hiệu lực khi có văn bản khác về cùng nội dung có hiệu lực.

Ba mục liên quan tới Luật 44/2019/QH14 (chữ đọc được từ PDF chính thức, nguồn máy nhận chữ nên có lỗi chính tả):

1. Không thực hiện quy định «Kinh doanh rượu không có giấy phép hoặc không đăng ký» tại khoản 11 Điều 5.
2. Không thực hiện điều kiện quy định tại Điều 15.
3. Không thực hiện quy định «Đáp ứng quy định tại khoản 4, khoản 5 Điều 15» tại khoản 1 Điều 16.

**Bản có lớp chữ (thêm 2026-11-28):** Công báo số 301 ngày 02-06-2026 đăng toàn văn nghị quyết, 452 trang, tìm được chữ:
`data/raw/congbao-301-66.18-2026-NQ-CP.pdf` (Điều 7 ở trang 5–6; ba mục về Luật 44 ở trang 35–36; Phụ lục II, hàng 26, ở trang 428).
Bản này dễ đọc hơn bốn tệp ảnh quét trên Cổng TTĐT Chính phủ.

Nhờ bạn **mở PDF gốc và xác nhận** ba điều chưa chắc:

- **Q8.** Ba mục trên nằm ở phụ lục nào, mục nào? (Một bài trên thuvienphapluat.vn nói Phụ lục I.2, Bộ Công Thương; chưa thấy tận mắt trong PDF.)
- **Q9.** Ngày bắt đầu của ba mục là 01/7/2026, hay 20/5/2026 (Điều 7 khoản 2 nêu một số phần của Phụ lục I.2 có hiệu lực từ 20/5/2026)?
- **Q10.** Trong thời gian nghị quyết có hiệu lực, một người bán rượu không có giấy phép (ca C24) có còn bị cấm theo khoản 11 Điều 5 vế đầu không? Cách hiểu của người soạn: không còn bị cấm trong thời gian đó (vì điều kiện giấy phép không được thực hiện), nhưng **chưa kiểm tra tác động lên nghị định xử phạt**.
- **Q11.** Điều 7 khoản 3 chỉ cho nghị quyết ưu tiên với «quy định về thủ tục hành chính, điều kiện kinh doanh». Mục «không thực hiện» khoản 11 Điều 5 (một điều cấm) có nằm trong phạm vi ưu tiên đó không?
- **Q12.** Điều 7 khoản 4 cho một quy định của nghị quyết hết hiệu lực sớm khi có văn bản khác «có quy định về thủ tục hành chính liên quan» có hiệu lực trước 28/02/2027. Nếu văn bản mới chỉ sửa **điều kiện kinh doanh** rượu, các mục tạm ngừng về điều kiện có hết hiệu lực sớm không?
- **Q13.** Tiểu mục 2.3 phần C Phụ lục I.2 «không thực hiện» quy định xử phạt về kinh doanh rượu tại Nghị định 98/2020/NĐ-CP (Điều 6 khoản 5, Điều 25, Điều 26). Trong thời gian nghị quyết có hiệu lực, bán rượu không giấy phép có còn bị xử phạt không? (Lưu ý: nghị quyết **không** nhắc khoản 3 Điều 6 Nghị định 98/2020, mức phạt chung cho kinh doanh ngành, nghề có điều kiện mà không có giấy phép.)
- **Q14.** Luật Ban hành văn bản quy phạm pháp luật 64/2025/QH15 (sửa bởi 87/2025/QH15), Điều 4 liệt kê hệ thống văn bản; Điều 58 khoản 3 nói văn bản «có hiệu lực pháp lý cao hơn» được áp dụng. Thứ tự các khoản của Điều 4 có phải là thứ bậc dùng cho Điều 58 khoản 3 không? Luật và nghị quyết của Quốc hội (cùng khoản 2) có cùng hiệu lực không? Văn bản: `data/raw/congbao-603-604-64-2025-QH15.pdf`, `data/raw/congbao-955-956-87-2025-QH15.pdf`.
- **Q15.** Nghị quyết 66.18 ghi căn cứ Nghị quyết 206/2025/QH15 của Quốc hội, mà Điều 4 khoản 2 cho Chính phủ ban hành nghị quyết «để điều chỉnh một số quy định của luật» có thời hạn (`data/raw/congbao-849-850-206-2025-QH15.pdf`). Ba mục «không thực hiện» quy định của Luật 44 có thuộc phạm vi được phép đó không?
- **Q16–Q18** (ủy quyền giữa Luật 44 và các nghị định): xem `data/level2/alcohol-s2.md` mục 5.
- **Q19–Q20** (nội dung Nghị định 24/2020 điền vào Luật 44; Điều 13 dẫn chiếu Điều 12): xem `data/level2/alcohol-s2b.md` mục 5.

Việc quan hệ giữa luật và một nghị quyết có hiệu lực theo thời gian thuộc phạm vi Level 2, chưa làm trong dự án này. Mọi kết quả của công cụ chỉ xét **văn bản luật gốc**.

### 2. Quyết cách đọc luật ở các chỗ còn tranh cãi

Đây là phần quan trọng nhất. Với mỗi câu hỏi, ghi: cách đọc của bạn, và «chắc» / «không chắc».

| # | Câu hỏi | Chữ của luật |
|---|---|---|
| Q1 | Điều 5 khoản 11 («Kinh doanh rượu không có giấy phép hoặc không đăng ký»): vi phạm khi thiếu **một trong hai**, hay chỉ khi thiếu **cả hai**? (AI đang mã hóa theo cách «thiếu cả hai».) | «Kinh doanh rượu không có giấy phép hoặc không đăng ký» |
| Q2 | Điều 5 khoản 10, vế sau: «không bảo đảm chất lượng **và** không rõ nguồn gốc» thì cần cả hai điều kiện, hay một trong hai là đủ? | «nguyên liệu, phụ gia thực phẩm, chất hỗ trợ chế biến thực phẩm không bảo đảm chất lượng và không rõ nguồn gốc, xuất xứ» |
| Q3 | Điều 5 khoản 3: «cung cấp» có gồm việc **cho không, tặng** không? | «Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi» |
| Q4 | Điều 19 («Địa điểm không bán rượu, bia») chỉ cấm **bán**. Tặng rượu miễn phí tại phòng khám có bị Điều 19 cấm không? | Tiêu đề Điều 19; khoản 1 «Cơ sở y tế» |
| Q5 | Điều 19 khoản 6: cụm «trừ địa điểm được phép kinh doanh rượu, bia» chỉ thu hẹp lệnh cấm, hay còn **tạo ra quyền** bán ở địa điểm đó? | Điều 19 khoản 6 |
| Q6 | Điều 32 khoản 7 cấm *mở mới* điểm bán rượu, bia **để tiêu dùng tại chỗ** trong bán kính 100 m quanh cơ sở y tế, trường học. Một cửa hàng tạp hóa cách cổng bệnh viện 50 m bán một chai rượu mang về thì sao? | Điều 32 khoản 7 |
| Q7 | Điều 5 khoản 11 vế đầu chỉ nói «rượu», không nói «bia». Bán bia không giấy phép có bị khoản này cấm không? | Điều 2 khoản 1, 2 (định nghĩa rượu, bia riêng); Điều 5 khoản 11 |

### 3. (Tùy chọn) Trả lời độc lập 37 ca thử

37 tình huống ngắn nằm trong `docs/review/sale-group-cases.md`. **Tệp hiện tại đã được điền theo bản nháp của AI**, nên đừng dùng nó nếu bạn muốn trả lời độc lập. Bản **trống** lấy được bằng lệnh:

```
git show 3687e45:docs/review/sale-group-cases.md
```

Hoặc nhờ người giao repo xuất ra một tệp. Để độc lập, **đừng mở trước** `eval/cases/ai-draft.md`, `../../eval/cases/ai-draft.pdf` và `eval/cases/key.md`. Với mỗi ca chọn một: **cấm** / **bắt buộc** / **được phép** / **không biết** / **khoản này không điều chỉnh**.

### 4. Ghi kết quả

Tạo tệp `docs/review/ket-qua-doi-chieu-TEN-NGAY.md` (ví dụ `luu-tru-phieu-da-duyet.md#ket-qua-doi-chieu-Phong-2026-11-20`) gồm:

1. Tên người duyệt, ngày.
2. **Bạn có xem bản nháp của AI trước khi trả lời không?** (có / không / một phần.)
3. Mục 1: danh sách chỗ lệch chữ (nếu có), tình trạng hiệu lực của luật.
4. Mục 2: bảng Q1–Q7 và Q8–Q20 (mục Nghị quyết 66.18/2026/NQ-CP) với cách đọc, và «chắc» / «không chắc».
5. Mục 3 (nếu làm): danh sách `C01 cấm`, `C02 khoản này không điều chỉnh`, ...

Gửi lại tệp này cho người giao repo.

### Hiểu đúng kết quả của công cụ

- Công cụ chỉ báo «tìm thấy xung đột», «nhất quán trên phần đã mã hóa» hoặc «không biết». **Không bao giờ** là «văn bản này đúng».
- Hiện mới có **9 trong 141 khoản** của luật được mã hóa tay; phần dịch tự động bằng AI (`eval/translate/`) mới thử trên Điều 19 và Điều 5.
- Báo cáo ngày 2026-11-13 ghi người duyệt Phong nhưng **cả 37 hàng lấy theo bản nháp AI**, không phải trả lời độc lập. Vì thế ý kiến độc lập của bạn có giá trị hơn con số trong báo cáo đó.

<a id="huong-dan-tiep-theo"></a>

## Hướng dẫn tiếp theo cho Phong (cập nhật 2026-11-18)

Gửi Phong: cảm ơn tệp đối chiếu hôm 18/11 (`luu-tru-phieu-da-duyet.md#ket-qua-doi-chieu-Phong-2026-11-18`). Tệp này nói bạn cần làm gì tiếp, theo thứ tự. **Bạn không cần chạy code.** Chỉ cần đọc, đánh dấu ô, ghi lý do, rồi gửi lại.

### 0. Bạn đang ở đâu trong dự án (đọc 1 phút)

LexProof là công cụ kiểm tra xem các điều khoản trong **một văn bản luật** có mâu thuẫn nhau không. Đường đi:

```
chữ của luật → AI dịch thành "norm" (dữ liệu) → NGƯỜI DUYỆT (bạn) → máy kiểm tra → báo cáo
```

- **Norm** = một quy tắc đã viết thành dữ liệu: *cấm / bắt buộc / được phép* + *hành vi* + *khi nào áp dụng* + *ngoại lệ* + *điều khoản nguồn*.
- **Atom** = một dữ kiện đúng/sai dùng trong điều kiện, ví dụ «địa điểm là cơ sở y tế».
- **Tham số** = khái niệm mở mà máy **không** tự quyết (ví dụ «dành cho người chưa đủ 18 tuổi»).
- **Nhánh (i), (ii)** = cách gọi của dự án để tách một khoản dài thành các lệnh cấm ngăn bằng dấu «;». Luật gốc không có chữ «nhánh».
- Việc của bạn: xác nhận AI đã **đọc luật đúng chưa**. Máy chỉ kiểm logic trên dữ liệu; chỉ người đọc luật mới biết dữ liệu có đúng ý luật không. **Máy không bao giờ kết luận «văn bản đúng».**

Hiện **chưa có bản dịch AI nào được đưa vào thư viện chính**. Hai bản dịch (Điều 19 và Điều 5) đang chờ bạn duyệt.

### 1. Việc 1 (quan trọng nhất): điền hai phiếu duyệt bản dịch

Hai tệp (cùng thư mục `docs/review/`):

| Tệp | Số norm | Ghi chú |
|---|---|---|
| `luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-19` | 6 | Làm trước, đơn giản |
| `luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-5` | 20 | Có chỗ bạn đã nói AI sai (xem mục 1.3) |

#### 1.1 Cách điền (cho cả hai phiếu)

1. Mở **văn bản luật** trước: `eval/cases/ai-draft.pdf` (mục 2 có toàn văn 36 điều), hoặc bản chính thức của bạn. Đọc điều luật **trước khi** đọc phiếu.
2. Ở đầu phiếu điền 2 dòng, **chỉ sửa phần sau dấu hai chấm**:
   ```
   Người duyệt: Vũ Đức Phong
   Ngày duyệt (YYYY-MM-DD): 2026-11-19
   ```
3. Mỗi hàng của bảng **«1. Norm»**: so cột «Trích dẫn» và «Áp dụng khi» / «Ngoại lệ» với luật. Rồi ở cột **Quyết định** đổi **đúng một** ô `☐` thành `☒`:
   - Đồng ý → `☒ Chấp nhận<br>☐ Bác`
   - Không đồng ý → `☐ Chấp nhận<br>☒ Bác`, **và bắt buộc** ghi lý do ở cột cuối («Lý do»).
4. Bảng **«2. Giả định»**: mỗi giả định là một cách đọc luật mà AI tự chọn. `☒ Chấp nhận` nếu bạn đồng ý, `☒ Bác` nếu không.
5. Bảng **«3. Khoản để ngoài»**: những khoản AI không mã hóa. `☒ Đồng ý để ngoài` nếu hợp lý, `☒ Không đồng ý` nếu khoản đó đáng lẽ phải được mã hóa.
6. Giữ nguyên dấu `|` và số cột của bảng. Chỉ đổi ký tự `☐`/`☒` và điền chữ vào ô «Lý do». Đừng thêm hay xóa hàng. Nếu gõ sai định dạng, công cụ sẽ báo lỗi chứ không hỏng gì.
7. **Đừng chọn «Chấp nhận» chỉ để cho qua.** Chọn «Bác» khi không chắc cũng là câu trả lời đúng; công cụ được làm ra để chặn bản dịch sai.

> Dòng `sha256 bản dịch: ...` trong phiếu **đừng sửa**. Nó gắn phiếu với đúng bản dịch bạn đã đọc.

#### 1.2 Những chỗ tôi (Claude) nghi, bạn nên soi kỹ

**Phiếu Điều 19**
- Khoản 3: AI đọc «dành cho người chưa đủ 18 tuổi» bổ nghĩa cho cả bốn loại (chăm sóc, nuôi dưỡng, vui chơi, giải trí) và coi đó là **tham số mở**. Bạn đọc thế nào?
- Khoản 4: AI tách thành 5 loại địa điểm nối bằng «HOẶC». Có chấp nhận không?
- Khoản 6: ngoại lệ «trừ địa điểm được phép kinh doanh rượu, bia» áp dụng cho **cả danh sách** nơi làm việc. AI coi đó là **ngoại lệ thu hẹp lệnh cấm**, không phải quyền. (Trong tệp trước bạn từng đọc ngược lại: ngoại lệ **tạo ra quyền**. Nếu bạn vẫn nghĩ vậy, hãy bác giả định **A:6** (ở phiếu Điều 19) và ghi lý do. Đây là chỗ cần ý kiến thứ hai.)
- Giả định về **ngày hiệu lực 2020-01-01** (phiếu Điều 19 là A:2, phiếu Điều 5 là A:1): ngày này **có trong luật** ở **Điều 36 khoản 1**, chỉ là không nằm trong đoạn văn bản đưa cho AI. Đối chiếu Điều 36 rồi chấp nhận.

**Phiếu Điều 5**
- **Norm 5.11.1 (khoản 11, vế «không có giấy phép hoặc không đăng ký»)**: AI mã hóa là chỉ cấm khi thiếu **cả hai**. Bạn đã trả lời ở Q1 là thiếu **một trong hai** đã vi phạm. Vậy hãy **Bác** norm này, ghi lý do «thiếu một trong hai đã vi phạm», và **Bác** giả định **A:13** trong bảng 2 (giả định «chỉ cấm khi thiếu cả hai»). Hệ quả đã biết: bản dịch Điều 5 sẽ **không** vào thư viện ngay mà phải dịch lại. Đó là kết quả mong muốn, đừng cố sửa phiếu cho qua.
- **Norm 5.10.2 (khoản 10 nhánh (ii))**: AI đọc «không bảo đảm chất lượng **và** không rõ nguồn gốc» là cả hai. Bạn đã trả lời cùng cách: nên **Chấp nhận** norm này và giả định **A:12**.
- **Norm 5.7 và 5.11.1**: AI chỉ áp dụng cho **rượu**, không cho bia (vì luật chỉ nói «rượu»). Bạn đã đồng ý ở Q7 (giả định A:9 và A:14).
- **Norm 5.3a/b/c** (bán, cung cấp, khuyến mại cho người chưa đủ 18 tuổi): AI tách thành 3 norm riêng cho 3 hành vi. Kiểm tra «cung cấp» có gồm cho không (bạn đã trả lời có ở Q3). Giả định A:4 nói về việc tách này.
- **Norm 5.5 (khoản 5)**: điều kiện dài, có tham số «ngay trước giờ làm việc». Đọc kỹ cột «Áp dụng khi».
- **Norm 5.6** (lái xe có nồng độ cồn): AI coi mọi nồng độ lớn hơn 0 là vi phạm (giả định A:8). Đồng ý không?

Nếu một norm bạn bác mà chỉ vì **cách mã hóa** (không phải vì sai nghĩa luật), vẫn ghi rõ lý do để người sau biết.

#### 1.3 Phiếu mới (2026-11-20): bảng thuật ngữ

Tệp: **`docs/review/luu-tru-phieu-da-duyet.md#duyet-bang-thuat-ngu-44-2019-QH14`**, 15 hàng. Bảng thuật ngữ là danh sách các hành vi (act) và
khái niệm (atom) mà mọi điều của luật sẽ dùng **chung một tên**. Ví dụ, «cơ sở y tế» ở Điều 19 và ở một điều khác sẽ là
cùng một khái niệm. Nhờ vậy hệ thống so được các điều với nhau.

- Cách điền giống phiếu norm, nhưng mỗi hàng có **ba** lựa chọn: Chấp nhận / Bác / **Để sau**. Đổi đúng một `☐` thành `☒`;
  không xóa lựa chọn nào, không xóa dấu `|`. Bác thì phải ghi lý do.
- **Câu hỏi để quyết mỗi hàng:** mọi khoản ghi ở cột «Nguồn» có nói **cùng một thứ** như cột «Giải thích» không?
  Nếu một id gộp hai thứ khác nhau (ví dụ «bán» và «kinh doanh»), hãy bác.
- **Hàng có «KHÔNG có nguồn»:** đó là nhãn mà luật không nêu, do người mã hóa suy ra. Xem ghi chú bên cạnh và quyết
  xem có chấp nhận cách suy ra đó không.
- **`atom:do_con` (độ cồn)** hiện mới có hai dải (dưới 15 độ / từ 15 độ trở lên). Các Điều 12, 13, 15 dùng thêm ngưỡng
  5,5 độ. Nếu bạn thấy cần tách thành ba dải, chọn **Để sau** và ghi lý do.
- Phiếu này độc lập với ba phiếu norm Điều 5, 19, 15, vì các bản dịch đó chưa dùng bảng. Làm phiếu nào trước cũng được.
- Ghi chú về thứ tự cho sau này: khi một bản dịch **dùng** bảng, phải duyệt bảng **trước** rồi mới lập phiếu norm, vì
  phiếu norm ghim sha256 của bảng.

#### 1.4 Phiếu mới (2026-11-20): norm suy ra

Tệp: **`docs/review/luu-tru-phieu-da-duyet.md#duyet-norm-suy-ra-44-2019-QH14`**, 2 hàng. Một norm suy ra là một câu mà luật **không viết thẳng**,
nhưng người đọc có thể rút ra từ luật. Ví dụ: «có giấy phép thì được kinh doanh rượu» rút ra từ lệnh cấm ở Điều 5 khoản 11.
Điều 5 và Điều 15 chỉ so được với nhau qua những câu như vậy (ADR-0028).

- Ba lựa chọn giống phiếu bảng thuật ngữ: Chấp nhận / Bác / Để sau. Bác thì phải ghi lý do.
- **Câu hỏi để quyết mỗi hàng:** từ các khoản ở cột «Suy ra từ», người đọc luật cẩn thận có rút ra **đúng** câu này không?
  Phải đúng cả điều kiện và ngoại lệ: không rộng hơn, không hẹp hơn.
- **Máy đã thấy gì (chỉ để tham khảo; bạn tự quyết):**
  - D1 «có giấy phép thì được kinh doanh rượu» va chạm với Điều 5 khoản 12. Có giấy phép vẫn không được bán rượu giả,
    nhập lậu… Nếu bạn thấy D1 đúng nhưng thiếu ngoại lệ, chọn **Bác** và ghi ngoại lệ cần thêm vào cột lý do.
  - D2 «đủ điều kiện ở Điều 15 khoản 4 thì được kinh doanh» va chạm với Điều 5 khoản 11 trong tình huống đủ điều kiện nhưng
    **chưa có giấy phép**.
- **Hai lưu ý:**
  - Hai mục dùng các thuật ngữ trong bảng (mục 0 của phiếu), nên đọc phiếu bảng thuật ngữ trước.
  - Nghị quyết 66.18/2026/NQ-CP (từ 01/7/2026 đến hết 28/02/2027) tạm không thực hiện điều kiện của Điều 15 và vế giấy phép
    của Điều 5 khoản 11. Phiếu này hỏi về **chữ của Luật 44** như khi ban hành; nếu bạn thấy nghị quyết làm câu trả lời
    khác đi, ghi vào lý do.

### 2. Việc 2: các câu hỏi còn treo từ tệp của bạn

Trả lời ngắn vào một tệp mới (xem mục 4) cho các câu sau:

1. **Q4 và C37 mâu thuẫn:** ở Q4 bạn viết tặng rượu miễn phí tại phòng khám **không bị** Điều 19 cấm (không chắc), nhưng C37 (cùng tình huống) bạn trả lời **cấm**. Câu nào là ý của bạn?
2. **Ô «Đúng ý / Sai ý» ở C26, C28, C30, C35:** bạn ghi «khoản này không điều chỉnh» vào ô này (đáng lẽ chỉ ghi Đúng ý hoặc Sai ý). Ý bạn là **Đúng ý** cho cả 4 ca, đúng không?
3. **15 ca bạn trả lời «được phép»** (C02, C04, C06, C08, C10, C12, C15, C16, C20, C21, C23, C26, C28, C30, C34): bạn có ý là **luật cho phép rõ ràng**, hay chỉ là **không bị cấm / không có quy định cấm trong các khoản đã trích**? (Phiếu ca thử có quy định: «đừng ghi được phép chỉ vì không thấy lệnh cấm».)
4. **C34** bạn ghi «được phép» nhưng chọn «**Sai ý**». Bạn thấy câu hỏi của ca C34 sai ở chỗ nào?
5. **Q8–Q10 (Nghị quyết 66.18/2026/NQ-CP)**, xem `docs/review/huong-dan-doi-chieu.md`:
   - Q8: ba mục về luật rượu, bia nằm ở **phụ lục nào, mục nào** của PDF chính thức?
   - Q9: ngày bắt đầu của ba mục là **01/7/2026** hay **20/5/2026**?
   - Q10: trong thời gian nghị quyết có hiệu lực (đến hết **28/02/2027**), ca C24 (bán rượu không giấy phép) có còn bị cấm theo khoản 11 Điều 5 vế đầu không?
   (Tôi đã đọc PDF chính thức: ba mục có thật và nghị quyết chỉ có hiệu lực đến hết 28/02/2027, nhưng chữ PDF bị lỗi nhận dạng nên tôi chưa thấy tiêu đề phụ lục. Bạn mở PDF gốc tại vanban.chinhphu.vn, số 66.18/2026/NQ-CP, tìm cụm «kinh doanh rượu không có giấy phép».)

### 3. Việc 3 (nếu còn thời gian): nhờ người thứ hai

- **Q5** (ngoại lệ «trừ…» của Điều 19 khoản 6 chỉ thu hẹp lệnh cấm hay còn tạo quyền) cần **ý kiến thứ hai**, vì chỉ một người đọc thì chưa đủ để đổi bản mã hóa. Bạn nhờ thêm một người học luật đọc riêng và ghi tên họ vào tệp kết quả.

### 4. Cách gửi lại

Tạo tệp **`docs/review/luu-tru-phieu-da-duyet.md#ket-qua-doi-chieu-Phong-2026-11-19`** (đổi ngày nếu cần) gồm:

1. Tên, ngày; **bạn có xem bản nháp AI trước khi trả lời không** (có / không / một phần).
2. Trả lời các câu ở **mục 2**.
3. Nếu có người thứ hai: tên và ý kiến về Q5.
4. Chỗ nào trong hai phiếu bạn thấy khó hiểu hoặc phiếu có lỗi.

Cùng với **hai phiếu đã điền** (sửa trực tiếp trong `docs/review/luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-19` và `docs/review/luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-5`).

**Đẩy lên GitHub** (như lần trước, qua nhánh riêng). Trong thư mục `LexProof`:

```
git switch -c phong-review-2
git add docs/review/luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-19 docs/review/luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-5 docs/review/luu-tru-phieu-da-duyet.md#ket-qua-doi-chieu-Phong-2026-11-19
git commit -m "Phong: duyet ban dich Dieu 19 va Dieu 5, tra loi cau hoi treo"
git push -u origin phong-review-2
```

Nếu dùng GitHub Desktop thì chọn đúng ba tệp trên, đặt nhánh mới là `phong-review-2`, commit rồi publish. Nếu không dùng git, gửi ba tệp cho người phụ trách dự án.

**Sau khi bạn gửi:** người phụ trách (hoặc Claude) chạy `pipeline/promote.py`. Công cụ sẽ từ chối nếu phiếu thiếu hàng, thiếu lý do, hoặc bạn bác một giả định (khi đó AI phải dịch lại). Nếu hợp lệ, bản dịch Điều 19 sẽ vào thư viện kèm định lý Lean được kernel kiểm. Bạn **không** cần chạy gì.

### 5. Những điều KHÔNG làm

- Không sửa tệp `.lean`, `.py` hoặc các tệp `.json` (bản dịch). Nếu bản dịch sai, ghi vào phiếu (Bác + lý do).
- Không sửa dòng `sha256 bản dịch`.
- Không viết «đúng luật» hay «hợp pháp». Ghi: chấp nhận / bác / không chắc, kèm lý do.
- Không đoán ý người soạn luật. Chữ của luật không đủ để quyết thì ghi **«không chắc»** và nêu vì sao.

### 6. Bản đồ tệp (nếu bạn muốn xem thêm)

| Bạn muốn | Mở |
|---|---|
| Đọc toàn văn luật | `eval/cases/ai-draft.pdf` (mục 2) |
| Phiếu cần điền | `docs/review/luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-19`, `luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-5` |
| Bản dịch gốc của AI (JSON; không cần đọc, phiếu đã diễn giải) | `eval/translate/article19.llm.json`, `article5.llm.json` |
| Cách AI dịch lần này và nó sai chỗ nào | `eval/translate/RECORD.md` |
| Tệp đối chiếu cũ của bạn | `docs/review/luu-tru-phieu-da-duyet.md#ket-qua-doi-chieu-Phong-2026-11-18` |
| Hướng dẫn đối chiếu đầu tiên (Q1–Q10) | `docs/review/huong-dan-doi-chieu.md` |
| Mục tiêu, tiến độ, lộ trình | `docs/roadmap.md` |

Hiện dự án làm được gì và chưa làm được gì: `docs/roadmap.md`. Mới có 9 trong 141 khoản của luật được mã hóa tay, và độ đúng so với luật chỉ được kiểm bằng người đọc, tức bạn. Vì vậy ý kiến của bạn quan trọng hơn bất kỳ con số nào của máy.

<a id="chon-cach-doc-44-2019-QH14"></a>

## Phiếu chọn cách đọc: 44/2019/QH14, module Law44

Các hàng dưới đây là **các cách đọc thay thế nhau** của cùng một chỗ trong luật. Chấp nhận **nhiều nhất một** hàng (cách đọc đúng); bác các hàng sai, kèm lý do. Đổi `☐` thành `☒` ở đúng một ô mỗi hàng.

Bảng kết quả theo từng cách đọc: chạy `python pipeline/readings.py run data/readings/44-2019-QH14.json`.

Tệp cách đọc: `data/readings/44-2019-QH14.json`

sha256 tệp cách đọc: 90b3d2152328ad59cd8cebac6fb8dc433a02702eebd5eb3d07cef56f66005484

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-25

| Mã | Cách đọc | Thay đổi so với bản dịch đã duyệt | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|
| R:R0 | Theo đúng các bản dịch đã duyệt, không thêm gì: nếu một cặp xung đột hiện ra ở đây thì đó là mâu thuẫn theo chữ luật. (đề xuất bởi —) | không đổi gì | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |văn bản chưa tường minh, cần cơ quan ban hành làm rõ |
| R:R1 | Lệnh cấm tàng trữ, vận chuyển rượu, bia không bảo đảm chất lượng (Điều 5 khoản 12) chỉ nhắm việc nhằm mục đích kinh doanh; việc thu hồi theo Điều 32 khoản 4 không nhằm mục đích kinh doanh. (đề xuất bởi Claude (AI), 2026-11-25) | Điều 5:5.12.i.b: thêm điều kiện «nham_muc_dich_kinh_doanh»; Điều 5:5.12.i.c: thêm điều kiện «nham_muc_dich_kinh_doanh»; Điều 32:32.4: thêm điều kiện KHÔNG («nham_muc_dich_kinh_doanh») | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |Tiêu đề Điều 32 là "trách nhiệm của cơ sở kinh doanh rượu bia", vì vậy Điều 32 vẫn có điều kiện «nham_muc_dich_kinh_doanh» |
| R:R2 | Điều 5 khoản 12 có ngoại lệ ngầm cho việc đang thực hiện nghĩa vụ thu hồi theo Điều 32 khoản 4 (quy định riêng thắng quy định chung). Để nghĩa vụ suy ra (vận chuyển, tàng trữ) gắn với chính việc thu hồi, norm 32.4 được ghép thêm điều kiện «đang thu hồi»; đây là cách mô hình hóa, không phải chữ luật. (đề xuất bởi Claude (AI), 2026-11-25) | Điều 5:5.12.i.b:  thêm ngoại lệ «dang_thuc_hien_thu_hoi_theo_dieu_32_khoan_4»; Điều 5:5.12.i.c:  thêm ngoại lệ «dang_thuc_hien_thu_hoi_theo_dieu_32_khoan_4»; Điều 32:32.4: thêm điều kiện «dang_thuc_hien_thu_hoi_theo_dieu_32_khoan_4» | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau | |
