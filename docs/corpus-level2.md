# Kho văn bản Level 2 — cụm «rượu, bia» quanh Luật 44/2019/QH14

> **Bản nháp do AI lập (2026-11-28), chưa ai duyệt.** Cột «quan hệ» và mục 3 là cách đọc của AI, không phải kết luận pháp lý.
> Số hiệu và ngày chỉ được coi là đã xác minh khi có nguồn chính thức ghi trong bảng; ô «chưa xác minh» thì không được dùng
> trong `Laws` (ADR-0032).

Level 2 là kiểm chứng và đề xuất xử lý mâu thuẫn, nhập nhằng **giữa** các văn bản. Thiết kế mở rộng `Core` cho Level 2 (ADR sắp
viết) phải dựa trên các quan hệ thật quan sát được trong kho này, không tự đặt ra. Kho chọn một cụm hẹp: mọi văn bản cùng điều chỉnh
các hành vi mà `Law44` đã mã hóa (uống, bán, quảng cáo, kinh doanh rượu, bia), để các xung đột chéo nằm trên các act đã có.

## 1. Danh mục văn bản

| # | Văn bản | Cấp, cơ quan | Ngày (ban hành / hiệu lực) | Quan hệ với Luật 44 | Xác minh | Trong `data/` |
|---|---|---|---|---|---|---|
| D1 | Luật 44/2019/QH14 Phòng, chống tác hại của rượu, bia | Luật, Quốc hội | 14/6/2019 / 01/01/2020 | gốc | có (`corpus-triage.md` mục 1) | có |
| D2 | Nghị định 24/2020/NĐ-CP quy định chi tiết một số điều của Luật Phòng, chống tác hại của rượu, bia | Nghị định, Chính phủ | 24/02/2020 / 24/02/2020 | quy định chi tiết Điều 9, 10, 12, 16, 26 (mục 2) | có: vanban.chinhphu.vn docid 199236; Điều 26 của văn bản | **có** (2026-11-28; `data/README.md`) |
| D3 | Nghị quyết 66.18/2026/NQ-CP phân quyền, cắt giảm, đơn giản hóa thủ tục hành chính, điều kiện kinh doanh | Nghị quyết, Chính phủ | 18/5/2026 / 01/7/2026 **đến hết 28/02/2027** | «không thực hiện» Điều 5 khoản 11, Điều 15, Điều 16 khoản 1 trong thời gian hiệu lực (Phụ lục I.2 Mục 3 Tiểu mục 3.2 phần B mục I–III); tự nhận ưu tiên về thủ tục hành chính, điều kiện kinh doanh (Điều 7 khoản 3) | có: vanban.chinhphu.vn docid 218181; **bản Công báo số 301 có lớp chữ**, hai bản PDF và `.docx` trùng khít ở các đoạn liên quan | **có** (2026-11-28) |
| D4 | Nghị định 105/2017/NĐ-CP về kinh doanh rượu | Nghị định, Chính phủ | 14/9/2017 / 01/11/2017 (đoạn trích của chinhphu.vn docid 191136, chưa mở trang) | ban hành **trước** Luật 44; điều kiện cấp phép mà Điều 15 khoản 5 giao Chính phủ quy định | có: Công báo 703 + 704; Điều 40 | **có** (2026-11-28) |
| D5 | Nghị định 17/2020/NĐ-CP sửa đổi các nghị định về điều kiện đầu tư kinh doanh thuộc Bộ Công Thương (Điều 16, 17 sửa D4) | Nghị định, Chính phủ | 05/02/2020 / 22/3/2020; **phần kinh doanh rượu từ 05/02/2020** (Điều 21 khoản 3) | sửa D4 sau khi Luật 44 có hiệu lực; căn cứ có Luật 44 | có: vanban.chinhphu.vn docid 199137; Công báo 233 + 234 | **có** (2026-11-28) |
| D6 | Nghị định 90/2026/NĐ-CP xử phạt vi phạm hành chính trong lĩnh vực y tế | Nghị định, Chính phủ | 30/3/2026 / 15/5/2026 | chế tài cho uống, bán, khuyến mại, quảng cáo, tài trợ rượu, bia (Điều 30–37); thay Nghị định 117/2020/NĐ-CP từ 15/5/2026; căn cứ có Luật 44 | có: Công báo số 213; Điều 115 | **có** (2026-11-28) |
| D9 | Nghị định 98/2020/NĐ-CP xử phạt vi phạm hành chính trong hoạt động thương mại, sản xuất, buôn bán hàng giả, hàng cấm và bảo vệ quyền lợi người tiêu dùng, đã sửa bởi Nghị định 17/2022/NĐ-CP và 24/2025/NĐ-CP | Nghị định, Chính phủ | 26/8/2020 / 15/10/2020; 17/2022: 31/01/2022; 24/2025: 21/02/2025 | chế tài cho kinh doanh rượu (Điều 6, 25, 26, 29, 30); D3 tạm «không thực hiện» Điều 6 khoản 5, Điều 25, Điều 26 khoản 1, 3, 4 (Phụ lục I.2 Tiểu mục 2.3 phần C) | có: Công báo 861–864/2020, 231–234/2022, 375–376/2025 | **có** (2026-11-28) |
| D10 | Nghị định 146/2025/NĐ-CP về phân quyền, phân cấp trong lĩnh vực công nghiệp và thương mại | Nghị định, Chính phủ | chưa xác minh | D3 dẫn Phụ lục VI của nó cùng các điều cấp phép sản xuất rượu công nghiệp của D4 | chỉ qua chữ của D3 | chưa |
| D11 | Nghị quyết 206/2025/QH15 về cơ chế đặc biệt xử lý khó khăn, vướng mắc do quy định của pháp luật | Nghị quyết, Quốc hội (cùng bậc với luật: D0 Điều 4 khoản 2) | 24/6/2025 / từ ngày thông qua **đến hết 28/02/2027** (Điều 7 khoản 1) | **căn cứ** của D3: cho Chính phủ ban hành nghị quyết «để điều chỉnh một số quy định của luật» có thời hạn (Điều 4 khoản 2) | có: Công báo 849 + 850; chữ của Điều 7 (trang Công báo ghi ngày hiệu lực sai) | **có** (2026-11-28) |
| D0 | Luật Ban hành văn bản quy phạm pháp luật 64/2025/QH15, đã sửa bởi Luật 87/2025/QH15 | Luật, Quốc hội | 64/2025: 19/02/2025 / 01/4/2025; 87/2025: 25/6/2025 / 01/7/2025 | nguồn của thứ bậc (Điều 4), M1 (Điều 58 k.3), M2 (Điều 58 k.4), giới hạn Điều 58 k.6 | có: Công báo 603 + 604/2025, 955 + 956/2025 | **có** (2026-11-28) |
| D7 | Luật 36/2024/QH15 Trật tự, an toàn giao thông đường bộ | Luật, Quốc hội | 2024 / 01/01/2025 (theo `corpus-triage.md`) | cùng hành vi: người điều khiển phương tiện có nồng độ cồn (Luật 44 Điều 5 khoản 6, Điều 21); cùng cấp, ban hành sau | một phần | chưa |
| D8 | Luật Quảng cáo, đã sửa bởi Luật 75/2025/QH15 | Luật, Quốc hội | Luật 75/2025: chưa ghi ngày | cùng hành vi: quảng cáo rượu, bia (Luật 44 Điều 12, 13); số hiệu luật gốc **chưa xác minh** | một phần (bản ký số 75/2025 trong `corpus-triage.md`) | chưa |

