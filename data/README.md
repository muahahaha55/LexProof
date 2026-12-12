# data/ — tài liệu nguồn

Thư mục này giữ văn bản pháp luật **nguyên bản** tải từ nguồn chính thức, và
bản trích xuất văn bản từ chúng.

Quy ước:

- `data/raw/` — **không bao giờ sửa**. Đây là bản tải về nguyên trạng, dùng để
  đối chiếu và để tính lại hash.
- `data/extracted/` — bản trích xuất văn bản, là **tạo tác phái sinh**. Có thể
  tạo lại từ `raw/` bằng lệnh ghi trong bảng. Không phải nguồn chính thức.

Ngày tải: **2026-10-23** (UTC).

Quy trình đầy đủ từ thu thập tới dữ liệu đánh giá, và bước nào cần người: [`../docs/conventions.md`](../docs/conventions.md) mục 8.

---

## Luật Phòng, chống tác hại của rượu, bia số 44/2019/QH14

### data/raw/congbao-559-560-44-2019-QH14.pdf — **bản dùng chính**

| Mục | Giá trị |
|---|---|
| Nguồn | Công báo (Văn phòng Chính phủ), Số 559 + 560 ngày 17-7-2019 |
| URL | `https://congbaocdn.chinhphu.vn/CongBaoCP/VanBan/2019/6/29251/27285-1-2019559-56044-2019-qh14.pdf` |
| Ngày tải | 2026-10-23 |
| SHA-256 | `5378e35e7b06245a7503eaf7947e83f4bb21a27ae6caa91c2716da28efdfa8d1` |
| Kích thước | 438 100 byte |
| Định dạng | PDF, **17 trang**, **có lớp văn bản** (font nhúng TimesNewRomanPSMT) |
| Trích từ PDF? | Có — xem `data/extracted/` |

### data/raw/44.signed.pdf — bản ký số, giữ để đối chiếu

| Mục | Giá trị |
|---|---|
| Nguồn | Cổng TTĐT Chính phủ (`vanban.chinhphu.vn`, docid 197311) |
| URL | `https://datafiles.chinhphu.vn/cpp/files/vbpq/2019/07/44.signed.pdf` |
| Ngày tải | 2026-10-23 |
| SHA-256 | `32474ddfb5594840f5a56ec8b242ad75f85c54d5d2a94f937aabe28b12f35e07` |
| Kích thước | 932 027 byte |
| Định dạng | PDF, 14 trang, **ảnh quét (CCITT), KHÔNG có lớp văn bản** |
| Trích từ PDF? | **Không trích được** — `pdftotext` chỉ trả về 188 ký tự siêu dữ liệu chữ ký số. Muốn dùng bản này phải OCR, và OCR tiếng Việt rất dễ sai dấu. Vì vậy **không dùng** bản này làm nguồn văn bản |

### data/extracted/44-2019-QH14.txt — bản trích xuất

| Mục | Giá trị |
|---|---|
| Sinh ra từ | `data/raw/congbao-559-560-44-2019-QH14.pdf` |
| Lệnh | `pdftotext -enc UTF-8 -layout data/raw/congbao-559-560-44-2019-QH14.pdf data/extracted/44-2019-QH14.txt` |
| Công cụ | `pdftotext` (Xpdf/poppler) **version 4.00** |
| SHA-256 | `e0ca5a521ff91a604523bea006c082e38655855466f7bb2379414d36bf199752` |
| Kích thước | 43 702 byte / 32 937 ký tự Unicode |
| Mã hóa | UTF-8, chuẩn hóa **NFC**, không có dấu tổ hợp rời |

**Chất lượng trích xuất — đã kiểm:**

- **Không** có ký tự thay thế `U+FFFD`, không có mojibake.
- Dấu tiếng Việt đọc đúng trên mẫu kiểm (`nghiêm cấm`, `độ cồn`, `trẻ em`,
  `phụ nữ mang thai`).
- **Rủi ro còn lại**: đây là trích xuất từ PDF, không phải bản Word/HTML chính
  thức. PDF này *có* lớp văn bản nên rủi ro sai dấu thấp hơn hẳn OCR, nhưng
  **chưa đối chiếu từng chữ** với bản in. Trước khi một điều khoản được mã hóa
  vào `LexProof/Laws/`, **người duyệt phải đọc lại điều đó trên PDF gốc**.
- **Tạo tác đã biết**: dòng chạy trang của Công báo
  (`CÔNG BÁO/Số 559 + 560/Ngày 17-7-2019`) xen vào giữa nội dung ở **17 chỗ**,
  đúng chỗ sang trang. Các dòng này **không** thuộc văn bản luật và phải được
  bỏ khi phân đoạn. Không có tiêu đề `Điều N.` nào bị cắt ngang.

**Không tìm được bản Word/HTML chính thức.** Trang `congbao.chinhphu.vn` có
phát hành `.doc` cho một số luật, nhưng tôi không tìm được trang chi tiết của
luật này; `vbpl.vn` là ứng dụng JavaScript nên công cụ của tôi không đọc được.
Vì vậy phải dùng PDF, đúng theo thứ tự ưu tiên đã nêu (HTML > Word > PDF).

---

## Đối chiếu cấu trúc (STEP 3)

Đếm từ `data/extracted/44-2019-QH14.txt`:

| Hạng mục | Kỳ vọng (nguồn thứ cấp) | Đếm được | Kết quả |
|---|---|---|---|
| Số chương | 7 | **7** (I–VII) | **Khớp** |
| Số điều | 36 | **36** | **Khớp** |
| Dãy số điều | 1–36 liên tục | 1, 2, 3, …, 36 | **Khớp**, không thiếu |
| Số điều trùng lặp | 0 | **0** | **Khớp** |
| Số điều ngoài 1–36 | 0 | **0** | **Khớp** |
| Tiêu đề điều bị cắt qua trang | — | **0** | Không có |

Ngày hiệu lực ghi tại Điều 36 khoản 1: **01/01/2020** — khớp kỳ vọng.

Biên chương (theo dòng trong bản trích xuất):