**Theo dõi, không đưa vào kho:** dự thảo nghị định của Bộ Công Thương (11/2026) bãi bỏ điều kiện kinh doanh rượu. Dự thảo không có
hiệu lực; khi được ban hành thì thành một dòng mới.

## 2. Bản đồ ủy quyền: Luật 44 giao Chính phủ quy định gì, văn bản nào đã quy định

Tám chỗ Luật 44 viết «Chính phủ quy định» (đọc từ `data/extracted/44-2019-QH14.txt`). Một chỗ ủy quyền không có văn bản nhận là
**dẫn chiếu treo giữa văn bản**, tức bản Level 2 của lỗi dẫn chiếu treo ở Level 1.

| Luật 44 | Nội dung giao | Văn bản nhận | Ghi chú cho `Law44` |
|---|---|---|---|
| Điều 9 khoản 2 | trách nhiệm thông tin, giáo dục, truyền thông | D2 Điều 14 | Điều 9 không mã hóa |
| Điều 10 khoản 7 | «các địa điểm công cộng» không được uống | D2 Điều 3 (công viên, nhà chờ xe buýt, rạp, nhà hát, cơ sở văn hóa, thể thao; mỗi mục có ngoại lệ riêng) | hiện là mục `notEncoded` vì nội dung nằm ở văn bản khác; **có D2 thì mã hóa được** |
| Điều 12 khoản 3 điểm c | «trường hợp khác theo quy định của Chính phủ» được quảng cáo 18–21 giờ | D2 Điều 5 khoản 1 (quảng cáo của đơn vị tài trợ tại giải thể thao khu vực, châu lục, thế giới tổ chức tại Việt Nam, phát trực tiếp) | điền atom `thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21` |
| Điều 12 khoản 6 (chi tiết điểm d khoản 3) | kích thước, khoảng cách quảng cáo ngoài trời | D2 Điều 5 khoản 2 (200 m tới cơ sở mầm non, phổ thông, nơi dành cho người chưa đủ 18; 100 m tới cơ sở giáo dục nghề nghiệp, đại học; trừ biển hiệu) | điền atom `vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can`; D2 thêm **cơ sở giáo dục nghề nghiệp, đại học** |
| Điều 12 khoản 6 (chi tiết khoản 4) | cảnh báo trong quảng cáo | D2 Điều 5 khoản 3 (ba câu cảnh báo, tốc độ đọc, ≥ 10% diện tích) | điền atom `quang_cao_co_canh_bao_tac_hai_ruou_bia` |
| Điều 12 khoản 6 (chi tiết khoản 5) | chặn lọc, kiểm soát tuổi khi quảng cáo trên mạng | D2 Điều 5 khoản 4 | điền atom `co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap` |
| Điều 15 khoản 5 | chi tiết Điều 15; quản lý kinh doanh rượu dưới 5,5 độ | D4, D5 (chưa xác minh); D3 tạm «không thực hiện» Điều 15 | — |
| Điều 16 khoản 3 | biện pháp ngăn người chưa đủ 18 tuổi mua qua thương mại điện tử | D2 Điều 6 | điền atom `thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia` |
| Điều 26 khoản 3 | nội dung chi, mức chi | D2 Chương III (Điều 7–13) | Điều 26 không mã hóa |
| Điều 28 khoản 3 | xử phạt vi phạm hành chính | D6? (chưa xác minh) | — |

Năm atom mà `Law44` hiện để mở (do «văn bản khác» quy định) có nội dung trong D2. Đây là loại quan hệ Level 2 đầu tiên: **văn bản cấp
dưới điền tham số mà văn bản cấp trên để mở**.

## 3. Các loại quan hệ quan sát được (đầu vào cho ADR thiết kế Level 2)

| Loại | Ví dụ trong kho | Việc Level 2 phải làm |
|---|---|---|
| R1 Điền tham số mở | D2 Điều 5 khoản 1–4 điền atom của Luật 44 Điều 12 | thay atom mở bằng điều kiện của văn bản dưới; kiểm văn bản dưới không làm rộng hay hẹp hơn phạm vi được giao |
| R2 Mở rộng danh mục | D2 Điều 3 thêm địa điểm cho Luật 44 Điều 10 khoản 7, mỗi địa điểm có ngoại lệ riêng; D2 Điều 5 khoản 2 thêm loại cơ sở mốc | danh mục của luật cộng danh mục nghị định; ngoại lệ của nghị định chỉ áp cho phần nghị định thêm hay cho cả luật? (câu hỏi cho chuyên gia) |
| R3 Chuyển tiếp theo thời gian | D2 Điều 3 khoản 1 (nhà hàng trong công viên đã có phép **trước** ngày D2 có hiệu lực); D2 Điều 5 khoản 2 và khoản 4 điểm c (quảng cáo đã có thì giữ tới hết hợp đồng); D2 Điều 6 khoản 4 (hạn 30/6/2020) | tình huống phải có thời điểm; norm có ngày bắt đầu, ngày kết thúc |
| R4 Văn bản cấp dưới tạm ngừng văn bản cấp trên, có thời hạn | D3 (nghị quyết của Chính phủ) «không thực hiện» Điều 5 khoản 11, Điều 15, Điều 16 khoản 1 của Luật 44 từ 01/7/2026 đến 28/02/2027, và tự nhận ưu tiên | thứ bậc thông thường nói luật thắng; D3 nói D3 thắng. Công cụ **không quyết** chuyện này: báo là mâu thuẫn thứ bậc kèm căn cứ hai bên; căn cứ cho phép D3 làm vậy (nếu có) phải tìm và đọc |
| R5 Văn bản cấp dưới ban hành trước văn bản cấp trên | D4 (2017) quy định điều kiện mà Luật 44 (2019) giao | nghị định cũ còn áp dụng tới đâu khi luật mới ra; cần ngày ban hành, không chỉ ngày hiệu lực |
| R6 Cùng cấp, cùng hành vi | D7 với Luật 44 Điều 5 khoản 6, Điều 21; D8 với Luật 44 Điều 12, 13 | luật sau thắng luật trước khi cùng cấp và khác nhau; nếu không rõ có khác nhau không thì là nhập nhằng |
| R7 Chế tài | D6 với các hành vi Luật 44 cấm | hành vi bị cấm mà không có chế tài, hay bị phạt mà không bị cấm: báo riêng, không phải mâu thuẫn |