| Chương | Tên | Các điều |
|---|---|---|
| I | Những quy định chung | 1–5 |
| II | Biện pháp giảm mức tiêu thụ rượu, bia | 6–14 |
| III | Biện pháp quản lý việc cung cấp rượu, bia | 15–20 |
| IV | Biện pháp giảm tác hại của rượu, bia | 21–25 |
| V | Điều kiện bảo đảm cho hoạt động phòng, chống tác hại của rượu, bia | 26–28 |
| VI | Quản lý nhà nước và trách nhiệm của cơ quan, tổ chức, cá nhân | 29–34 |
| VII | Điều khoản thi hành | 35–36 |

---

## Tình trạng hiệu lực (STEP 1) — tóm tắt

Kết luận chi tiết và các URL nguồn nằm trong
[`../docs/corpus.md#corpus-triage`](../docs/corpus.md#corpus-triage) mục 1. Tóm tắt:

- Luật ban hành 14/6/2019, hiệu lực **01/01/2020**.
- **Không tìm thấy** luật nào sửa đổi, thay thế hay bãi bỏ phần nội dung của
  Luật 44/2019.
- **Điều 35 khoản 1** của chính luật này sửa Luật Giao thông đường bộ
  23/2008/QH12; luật đó **đã bị bãi bỏ** bởi Luật 36/2024/QH15 (Điều 88 khoản 3)
  từ 01/01/2025, nên khoản sửa đổi đó đã **hết đối tượng**.
- **Chưa xác minh được** trường "tình trạng hiệu lực" trên `vbpl.vn` (trang là
  ứng dụng JavaScript, không đọc được bằng công cụ hiện có).

---

## Nghị định số 24/2020/NĐ-CP quy định chi tiết một số điều của Luật Phòng, chống tác hại của rượu, bia

Ngày tải: **2026-11-28**. Văn bản thứ hai của cụm Level 2 (ADR-0032); quan hệ với Luật 44: [`../docs/corpus.md#corpus-level2`](../docs/corpus.md#corpus-level2).

**Tình trạng (từ nguồn chính thức):** Cổng TTĐT Chính phủ, `https://vanban.chinhphu.vn/?pageid=27160&docid=199236`: số ký hiệu
24/2020/NĐ-CP, ban hành 24-02-2020, hiệu lực 24-02-2020, người ký Nguyễn Xuân Phúc. Điều 26 của chính nghị định ghi cùng ngày
hiệu lực. **Chưa tìm thấy** văn bản sửa đổi, thay thế; chưa rà soát hết (`vbpl.vn` vẫn không đọc được).

| Tệp `data/raw/` | Nguồn | SHA-256 | Kích thước | Ghi chú |
|---|---|---|---|---|
| `congbao-255-256-24-2020-ND-CP.pdf` — **bản dùng chính** | Công báo Số 255 + 256 ngày 03-3-2020, trang `https://congbao.chinhphu.vn/van-ban/nghi-dinh-so-24-2020-nd-cp-30796.htm` (liên kết tải PDF) | `716060524162b3cc0f2b71c575aef11ebbeaac91534fa4b701752213ef45bd7d` | 460 951 byte | PDF 20 trang, **có lớp văn bản** |
| `congbao-255-256-24-2020-ND-CP.doc` | cùng trang Công báo (liên kết tải `.doc`) | `e266b9e73d2b3a354f6a11d5b22b3bfe464b15f607b275eadd9a9554e2e5ad16` | 671 744 byte | Word 97–2003; dùng để đối chiếu chữ |
| `24-2020-ND-CP.signed.pdf` | Cổng TTĐT Chính phủ, `https://datafiles.chinhphu.vn/cpp/files/vbpq/2020/02/24.signed.pdf` | `b3760c3975400af18a346f0574ef05fd91c9a223810aabb5cfbf372d9ccfb5ef` | 1 070 365 byte | 18 trang, **ảnh quét**, `pdftotext` chỉ ra 158 ký tự; không dùng làm nguồn chữ |

**Bản trích xuất** `data/extracted/24-2020-ND-CP.txt`: lệnh
`pdftotext -enc UTF-8 -layout data/raw/congbao-255-256-24-2020-ND-CP.pdf data/extracted/24-2020-ND-CP.txt` (pdftotext 4.00),
SHA-256 `94c2b402ffae275f18a7c290629353da3f2c3c4980fce5c4cf09086e0b91adda`, 52 824 byte / 39 720 ký tự, NFC, không có `U+FFFD`.

**Đã kiểm (2026-11-28):**

- Cấu trúc: 5 chương (I–V), **27 điều**, đánh số 1–27 liên tục, không trùng.
- **Đối chiếu hai bản chính thức**: so từng từ bản trích từ PDF với bản `.doc` (đọc bằng `antiword -m UTF-8.txt`), sau khi bỏ dòng
  chạy trang: 8 121 và 8 122 từ, chỉ lệch ở (1) bố cục dòng số ký hiệu ở đầu văn bản, (2) 5 chỗ chữ «và» mà `antiword` giải mã hỏng
  thành `U+FFFD` (lỗi công cụ đọc `.doc`, không phải của văn bản), (3) một chữ «pic» của ảnh chữ ký trong `.doc`. **Không có chỗ lệch
  nào về chữ của nội dung.** Mức tin cậy của bản chữ vì vậy cao hơn Luật 44 (Luật 44 chưa có bản thứ hai để đối chiếu).
- **Tạo tác đã biết**: dòng chạy trang `CÔNG BÁO/Số 255 + 256/Ngày 03-3-2020` xen vào ở 20 chỗ sang trang; bộ phân đoạn phải bỏ.
  Tên Chương II in «RƯỢU, BlA» (chữ «l» thường thay «I»); lỗi có trong cả PDF lẫn `.doc`, tức lỗi của bản Công báo, giữ nguyên.

---

## Nghị quyết số 66.18/2026/NQ-CP phân quyền, cắt giảm, đơn giản hóa thủ tục hành chính, điều kiện kinh doanh

Ngày tải: **2026-11-28**. D3 của cụm Level 2 ([`../docs/corpus.md#corpus-level2`](../docs/corpus.md#corpus-level2)).

**Tình trạng (từ nguồn chính thức):** Cổng TTĐT Chính phủ, `https://vanban.chinhphu.vn/?pageid=27160&docid=218181`: số ký hiệu
66.18/2026/NQ-CP, ban hành 18-05-2026, hiệu lực 01-07-2026, người ký Phạm Thị Thanh Trà. Điều 7 của chính nghị quyết: hiệu lực từ
01/7/2026 **đến hết 28/02/2027**, trừ các phần nêu ở khoản 2 (từ 20/5/2026) và trường hợp ở khoản 4 (hết hiệu lực sớm).

| Tệp `data/raw/` | Nguồn | SHA-256 | Kích thước | Ghi chú |
|---|---|---|---|---|
| `congbao-301-66.18-2026-NQ-CP.pdf` — **bản dùng chính** | Công báo Số 301 ngày 02-06-2026, trang `https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6618-2026-nq-cp-469585.htm` (liên kết tải PDF) | `b2dfeff40762273f3d02f41d98ccacc358335fadfe0bd3f4eb27ef793be8a96e` | 7 895 047 byte | PDF 452 trang, **có lớp văn bản** (Word 2019); gồm nghị quyết, Phụ lục I.1–I.11, Phụ lục II |
| `congbao-301-66.18-2026-NQ-CP.docx` | cùng trang Công báo (liên kết tải `.docx`) | `c65df9bd52c10589ea51cc50ea7a36b8ba64d14470343e5d2e309c806b3f130f` | 887 706 byte | dùng để đối chiếu chữ |
| `66.18-nqcp-1.signed.pdf` | Cổng TTĐT Chính phủ, `https://datafiles.chinhphu.vn/cpp/files/vbpq/2026/5/66.18-nqcp-1.signed.pdf` | `45cbf5da445428891abb869e46e7fd88e884beb022efe0100a4a23d1dc3dbfbd` | 1 984 106 byte | 52 trang, **ảnh quét** (Kodak), không có lớp chữ; không dùng làm nguồn chữ |

**Không lưu** (ảnh quét, cùng nội dung với bản Công báo, tổng ~13 MB): `66.18-2.pdf` (180 trang, SHA-256 `c13f887f…b790`),
`66.18-3.pdf` (120 trang, `0a3e863c…a3c9`), `66.18-4ndcp.pdf` (100 trang, `925a3ce5…d0aa`), cùng thư mục `datafiles.chinhphu.vn/cpp/files/vbpq/2026/5/`.
Tổng số trang bốn tệp quét (52 + 180 + 120 + 100 = 452) bằng số trang bản Công báo.

**Bản trích xuất** `data/extracted/66.18-2026-NQ-CP.txt`: lệnh
`pdftotext -enc UTF-8 -layout data/raw/congbao-301-66.18-2026-NQ-CP.pdf data/extracted/66.18-2026-NQ-CP.txt` (pdftotext 4.00),
SHA-256 `dc1f542bdd0f53553ccec76b7ff9920dc2ea3bd582097c2f754cb37123b0e19c`, 1 147 032 byte / 877 309 ký tự, NFC, không có `U+FFFD`.

**Đã kiểm (2026-11-28):**

- Cấu trúc phần nghị quyết: 7 điều. Dòng chạy trang `CÔNG BÁO/Số 301/Ngày 02-06-2026` xuất hiện 452 lần (một lần mỗi trang).
- **Đối chiếu hai bản chính thức** (PDF và `.docx`, bỏ mọi khoảng trắng, bỏ dòng chạy trang): **trùng khít từng ký tự** ở bốn đoạn
  đã kiểm: toàn bộ Điều 1–7 (6 946 ký tự); Phụ lục I.2 tiểu mục 2.3 phần C (xử phạt, kinh doanh rượu); tiểu mục 3.1 phần B (thủ tục
  cấp phép rượu); tiểu mục 3.2 phần B (điều kiện kinh doanh rượu, gồm ba mục về Luật 44). Phần còn lại (bảng, biểu mẫu) lệch về bố
  cục, **chưa** đối chiếu chữ.
- Vị trí ba mục về Luật 44 (trả lời Q8 của `docs/review/huong-dan-doi-chieu.md` theo chữ, chờ người duyệt xác nhận): **Phụ lục I.2,
  Mục 3, Tiểu mục 3.2, phần B, các mục I, II, III**, Công báo trang 35–36.
- Phụ lục II (Công báo trang 428), hàng 26: Luật 44 được đề xuất sửa ở khoản 11 Điều 5, Điều 15, khoản 1 Điều 16 **và Điều 17**.

---

## Nghị định số 105/2017/NĐ-CP về kinh doanh rượu

Ngày tải: **2026-11-28**. D4 của cụm Level 2.

**Tình trạng:** trang Công báo `https://congbao.chinhphu.vn/van-ban/nghi-dinh-so-105-2017-nd-cp-24722/19252.htm` ghi ban hành
14/09/2017, hiệu lực 01/11/2017; Điều 40 khoản 1 của nghị định ghi cùng ngày hiệu lực, khoản 2 cho Nghị định 94/2012/NĐ-CP hết hiệu
lực. Đã được sửa bởi Nghị định 17/2020/NĐ-CP (mục dưới). Nghị quyết 66.18 tạm «không thực hiện» nhiều điều (corpus-level2 mục 1).
Có **dự thảo** nghị định thay thế (Bộ Công Thương, 11/2026; theo dõi, không đưa vào kho). **Chưa rà** các văn bản sửa khác (ví dụ
Nghị định 146/2025/NĐ-CP được Nghị quyết 66.18 nhắc tới cùng các điều của 105).

| Tệp `data/raw/` | Nguồn | SHA-256 | Kích thước | Ghi chú |
|---|---|---|---|---|
| `congbao-703-704-105-2017-ND-CP.pdf` — **bản dùng chính** | Công báo Số 703 + 704 ngày 25-9-2017, trang trên (liên kết tải PDF) | `e0b05e4e9bb969ff7ac6df591420dae1090579be8edd3974a058dd8ba1b024db` | 575 552 byte | PDF 39 trang, có lớp văn bản |
| `congbao-703-704-105-2017-ND-CP.doc` | cùng trang (liên kết tải `.doc`) | `504cf0d836ee9b81124b49fbb31e07dd1d07fa827c5ebaae363c791450e7a7ad` | 1 081 344 byte | Word 97–2003; đối chiếu chữ |

**Bản trích xuất** `data/extracted/105-2017-ND-CP.txt`: lệnh
`pdftotext -enc UTF-8 -layout data/raw/congbao-703-704-105-2017-ND-CP.pdf data/extracted/105-2017-ND-CP.txt` (pdftotext 4.00),
SHA-256 `40d88e01c59265d9d5e4970360a08f4c6cd822c36a51acaa56830825059dfbd4`, 79 116 ký tự, NFC, không có `U+FFFD`.

**Đã kiểm:** 5 chương, **41 điều** đánh số 1–41 liên tục (các «Điều 1, 2, 3» sau đó thuộc biểu mẫu giấy phép); 39 dòng chạy trang
`CÔNG BÁO/Số 703 + 704/Ngày 25-9-2017`. Đối chiếu PDF với `.doc` (đọc bằng `antiword -m UTF-8.txt`, thay 7 chỗ `U+FFFD` của
`antiword` bằng «và», «mà»; bỏ khoảng trắng): **toàn bộ Điều 1 đến hết Điều 41 trùng khít** (26 720 ký tự). Phụ lục biểu mẫu lệch bố
cục bảng, chưa đối chiếu chữ.

---

## Nghị định số 17/2020/NĐ-CP sửa đổi, bổ sung một số điều của các Nghị định liên quan đến điều kiện đầu tư kinh doanh thuộc lĩnh vực quản lý nhà nước của Bộ Công Thương

Ngày tải: **2026-11-28**. D5 của cụm Level 2 (sửa D4 ở Điều 16, Điều 17).

**Tình trạng:** Cổng TTĐT Chính phủ `https://vanban.chinhphu.vn/?pageid=27160&docid=199137` ghi ban hành 05-02-2020; trang Công báo
`https://congbao.chinhphu.vn/van-ban/nghi-dinh-so-17-2020-nd-cp-30717.htm` ghi hiệu lực 22/03/2020. Điều 21 của nghị định: hiệu lực
22/3/2020, **riêng các quy định về kinh doanh rượu có hiệu lực từ ngày ký** (khoản 3), tức 05/02/2020. Căn cứ ban hành có Luật Phòng,
chống tác hại của rượu, bia ngày 14/6/2019.

| Tệp `data/raw/` | Nguồn | SHA-256 | Kích thước | Ghi chú |
|---|---|---|---|---|
| `congbao-233-234-17-2020-ND-CP.pdf` — **bản dùng chính** | Công báo Số 233 + 234 ngày 22-02-2020, trang Công báo trên (liên kết tải PDF) | `855219e81515c2c4e9be2935c030ff629ddb5f187bf1bf12a1d7b29b0ef6392c` | 879 913 byte | PDF 88 trang, có lớp văn bản |
| `congbao-233-234-17-2020-ND-CP.doc` | cùng trang (liên kết tải `.doc`) | `3b403fb03c125e94261c7352663593fd83ef2867d9eddcd7bc81719c1913df55` | 1 671 168 byte | Word 97–2003; đối chiếu chữ |

**Bản trích xuất** `data/extracted/17-2020-ND-CP.txt`: lệnh
`pdftotext -enc UTF-8 -layout data/raw/congbao-233-234-17-2020-ND-CP.pdf data/extracted/17-2020-ND-CP.txt` (pdftotext 4.00),
SHA-256 `4d720889c11d4e282dc5a09995eb6668e98544e52e8737a04dde2c36c63f93f4`, 155 277 ký tự, NFC, không có `U+FFFD`.

**Đã kiểm:** 21 điều; 88 dòng chạy trang `CÔNG BÁO/Số 233 + 234/Ngày 22-02-2020`. Đối chiếu PDF với `.doc` như trên (29 chỗ `U+FFFD`
của `antiword` là «và», «nhà»): **Điều 16 và Điều 17** (phần sửa Nghị định 105, 9 404 ký tự) và **Điều 20** trùng khít. Phần sửa các
nghị định khác (điện lực, hóa chất, ô tô…) ngoài cụm, chưa đối chiếu.

---

## Nghị định số 98/2020/NĐ-CP xử phạt vi phạm hành chính trong hoạt động thương mại, sản xuất, buôn bán hàng giả, hàng cấm và bảo vệ quyền lợi người tiêu dùng, cùng hai văn bản sửa (17/2022/NĐ-CP, 24/2025/NĐ-CP)

Ngày tải: **2026-11-28**. D9 của cụm Level 2 (chế tài cho kinh doanh rượu; Nghị quyết 66.18 tạm ngừng một phần).

**Tình trạng (từ nguồn chính thức):**

| Văn bản | Trang chính thức | Ban hành / hiệu lực | Công báo |
|---|---|---|---|
| 98/2020/NĐ-CP | `https://vanban.chinhphu.vn/?pageid=27160&docid=200841`; `https://congbao.chinhphu.vn/van-ban/nghi-dinh-so-98-2020-nd-cp-31986.htm` | 26/8/2020 / **15/10/2020** (Điều 89 khoản 1; trang Công báo ghi hiệu lực «01/01/1900», là lỗi dữ liệu của trang) | 861 + 862 và 863 + 864 (10-9-2020) |
| 17/2022/NĐ-CP (Điều 3 sửa 98/2020) | `https://congbao.chinhphu.vn/van-ban/nghi-dinh-so-17-2022-nd-cp-36786.htm` | 31/01/2022 / 31/01/2022 (Điều 6 khoản 1: từ ngày ký) | 231 + 232 và 233 + 234 (15-02-2022) |
| 24/2025/NĐ-CP | `https://vanban.chinhphu.vn/?pageid=27160&docid=212837`; `https://congbao.chinhphu.vn/van-ban/nghi-dinh-so-24-2025-nd-cp-44269.htm` | 21/02/2025 / 21/02/2025 (Điều 4 khoản 1: từ ngày ký) | 375 + 376 (06-3-2025) |

Nghị quyết 66.18 (18/5/2026) còn dẫn 98/2020 «được sửa đổi, bổ sung tại Nghị định số 17/2022/NĐ-CP và Nghị định số 24/2025/NĐ-CP»,
tức tới ngày đó chưa bị thay. **Chưa rà** văn bản sửa hay thay thế sau 18/5/2026.

Mỗi văn bản dài hai số Công báo được giữ thành hai tệp, đúng như nguồn phát hành; không ghép.

| Tệp `data/raw/` | SHA-256 | Kích thước | Trang |
|---|---|---|---|
| `congbao-861-862-98-2020-ND-CP.pdf` | `b6f90b48d306e09f04e144e8424b821fa58b2f6cd21565370150bab5e1d06111` | 1 162 195 | 95 |
| `congbao-861-862-98-2020-ND-CP.doc` | `4cd17e4ad45d46d193cb87c47c2b20fcd7d14d24d61f027688f3ad5f5f4ee045` | 1 048 576 | — |
| `congbao-863-864-98-2020-ND-CP.pdf` | `5670ce9784bf7370e1751c897f4f9cf449588f0a1d529599ad240993ca9a2077` | 514 685 | 38 |
| `congbao-863-864-98-2020-ND-CP.doc` | `ba471d97acff50c46d3cec82aeb4eaded5ed3c47cebe87a74b924d45c2273ea2` | 770 048 | — |
| `congbao-231-232-17-2022-ND-CP.pdf` | `20f70bb3e7ab93d6747b2ef65c6644cb38f9ffeddcf9eb044141df32fcb3072f` | 1 139 454 | 95 |
| `congbao-231-232-17-2022-ND-CP.doc` | `b387800744cc03fca0eda218c17eb8de4774563798c5937aed068ef5c0e9e436` | 851 968 | — |
| `congbao-233-234-17-2022-ND-CP.pdf` | `79dd8b64a51e0eba44914bf60a69723b163657176d6e423646718b9a1acfd0a0` | 507 762 | 43 |
| `congbao-233-234-17-2022-ND-CP.doc` | `5e7bc0b4afe9c47190f47b8482764fab139c127e84b2390a4975e6740cb302d5` | 770 048 | — |
| `congbao-375-376-24-2025-ND-CP.pdf` | `ac2704bf0b6498ec15bbd9b26372c5d07e647899711dbd8c7c8267268748334c` | 606 856 | 37 |
| `congbao-375-376-24-2025-ND-CP.doc` | `90c6067a57ec27f051c7d6d336657660ca6ea9fa6d856a544d3847a876a44fb7` | 638 976 | — |

Mọi tệp tải từ liên kết «Tải về» trên trang Công báo của văn bản; PDF đều có lớp văn bản.

**Bản trích xuất** `data/extracted/congbao-<số>-<văn bản>-ND-CP.txt`, mỗi tệp PDF một tệp, lệnh
`pdftotext -enc UTF-8 -layout data/raw/<tệp>.pdf data/extracted/<tệp>.txt` (pdftotext 4.00); NFC, không có `U+FFFD`:

| Tệp `data/extracted/` | SHA-256 | Ký tự |
|---|---|---|
| `congbao-861-862-98-2020-ND-CP.txt` | `a7f7f2dcfe8823a1940fcde8c77427c8d8001a7dc8a46448193c72f0be8eb6ac` | 166 939 |
| `congbao-863-864-98-2020-ND-CP.txt` | `dd7a01307010f60bf152e0d47315841befb25f5608a15afa2637e35644a0350a` | 65 965 |
| `congbao-231-232-17-2022-ND-CP.txt` | `f273b1f01aaff2dce6d6878e7b256ea64157f0b2caecd2195a21dd72302c1b19` | 179 380 |
| `congbao-233-234-17-2022-ND-CP.txt` | `471be472339eae98b11068fd9785e4a1d845a6c6dce2060b3576331ef6d6d631` | 82 103 |
| `congbao-375-376-24-2025-ND-CP.txt` | `e3b2d5317dd9e9523af0ae3a0106b7fb57099edb4e12a7e3fc84f1ad309c0e4f` | 82 815 |

**Đã kiểm (2026-11-28):**

- 98/2020: 91 điều (1–91 liên tục, ghép hai phần). Dòng chạy trang có ở mọi trang trừ trang bìa đầu của mỗi phần (94/95, 38/38).
- **Đối chiếu PDF với `.doc`** (`antiword -m UTF-8.txt`, bỏ khoảng trắng, bỏ dòng chạy trang): trùng khít ở mọi đoạn về rượu đã
  kiểm: 98/2020 Điều 6, Điều 25–26, Điều 29–30, Điều 89; 17/2022 Điều 3 khoản 3 (sửa Điều 6) và khoản 21 (thay Điều 30), Điều 6;
  24/2025 từ Điều 2 tới hết Điều 4 khoản 1. Phần còn lại (ngoài cụm rượu) chưa đối chiếu.

---

## Nghị định số 90/2026/NĐ-CP quy định xử phạt vi phạm hành chính trong lĩnh vực y tế

Ngày tải: **2026-11-28**. D6 của cụm Level 2 (chế tài cho các hành vi uống, bán, khuyến mại, quảng cáo, tài trợ rượu, bia).

**Tình trạng:** Cổng TTĐT Chính phủ docid 217386 ghi ban hành 30/3/2026; trang Công báo
`https://congbao.chinhphu.vn/van-ban/nghi-dinh-so-90-2026-nd-cp-469243/63991.htm` (Công báo số 213 ngày 15-04-2026). Điều 115 của
nghị định: hiệu lực **15/5/2026**; từ ngày đó Nghị định 117/2020/NĐ-CP (xử phạt trong lĩnh vực y tế) và một số điều của 124/2021,
371/2025 hết hiệu lực. Căn cứ ban hành có Luật 44/2019/QH14. **Chưa rà** văn bản sửa sau ngày ban hành.

| Tệp `data/raw/` | SHA-256 | Kích thước | Ghi chú |
|---|---|---|---|
| `congbao-213-90-2026-ND-CP.pdf` — **bản dùng chính** | `84c946a8d3c7d8c0070d1e36d91255ee92c78a2237fb2bcfdc2f1f0426387cbb` | 1 308 000 byte | 156 trang, có lớp văn bản |
| `congbao-213-90-2026-ND-CP.docx` | `1d36bfa6e25cd4f36066d59cbe5e1badb8586a94395d860f54f028242aeeb69f` | 163 452 byte | đối chiếu chữ |

**Bản trích xuất** `data/extracted/90-2026-ND-CP.txt`: lệnh
`pdftotext -enc UTF-8 -layout data/raw/congbao-213-90-2026-ND-CP.pdf data/extracted/90-2026-ND-CP.txt` (pdftotext 4.00),
SHA-256 `a7167706ae26db2f16b9efeda52f44c446ec748aa1434c36a492d1f65f8f34ab`, 330 863 ký tự, NFC, không có `U+FFFD`.

**Đã kiểm:** 4 chương, **117 điều** đánh số liên tục; 156 dòng chạy trang `CÔNG BÁO/Số 213/Ngày 15-04-2026`. Đối chiếu PDF với
`.docx` (bỏ khoảng trắng, bỏ dòng chạy trang): **Điều 30 đến hết Điều 37** (các điều về rượu, bia, 6 048 ký tự) và đoạn từ Điều 115 khoản 1 tới câu đầu của Điều 116 trùng
khít. Phần còn lại chưa đối chiếu.

---

## Luật Ban hành văn bản quy phạm pháp luật số 64/2025/QH15, đã sửa bởi Luật số 87/2025/QH15

Ngày tải: **2026-11-28**. D0 của cụm Level 2: nguồn của quy tắc xử lý xung đột M1 (Điều 58 khoản 3), M2 (Điều 58 khoản 4), thứ bậc
văn bản (Điều 4, thay bởi 87/2025 Điều 1 khoản 1), và giới hạn «việc áp dụng pháp luật khác ... do Quốc hội quy định» (Điều 58 khoản 6).

| Văn bản | Trang chính thức | Ban hành / hiệu lực | Công báo |
|---|---|---|---|
| 64/2025/QH15 | `https://vanban.chinhphu.vn/?pageid=27160&docid=213327`; `https://congbao.chinhphu.vn/van-ban/luat-so-64-2025-qh15-44584.htm` | 19/02/2025 / **01/4/2025** (Điều 71 khoản 1; trang Công báo ghi hiệu lực 19/02/2025, khác chữ của luật); Luật 80/2015/QH13 hết hiệu lực (Điều 71 khoản 3) | 603 + 604 (26-3-2025) |
| 87/2025/QH15 | `https://vanban.chinhphu.vn/?pageid=27160&docid=214592`; `https://congbao.chinhphu.vn/van-ban/luat-so-87-2025-qh15-45526.htm` | 25/6/2025 / 01/7/2025 | 955 + 956 (22-7-2025) |

**Chưa rà** văn bản sửa sau 87/2025.

| Tệp `data/raw/` | SHA-256 | Kích thước | Trang |
|---|---|---|---|
| `congbao-603-604-64-2025-QH15.pdf` | `d5a4089a09896e990854145e95e79a35b00b161dc915cc5eb195cb3ded1c96fa` | 1 134 687 | 52 |
| `congbao-603-604-64-2025-QH15.doc` | `ae04cc50bf77779f1242f77edc21d5ce04ae58ba7048409c4d68adae8f987c3b` | 737 280 | — |
| `congbao-955-956-87-2025-QH15.pdf` | `272f77d4a5993a01e02da769243d0696bff235c503171a7a332c8ed77cefd412` | 308 099 | 14 |
| `congbao-955-956-87-2025-QH15.doc` | `39648812711046a3fff1bb9f1ff43be157041728fd9b522d2db35a058e0917e2` | 542 208 | — |

**Bản trích xuất** (lệnh `pdftotext -enc UTF-8 -layout data/raw/<tệp>.pdf data/extracted/<số>.txt`, pdftotext 4.00):
`64-2025-QH15.txt` SHA-256 `0aa5209e0b1b46295151943d17bd5dacfd29dcc0776dacc66d99ecb712e4eda3` (110 486 ký tự);
`87-2025-QH15.txt` SHA-256 `bcd20f8e85d49f2f5fe4b1264a4263cb2ac3be1258b08346c727c43c68582559` (28 995 ký tự, NFC). Không có `U+FFFD`.

**Đã kiểm:** 64/2025 có 72 điều, 52 dòng chạy trang. **Tạo tác đã biết:** bản trích 64/2025 **không** hoàn toàn NFC: 10 dòng có
dấu tổ hợp rời, có chỗ đặt sai vị trí (ví dụ dòng 527 «xây dưṇ g luâṭ»), do lớp chữ của chính PDF; không dòng nào thuộc Điều 4,
58, 71. Đối chiếu PDF với `.doc`: 64/2025 Điều 4, Điều 58, Điều 71 trùng khít; 87/2025 Điều 1 khoản 1 (Điều 4 mới) và câu hiệu lực
trùng khít.

---

## Nghị quyết số 206/2025/QH15 về cơ chế đặc biệt xử lý khó khăn, vướng mắc do quy định của pháp luật

Ngày tải: **2026-11-28**. D11 của cụm Level 2: **căn cứ** ghi ở đầu Nghị quyết 66.18/2026/NQ-CP; cho Chính phủ ban hành nghị quyết
«để điều chỉnh một số quy định của luật» trong một thời hạn (Điều 4 khoản 2).

**Tình trạng:** trang Công báo `https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-206-2025-qh15-45220.htm` (Công báo 849 + 850,
01-7-2025) ghi ban hành 24/06/2025, hiệu lực «24/06/2026». **Chữ của nghị quyết khác:** Điều 7 khoản 1 «có hiệu lực thi hành từ ngày
được thông qua đến hết ngày 28 tháng 02 năm 2027», và dòng cuối ghi thông qua ngày 24/6/2025. Dùng chữ của văn bản, không dùng
siêu dữ liệu của trang.

| Tệp `data/raw/` | SHA-256 | Kích thước | Ghi chú |
|---|---|---|---|
| `congbao-849-850-206-2025-QH15.pdf` | `6f958ec831a9bcc4708ad93fb8d3372b152cc2e8ba4706abffbe7e2bf828cdd8` | 385 742 | 8 trang, có lớp văn bản |
| `congbao-849-850-206-2025-QH15.doc` | `b180c9dca0401eb0b58e67e4462882b4e4b04f8387c89358e5b110448e30b1d0` | 491 520 | đối chiếu chữ |

**Bản trích xuất** `data/extracted/206-2025-QH15.txt` (cùng lệnh), SHA-256
`bb02de095da7b1b10183df352db8fbb2c5d02ac3cdfa75727dda7fcaceb15df0`, 16 789 ký tự, NFC, không có `U+FFFD`.

**Đã kiểm:** 7 điều. Đối chiếu PDF với `.doc` từ Điều 1 tới chữ ký: trùng khít, trừ một ký tự `U+FFFD` mà `antiword` sinh ở chỗ
xuống dòng trước chữ ký (không phải chữ của văn bản).

## Luật Bảo vệ dữ liệu cá nhân số 91/2025/QH15

Ngày tải: **2026-12-10**. Văn bản thứ hai của Level 1 (B2, người phụ trách dự án chọn ngày 2026-12-10).

**Tình trạng:** trang Công báo `https://congbao.chinhphu.vn/van-ban/luat-so-91-2025-qh15-45578/57730.htm` (Công báo Số 971 + 972
ngày 24-7-2025). Quốc hội thông qua 26/6/2025; Điều 38 khoản 1 ghi hiệu lực **01/01/2026** (trang cơ sở dữ liệu của Bộ Công an ghi
31/12/2025: không dùng, xem lưu ý cuối tệp). **Chưa rà** văn bản sửa đổi và văn bản quy định chi tiết.

| Tệp `data/raw/` | Nguồn | SHA-256 | Kích thước | Ghi chú |
|---|---|---|---|---|
| `congbao-971-972-91-2025-QH15.pdf` — **bản dùng chính** | trang trên (liên kết tải PDF) | `226dd6da66a6eea348e04db0f8c496d884021b730298991c6f6683720a0dfa2e` | 357 221 byte | PDF 25 trang, có lớp văn bản |
| `congbao-971-972-91-2025-QH15.doc` | cùng trang (liên kết tải `.doc`) | `0228aef1d7bb8d5ccbd8aff34a80afc988fc3b5f2ee82cbd334b28d3be6413ba` | 578 048 byte | Word 97–2003; đối chiếu chữ |

**Bản trích xuất** `data/extracted/91-2025-QH15.txt`: lệnh
`pdftotext -enc UTF-8 -layout data/raw/congbao-971-972-91-2025-QH15.pdf data/extracted/91-2025-QH15.txt` (pdftotext 4.00),
SHA-256 `f31657b43f7d1087af41c87f7fe0dbf1afbc854bcfe2ff07d5662fd7bfc8d9d3`, 56 172 ký tự, NFC, không có `U+FFFD`.

**Đã kiểm:** 5 chương, **39 điều** đánh số 1–39 liên tục; 25 dòng chạy trang `CÔNG BÁO/Số 971 + 972/Ngày 24-7-2025`. Đối chiếu PDF
với `.doc` (đọc bằng `antiword -m UTF-8.txt`, chuẩn hóa NFC, bỏ dòng chạy trang và số trang, bỏ khoảng trắng) từ Điều 1 tới câu
«Luật này được Quốc hội…»: 40 176 ký tự mỗi bên, **trùng khít** trừ 13 chỗ `U+FFFD` của `antiword`, cả 13 đều ứng với «à» trong PDF.

**Bản tách** `data/segmented/91-2025-QH15.json`: bộ tách chung của hệ thống web (`segment.segment` với mẫu chạy trang, mẫu kết
thúc chung, không bắt buộc chương, có mục), như `pipeline/web.py`. S1, S2, S3, S5 đạt; 39 điều, 170 khoản, 119 điểm; 1 đoạn không
đánh số nằm trong khoản (Điều 4 khoản 5: «Chính phủ quy định chi tiết khoản này.»); Điều 35 không chia khoản.

---

**Lưu ý chung về siêu dữ liệu trang:** đã gặp ba trang Công báo có ngày hiệu lực sai so với chữ văn bản (98/2020, 64/2025, 206/2025).
Ngày hiệu lực vào kho **chỉ** lấy từ điều hiệu lực của chính văn bản, ghi số điều.

---

## Mười luật cho phân tích nháp (eval/laws10), tải ngày 2026-12-12

Chọn và tải theo yêu cầu của người phụ trách dự án (2026-12-12): 10 luật khác lĩnh vực, có điều cấm và quyền, nghĩa vụ, chỉ dùng
cho **phân tích nháp** các điều chọn ở `eval/laws10/laws.json` (bảng thuật ngữ và bản dịch đều là nháp AI, chưa duyệt). Nguồn:
trang văn bản trên `congbao.chinhphu.vn`, liên kết tải PDF của trang (máy chủ `g7.cdnchinhphu.vn`). **Chưa rà** văn bản sửa đổi.
Luật 102/2016/QH13 (Trẻ em) bị loại vì PDF là ảnh quét; Luật 55/2010/QH12 (An toàn thực phẩm) bị loại vì bản trích dòng chạy
trang khác mẫu và nhiều khoản sát lề, bộ tách không tách đúng.

Bản trích `data/extracted/<số hiệu>.txt`: `pdftotext -enc UTF-8 -layout <pdf> -` (pdftotext 4.00), chuẩn hóa NFC, xuống dòng LF;
luật in trên hai số Công báo thì nối bản trích của hai PDF theo thứ tự số. Bản tách `data/segmented/<số hiệu>.json`: bộ tách chung
(`segment.segment`, như web, thêm `generic=True` cho hai trường hợp bố cục gặp ở đợt này: khối nối tiếp giữa hai số Công báo, và
tiêu đề điều sát lề). S1, S2, S3, S5 đạt cho cả 10, trừ ghi chú ở cột cuối.

| Văn bản | Tệp `data/raw/` | SHA-256 | Byte | Trang | Bản trích SHA-256 | Điều | Ghi chú |
|---|---|---|---|---|---|---|---|
| 09/2012/QH13 Luật Phòng, chống tác hại của thuốc lá (hiệu lực 2013-05-01) | `congbao-473-474-09-2012-QH13.pdf` | `03024c852d852e38e4ff711bfc0e76c5887378ddac31a18fc7f3c17b78785a33` | 308521 | 16 | `5b52f7fa561e4a9a1ec9ce2018517874958e2d871d788001cd8fe8ad69d18965` | 35 |  |
| 73/2021/QH14 Luật Phòng, chống ma túy (hiệu lực 2022-01-01) | `congbao-567-568-73-2021-QH14.pdf` | `da2beda0e8d055277926550d577595b18c8862bcff1d44cb2138fd864a81433a` | 537045 | 31 | `ba9b82af141127b40edbe54ee99f254770c3c2cf7824193eb44fb6953e292658` | 55 |  |
| 13/2022/QH15 Luật Phòng, chống bạo lực gia đình (hiệu lực 2023-07-01) | `congbao-909-910-13-2022-QH15.pdf` | `0307e1d0215584ed5df73ac68bfb20b560c318a7a6021ec7a3a6802cc353ff38` | 504743 | 33 | `0c26c4204ea84d5bf3dbfa92df9636c3573a762817c6ff47e20acb0a8d29fa79` | 56 |  |
| 19/2023/QH15 Luật Bảo vệ quyền lợi người tiêu dùng (hiệu lực 2024-07-01) | `congbao-865-866-19-2023-QH15.pdf` | `d9d8d76b585eaf81c5e59f51f2c309a7c1e3797ee2b165d4c2fd38d83ad50a19` | 622946 | 54 | `01925b94402909e55f776f2cb1351a7021fac7e0fe8736d73915cb79f9fdc0e1` | 80 |  |
| 20/2023/QH15 Luật Giao dịch điện tử (hiệu lực 2024-07-01) | `congbao-867-868-20-2023-QH15.pdf` | `2458d01d6453cd11ab7aaddbae36e988110754bcb53a59eda729987a63882914` | 514663 | 30 | `bcd5f85609a00427fdafa3392363a5480b8b1cbb4da11b95e2224c34c41fc54a` | 53 |  |
| 26/2023/QH15 Luật Căn cước (hiệu lực 2024-07-01) | `congbao-35-36-26-2023-QH15.pdf` | `8dc5ff166e941a70379516d69e3f4798f5ec859735e2e18b8bad86e831401a13` | 561074 | 30 | `0e3cff257b8befee8bea8a5139ece3d89516be9a248b92db73a8c07ca6cc51ef` | 46 |  |
| 36/2024/QH15 Luật Trật tự, an toàn giao thông đường bộ (hiệu lực 2025-01-01) | `congbao-977-978-36-2024-QH15.pdf` | `e83b092fd1e93a63d3082424bd63e7ad99afcf39ba3729f6d82ce19fe8b33690` | 782574 | 21 | `18e1157f3c54b5b0186baafcf2751dca163aadbd403f448e3a33938c772302c5` | 89 | phần 1/2 |
| 36/2024/QH15 Luật Trật tự, an toàn giao thông đường bộ (hiệu lực 2025-01-01) | `congbao-979-980-36-2024-QH15.pdf` | `55ba152f3abe925d9a75418c3e61bc0122824db41a0d2352053dbff2c6264f8c` | 751786 | 61 | ″ | ″ | phần 2/2 |
| 53/2024/QH15 Luật Phòng, chống mua bán người (hiệu lực 2025-07-01) | `congbao-1529-1530-53-2024-QH15.pdf` | `b572dcf9a40ae0846c1d5fbafe7364c0da98b1a7e113ac4f8a2fad3794112856` | 653695 | 14 | `76b055ea440d58181f9d01bf764197b6b3cc2fb57e400490d0b6a1a1342496ea` | 63 | phần 1/2 |
| 53/2024/QH15 Luật Phòng, chống mua bán người (hiệu lực 2025-07-01) | `congbao-1531-1532-53-2024-QH15.pdf` | `be9b13518697742c0065e048c90ca0c281425b84644bb1bc1aeb0ed11bc411d2` | 341288 | 18 | ″ | ″ | phần 2/2 |
| 55/2024/QH15 Luật Phòng cháy, chữa cháy và cứu nạn, cứu hộ (hiệu lực 2025-07-01) | `congbao-1535-1536-55-2024-QH15.pdf` | `1b1942dbf11e912a28ac2004d1f3cca3b6e7356796507dda7450ccf27a250462` | 429765 | 43 | `bae0991b6029156563f8fb5edf5c3324a26fa45ffae816fea5a6a49480b53794` | 55 | S3: Điều 53 khoản 3 chỉ có điểm d, đ (khoản sửa luật khác trích điểm) |
| 60/2024/QH15 Luật Dữ liệu (hiệu lực 2025-07-01) | `congbao-1523-1524-60-2024-QH15.pdf` | `d77fc7c76798697a4ee95c2e72d2c942d473f3a32947d752e51de398237af446` | 373063 | 23 | `c02b105ebca55ab7559a4a572bbf0862eafd74f6c651d77d2c321fc3a1cb25f7` | 46 |  |

Trang nguồn: 09/2012/QH13 `https://congbao.chinhphu.vn/van-ban/luat-so-09-2012-qh13-1875/11306.htm`; 13/2022/QH15 `https://congbao.chinhphu.vn/van-ban/luat-so-13-2022-qh15-38301.htm`; 19/2023/QH15 `https://congbao.chinhphu.vn/van-ban/luat-so-19-2023-qh15-39843.htm`; 20/2023/QH15 `https://congbao.chinhphu.vn/van-ban/luat-so-20-2023-qh15-39848.htm`; 26/2023/QH15 `https://congbao.chinhphu.vn/van-ban/luat-so-26-2023-qh15-40850.htm`; 36/2024/QH15 `https://congbao.chinhphu.vn/van-ban/luat-so-36-2024-qh15-42555.htm`; 53/2024/QH15 `https://congbao.chinhphu.vn/van-ban/luat-so-53-2024-qh15-43583.htm`; 55/2024/QH15 `https://congbao.chinhphu.vn/van-ban/luat-so-55-2024-qh15-43594.htm`; 60/2024/QH15 `https://congbao.chinhphu.vn/van-ban/luat-so-60-2024-qh15-43563.htm`; 73/2021/QH14 `https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-73-2021-qh14-33659.htm` (trang ghi nhầm loại «Nghị quyết»; PDF là Luật).