R4 chính là ca C24 đã treo từ Level 1 (bán rượu không giấy phép trong thời gian D3 có hiệu lực).

## 4. Việc kế tiếp với kho

1. ~~Tải và kiểm D3, D4, D5, D6, D9~~ (xong 2026-11-28, `data/README.md`). D0, D11 cũng xong. Còn D10 theo cùng quy ước: nguồn chính thức, sha256,
   trích xuất, đếm cấu trúc, đối chiếu hai bản nếu có. D9 cần ba văn bản (gốc và hai lần sửa).
2. Với D6, D7, D8 chỉ lấy các điều chạm tới hành vi rượu, bia; ghi rõ phần lấy và phần bỏ.
3. Phân đoạn D2 bằng `pipeline/segment.py` khi bộ phân đoạn nhận được nghị định (chưa thử).
4. Lập danh sách điểm giao cụ thể (cặp điều khoản giữa hai văn bản trên cùng act) để chuyên gia đánh giá; đây là bộ ca Level 2.
5. Viết ADR thiết kế Level 2 từ mục 3.

## 5. Quan sát từ D3, D4, D5 (2026-11-28, AI đọc, chưa ai duyệt)

Mỗi mục dưới đây là **chữ của văn bản** kèm vị trí; phần «việc cho Level 2» là đề xuất. Không mục nào là kết luận pháp lý.

1. **Phạm vi của ưu tiên tự khai báo (M4) hẹp hơn đã ghi.** D3 Điều 7 khoản 3 chỉ cho D3 ưu tiên khi «quy định **về thủ tục hành
   chính, điều kiện kinh doanh**» của D3 khác văn bản khác. Mục I của tiểu mục 3.2 phần B tạm ngừng khoản 11 Điều 5 Luật 44, là một
   **điều cấm** chứ không phải một thủ tục hay một điều kiện, dù được xếp vào mục «cắt giảm điều kiện đầu tư kinh doanh». Việc cho
   Level 2: M4 phải mang **phạm vi** (loại quy định nó phủ), không phải một cờ ưu tiên chung. Câu hỏi cho chuyên gia: Q11 dưới.
2. **Hai ngày kết thúc, không phải một.** D3 Điều 7 khoản 1 cho ngày hết hạn 28/02/2027; khoản 4 cho một mục của D3 hết hiệu lực
   **sớm hơn**, từ ngày một văn bản khác «có quy định về **thủ tục hành chính** liên quan» có hiệu lực trong khoảng từ ngày ký tới
   28/02/2027. Khoản 4 chỉ nói thủ tục hành chính, khoản 3 nói cả thủ tục lẫn điều kiện. Việc cho Level 2 (I2): ngày kết thúc của
   một đơn vị bị tạm ngừng là `min(28/02/2027, ngày hiệu lực của văn bản thay thế)`, và văn bản thay thế được nhận diện bằng quan hệ
   có nguồn, không đoán. Ngày bắt đầu của ba mục về Luật 44 là **01/7/2026**: khoản 2 chỉ đưa phần B, E **tiểu mục 2.1** Phụ lục I.2
   về 20/5/2026, mà ba mục này ở tiểu mục 3.2 (trả lời Q9 theo chữ, chờ người duyệt xác nhận).
3. **D3 cũng tạm ngừng chế tài.** Tiểu mục 2.3 phần C «không thực hiện» quy định xử phạt về kinh doanh rượu ở Điều 6 khoản 5,
   Điều 25, Điều 26 của D9. Ca C24 (bán rượu không giấy phép khi D3 có hiệu lực) vì vậy chạm **ba** văn bản: Luật 44 (cấm), D3 (tạm
   ngừng điều cấm và tạm ngừng chế tài), D9 (chế tài). Đây là đầu vào cho Q10 và cho «chế tài lệch» (ADR-0035 mục 4).
4. **Văn bản tạm ngừng kèm danh sách sửa đổi.** D3 Phụ lục II hàng 26 đề xuất sửa Luật 44 ở khoản 11 Điều 5, Điều 15, khoản 1
   Điều 16 **và Điều 17**; Điều 5 khoản 1 điểm b giao bảo đảm văn bản sửa có hiệu lực trước 01/3/2027. Điều 17 có trong danh sách
   sửa nhưng **không** có trong danh sách tạm ngừng. Việc cho Level 2: «đề xuất sửa» **không** phải quan hệ có hiệu lực (không đổi
   norm nào); chỉ ghi như dữ liệu theo dõi, như dự thảo.
5. **Nghị định cũ được sửa để theo luật mới (R5 có lời giải).** D4 (2017) ra trước Luật 44 (2019); D5 sửa D4, có căn cứ Luật 44, và
   phần về rượu có hiệu lực từ ngày ký 05/02/2020, khác ngày hiệu lực chung 22/3/2020 của D5. Việc cho Level 2: khoảng hiệu lực phải
   gắn được với **từng đơn vị** của văn bản sửa, không chỉ với cả văn bản (ADR-0035 mục 2 đã có).
6. **D4 làm rõ «giấy phép hoặc đăng ký».** D4 Điều 4 khoản 2 (sửa bởi D5 Điều 16 khoản 1): rượu từ 5,5 độ trở lên phải có **giấy
   phép** khi sản xuất, phân phối, bán buôn, bán lẻ; bán tiêu dùng tại chỗ và kinh doanh rượu dưới 5,5 độ phải **đăng ký**. Tức
   nghĩa vụ là giấy phép **hay** đăng ký **tùy loại hoạt động**. `Law44` hiện mã hóa khoản 11 Điều 5 nhánh (i) là «thiếu giấy phép
   **hoặc** thiếu đăng ký đã vi phạm», theo quyết định của người duyệt ngày 20/11/2026; cách đọc «chỉ cần hình thức mà loại hình đó
   phải có» đã bị bác (ghi chú ở `Laws/Law44.lean`). Chữ của D4 gần với cách đọc đã bị bác. Ở Level 1 điều này không đổi gì (người
   đọc Luật 44 nguyên văn); ở Level 2 đây là **ứng viên X7/R1**: luật và nghị định có thể cho hai cấu trúc nghĩa vụ khác nhau. Đưa lại
   cho người duyệt cùng chữ của D4; **không** sửa `Law44` khi chưa có quyết định mới.

Câu hỏi mới cho chuyên gia (thêm vào phiếu khi gửi lần sau):

- **Q11.** Mục I tiểu mục 3.2 phần B D3 («không thực hiện» khoản 11 Điều 5 Luật 44) có nằm trong phạm vi ưu tiên của D3 Điều 7
  khoản 3 («quy định về thủ tục hành chính, điều kiện kinh doanh») không?
- **Q12.** Nếu trước 28/02/2027 có văn bản sửa **điều kiện kinh doanh** rượu (không phải thủ tục) có hiệu lực, các mục tạm ngừng
  tương ứng của D3 có hết hiệu lực sớm theo D3 Điều 7 khoản 4 không, khi khoản 4 chỉ nói «thủ tục hành chính»?
- **Q13.** Trong thời gian D3 có hiệu lực, hành vi kinh doanh rượu không giấy phép có còn bị xử phạt theo D9 không, khi D3 tiểu mục
  2.3 phần C tạm ngừng các điều xử phạt tương ứng?

## 6. Bản đồ chế tài: Luật 44 Điều 5 với D6, D9 (2026-11-28, AI đọc, ứng viên)

Đầu vào cho «chế tài lệch» (ADR-0035 mục 4, báo riêng) và ý tưởng I7. Chỉ xét **trong kho**: «không thấy chế tài» nghĩa là không
thấy trong D6, D9, không phải là không có chế tài ở văn bản khác (giao thông, quảng cáo, an toàn thực phẩm chưa vào kho).

| Luật 44 Điều 5 | Chế tài thấy trong kho | Ghi chú |
|---|---|---|
| k.1 xúi giục, kích động, lôi kéo, ép buộc uống | D6 Điều 30 k.2 điểm b; k.3 điểm b | — |
| k.2 người chưa đủ 18 tuổi uống | D6 Điều 30 k.1: **cảnh cáo**, chỉ người từ đủ 16 đến dưới 18 | dưới 16 tuổi: không thấy chế tài (có thể do giới hạn tuổi bị xử phạt hành chính; chưa kiểm luật xử lý vi phạm hành chính) |
| k.3 bán, cung cấp, khuyến mại cho người chưa đủ 18 | D6 Điều 31 k.1 điểm a; Điều 32 k.1 | — |
| k.4 dùng lao động chưa đủ 18 trong sản xuất, mua bán | D6 Điều 35 k.2 điểm a (**mua, bán**; 10–15 triệu); D9 Điều 30 k.2 điểm b, bản 17/2022 (**sản xuất, mua bán**; 3–5 triệu) | **ứng viên chồng chế tài**: cùng hành vi «mua, bán» có hai mức phạt ở hai nghị định cùng cấp, cùng có hiệu lực từ 15/5/2026 |
| k.5 uống ngay trước, trong giờ làm việc (liệt kê chủ thể) | D6 Điều 30 k.3 điểm a | D6 không lặp lại danh sách chủ thể; phạm vi có thể rộng hơn điều cấm (ứng viên X6, cần chuyên gia) |
| k.6 điều khiển phương tiện có nồng độ cồn | không thấy trong kho | thuộc văn bản xử phạt giao thông, chưa vào kho |
| k.7 quảng cáo rượu từ 15 độ | không thấy trong kho | D6 Điều 33 chỉ phạt quảng cáo rượu dưới 15 độ và bia; văn bản xử phạt về quảng cáo chưa vào kho |
| k.8 thông tin sai sự thật về ảnh hưởng tới sức khỏe | D6 Điều 36 k.3 (10–15 triệu); D9 Điều 29 (thương nhân rượu; 0,5–1 triệu dưới 5,5 độ, 10–20 triệu từ 5,5 độ); D6 Điều 35 k.2 điểm b (thông tin về sản phẩm) | **ứng viên chồng chế tài**, như k.4 |
| k.9 khuyến mại rượu, bia từ 15 độ | D6 Điều 32 k.2, k.3 | — |
| k.10, k.12 nguyên liệu, hàng giả, nhập lậu | chưa kiểm (D9 Chương II Mục 2–3 và văn bản an toàn thực phẩm) | — |
| k.11 nhánh (i) kinh doanh rượu không giấy phép, không đăng ký | D9 Điều 6 k.3 (chung cho ngành nghề có điều kiện), k.5 (gấp đôi cho sản xuất công nghiệp, phân phối, bán buôn rượu); Điều 25 (không đăng ký); Điều 26 k.1 (nhập khẩu) | D3 tạm ngừng điều cấm **và** Điều 6 k.5, Điều 25, Điều 26 k.1; **không** tạm ngừng Điều 6 k.3. Còn phạt theo Điều 6 k.3 không, tùy rượu còn là «ngành, nghề đầu tư kinh doanh có điều kiện» trong thời gian D3 (Luật Đầu tư, chưa vào kho). Đây là Q13 cụ thể hơn |
| k.11 nhánh (ii) bán bằng máy bán hàng tự động | D9 Điều 30 k.2 điểm a (bản 17/2022) | — |

Quan sát thêm:

1. **Dẫn chiếu theo mô tả, đích đổi theo thời gian.** D9 Điều 30 k.3 (bản 17/2022) giao các vi phạm «về khuyến mại, bán, cung cấp
   rượu bia» cho «Nghị định của Chính phủ về xử phạt vi phạm hành chính trong lĩnh vực y tế», không nêu số. Đích là Nghị định
   117/2020 tới hết 14/5/2026, là D6 từ 15/5/2026 (D6 Điều 115). Việc cho Level 2 (I4, X5): quan hệ `cites` phải cho phép đích
   **theo mô tả**, phân giải tại thời điểm `t` bằng dữ liệu có nguồn; nếu tại `t` không có văn bản nào khớp thì là dẫn chiếu treo.
2. **Chế tài dẫn tới giấy phép bị tạm ngừng.** D6 Điều 31 k.4 cho tước giấy phép phân phối, bán buôn, bán lẻ rượu; D3 tiểu mục 3.1
   phần B tạm «không thực hiện» thủ tục cấp các giấy phép đó. Trong thời gian D3, một thương nhân mới có thể không có giấy phép nào
   để bị tước. Ứng viên X5 (đích của chế tài không tồn tại tại `t`), báo riêng.
3. 17/2022 đã **bỏ** khỏi D9 các chế tài về bán cho người chưa đủ 18 và bán ở địa điểm cấm (bản gốc D9 Điều 30 k.1, k.3 điểm b),
   chuyển sang nghị định xử phạt lĩnh vực y tế. Một bộ ca về `t` trước và sau 31/01/2022 sẽ thấy chế tài đổi văn bản mà hành vi
   không đổi.

## 7. Căn cứ của D3 và quy tắc xử lý xung đột (D0, D11; 2026-11-28, AI đọc, chưa ai duyệt)

1. **M1, M2 có nguồn.** D0 Điều 58 khoản 3: «các văn bản ... có quy định khác nhau về cùng một vấn đề thì áp dụng văn bản có hiệu
   lực pháp lý cao hơn» (M1). Khoản 4: cùng một cơ quan ban hành thì áp dụng văn bản ban hành sau (M2). Khoản 6: «việc áp dụng pháp
   luật khác với quy định tại các khoản 1, 2, 3, 4 và 5 Điều này **do Quốc hội quy định**». Thứ bậc lấy từ Điều 4 (bản 87/2025):
   luật và nghị quyết của Quốc hội ở khoản 2; nghị định, nghị quyết của Chính phủ ở khoản 5. Điều 4 là một **danh sách**; việc đọc thứ
   tự danh sách thành thứ bậc hiệu lực là cách đọc, cần chuyên gia xác nhận (Q14).
2. **Ưu tiên của D3 không chỉ là «tự khai báo».** D3 ghi căn cứ D11. D11 là nghị quyết của Quốc hội (cùng bậc với luật) cho Chính
   phủ «ban hành nghị quyết quy phạm pháp luật để điều chỉnh một số quy định của luật» trong thời gian luật chưa được sửa (Điều 4
   khoản 2), với điều kiện: phải báo cáo, xin ý kiến trong một số trường hợp (điểm a, b), phải ghi thời điểm hết hiệu lực trước
   01/3/2027 (điểm d), không áp dụng cho quyền con người, quyền cơ bản của công dân phải do luật định, tội phạm và hình phạt, tố tụng,
   tổ chức bộ máy (Điều 1 khoản 2). Đây đúng là trường hợp D0 Điều 58 khoản 6 nói tới: Quốc hội quy định cách áp dụng khác.
3. **Hệ quả cho thiết kế (đề xuất, đưa vào ADR thiết kế `Core`; ADR-0035 không sửa).** ADR-0035 mục 2 và mục 4 coi D3 với Luật 44
   là ví dụ của X4 («M4 nói một hướng, M1 nói hướng kia»). Với D11, cấu trúc đúng hơn là một quan hệ mới: **trao quyền điều chỉnh**
   (`authorizesOverride`): văn bản A (bậc ≥ văn bản bị điều chỉnh) cho cơ quan C ban hành văn bản điều chỉnh văn bản bậc cao trong
   khoảng thời gian W, trong phạm vi P (trừ các lĩnh vực loại trừ). Khi đó:
   - nếu văn bản điều chỉnh có căn cứ A, do C ban hành, trong W, ngoài lĩnh vực loại trừ, thì ưu tiên của nó **có nguồn**, và kết
     quả là «văn bản điều chỉnh thắng, kèm điều kiện thủ tục chưa kiểm» (điều kiện như «đã báo cáo Ủy ban Thường vụ Quốc hội» là sự
     kiện ngoài văn bản: tham số mở, không bao giờ do công cụ quyết);
   - nếu thiếu một trong các điều đó, hay phạm vi không rõ (Q11), thì vẫn là **X4, không biết**.
   - Thời hạn của quyền điều chỉnh (D11, hết 28/02/2027) chặn trên thời hạn của D3; D11 Điều 7 khoản 2 cho quy định tương ứng của D3
     chấm dứt khi luật được sửa hay ban hành mới, **rộng hơn** D3 Điều 7 khoản 4 (chỉ nói thủ tục hành chính). Đây là đầu vào cho Q12:
     văn bản cấp trên (D11) có thể trả lời câu hỏi mà văn bản cấp dưới (D3) để hở.
4. **Siêu dữ liệu trang không đáng tin.** Ba trang Công báo ghi ngày hiệu lực khác chữ văn bản (98/2020, 64/2025, D11). Ngày vào kho
   chỉ lấy từ điều hiệu lực của văn bản (`data/README.md`).

Câu hỏi mới cho chuyên gia:

- **Q14.** Thứ tự các khoản của D0 Điều 4 có phải là thứ bậc hiệu lực pháp lý dùng cho Điều 58 khoản 3 không? Nghị quyết của Quốc
  hội và luật (cùng khoản 2) có cùng hiệu lực không?
- **Q15.** Việc D3 «không thực hiện» khoản 11 Điều 5, Điều 15, khoản 1 Điều 16 Luật 44 có thuộc phạm vi «điều chỉnh một số quy định
  của luật» mà D11 Điều 4 khoản 2 cho phép không (gắn với Q11)?
