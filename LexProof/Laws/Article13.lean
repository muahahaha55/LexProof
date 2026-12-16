import LexProof.Verify.AnalyzeReport
import LexProof.Verify.ClashPairs
import LexProof.Core.Render
import LexProof.Core.ClauseRef

/-!
# Article13 — Điều 13 (44/2019/QH14), norms from an AI translation accepted on a review sheet

Written by `pipeline/promote.py 1.0`. **Reviewed** here means only: a person ticked every row of the sheet(s) below, and
the sheet names the sha256 of the translation it was about. The tool does not check who the person is, nor
whether the answers are right. Faithfulness to the law is not proved by anything in this file.

Atoms of the glossary keep their id and are shared by every article that uses them; every term used was
`approved` in the glossary file named below (ADR-0027). Other atom names, and all norm ids, carry their article.
A wrong merge (two different concepts under one id) is stopped only by the glossary reviewer.

Review sheets:
* `eval/translate/article13.glossary-2.llm.json` (sha256 `289d632f0c349b0eceef2474d9ab51ab5a190dce004acf45e3a2e6d2d9cb596b`), sheet `docs/review/duyet-ban-dich-dieu-13-lan-2.md` (sha256 `a438acf4e4f5376a2c1b9e62cb737b5f21d4db8a8f409b525836658b7bd9b398`), Vũ Đức Phong, 2026-12-16: accepted 11, rejected 0

Assumptions accepted on the sheets:
* Điều 13: Tính chất cấm của cả hai khoản lấy từ cụm «không quảng cáo trong trường hợp sau đây» của đoạn dẫn, vì các khoản 1 và 2 chỉ là phần nêu trường hợp.
* Điều 13: Phạm vi của đoạn dẫn được lặp lại trong condition của từng norm: rượu từ 5,5 độ đến dưới 15 độ, hoặc bia từ 5,5 độ trở lên.
* Điều 13: Với rượu, dùng do_con_nguong_5_5 «từ 5,5 độ trở lên» cùng do_con «dưới 15 độ» để biểu diễn «từ 5,5 độ đến dưới 15 độ».
* Điều 13: Mục do_con_nguong_5_5 của bảng được định nghĩa là «độ cồn của rượu» nên không dùng cho bia. Quy tắc 14 không cho mở rộng mục đó, vì vậy đề xuất do_con_bia_nguong_5_5 riêng cho bia.
* Điều 13: Với bia, điều luật không đặt giới hạn trên, nên không dùng do_con trong nhánh bia.
* Điều 13: Ở khoản 1, cụm «chương trình, hoạt động văn hóa, sân khấu, điện ảnh, thể thao» được biểu diễn bằng một atom bool duy nhất, không tách riêng từng lĩnh vực hay tách «chương trình» với «hoạt động».
* Điều 13: Chữ «trừ biển hiệu của cơ sở kinh doanh rượu, bia» ở khoản 2 được mã hóa là exception: nó làm lệnh cấm không áp dụng chứ không tạo ra quyền được phép quảng cáo.
* Điều 13: Biển hiệu của cơ sở kinh doanh được hiểu là một loại phương tiện quảng cáo ngoài trời, nên exception chỉ có tác dụng khi quang_cao_tren_phuong_tien_quang_cao_ngoai_troi đúng.
* Điều 13: Lần 2 (trả lời Q20 của người duyệt, 2026-12-13): câu «phải tuân thủ quy định tại Điều 12 của Luật này» làm các khoản 2–5 của Điều 12 áp dụng cho quảng cáo thuộc phạm vi Điều 13. Mỗi norm 13.dan.12.x lặp lại nội dung của norm 12.x, chỉ thay phạm vi độ cồn, và ghi dẫn chiếu.
* Điều 13: Ngày hiệu lực 2020-01-01 không có trong đoạn văn được cung cấp mà lấy từ hiểu biết chung về Luật 44/2019/QH14; người duyệt cần đối chiếu lại.
* Điều 13: Ngoại lệ của Điều 12 khoản 3 điểm c (chương trình thể thao mua bản quyền; trường hợp khác do Chính phủ quy định) cũng được kéo sang cùng lệnh cấm của nó.
* Điều 13: Điều 12 khoản 1 (tuân thủ Luật này và pháp luật về quảng cáo) và khoản 6 (giao Chính phủ quy định) không kéo theo norm nào, như ở Điều 12.
* Điều 13: 13.dan.12.3.d dùng phuong_tien_quang_cao_ngoai_troi của Điều 12, còn 13.2 dùng quang_cao_tren_phuong_tien_quang_cao_ngoai_troi của Điều 13. Hai mục cùng nghĩa nhưng đang là hai mục riêng trong bảng thuật ngữ; bản này chưa gộp.

Glossary terms used (`data/glossary/44-2019-QH14.json`, sha256 `f9f9510bf455995d59675c46a2f3cba8a0777bd5daf646e2eefa3537813750dd`); an id shared by two articles is ONE atom:
* act quang_cao_ruou_bia [approved]: quảng cáo rượu, bia (nguồn: Điều 5 khoản 7)
* atom do_con [approved]: độ cồn của rượu, bia (Điều 2 khoản 4 định nghĩa độ cồn) (nguồn: Điều 2 khoản 4; Điều 5 khoản 9)
*   nhãn «dưới 15 độ» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 2 khoản 4». Ghi chú: phần bù của «từ 15 độ trở lên» (Điều 5 khoản 9); Điều 11 có tiêu đề «có độ cồn dưới 15 độ». Chưa tách ngưỡng 5,5 độ của Điều 12, 13, 15
* atom loai_do_uong [approved]: đồ uống là rượu hay bia (nguồn: Điều 5 khoản 7; Điều 5 khoản 11 nhánh (i))
* atom do_con_nguong_5_5 [approved]: độ cồn của rượu so với ngưỡng 5,5 độ (nguồn: Điều 15 khoản 1; Điều 15 khoản 5)
* atom noi_dung_khuyen_khich_uong_ruou_bia [approved]: quảng cáo có thông tin, hình ảnh nhằm khuyến khích uống rượu, bia (nguồn: Điều 12 khoản 2 điểm a)
* atom noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh [approved]: quảng cáo có thông tin rằng rượu, bia có tác dụng tạo sự trưởng thành, thành đạt, thân thiện, hấp dẫn về giới tính (nguồn: Điều 12 khoản 2 điểm a)
* atom quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai [approved]: quảng cáo «hướng đến» trẻ em, học sinh, sinh viên, thanh niên, phụ nữ mang thai (khái niệm mở, luật không định nghĩa) (nguồn: Điều 12 khoản 2 điểm a)
* atom su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien [approved]: quảng cáo sử dụng vật dụng, hình ảnh, biểu tượng, âm nhạc, nhân vật trong phim, nhãn hiệu sản phẩm «dành cho» trẻ em, học sinh, sinh viên (khái niệm mở) (nguồn: Điều 12 khoản 2 điểm b)
* atom su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao [approved]: quảng cáo sử dụng người chưa đủ 18 tuổi hoặc hình ảnh của người chưa đủ 18 tuổi (nguồn: Điều 12 khoản 2 điểm b)
* atom su_kien_phuong_tien_san_pham_danh_cho_nhom_dac_biet [approved]: sự kiện, phương tiện quảng cáo hoặc sản phẩm nơi quảng cáo được thực hiện là «dành cho» người chưa đủ 18 tuổi, học sinh, sinh viên, thanh niên, phụ nữ mang thai (khái niệm mở) (nguồn: Điều 12 khoản 3 điểm a)
* atom phuong_tien_quang_cao_la_phuong_tien_giao_thong [approved]: quảng cáo được thực hiện trên phương tiện giao thông (nguồn: Điều 12 khoản 3 điểm b)
* atom phuong_tien_quang_cao_la_bao_noi_bao_hinh [approved]: quảng cáo được thực hiện trên báo nói hoặc báo hình (nguồn: Điều 12 khoản 3 điểm c)
* atom ngay_truoc_trong_ngay_sau_chuong_trinh_danh_cho_tre_em [approved]: thời điểm phát quảng cáo là «ngay trước», trong hoặc «ngay sau» chương trình «dành cho» trẻ em (khái niệm mở, luật không định lượng) (nguồn: Điều 12 khoản 3 điểm c nhánh (i))
* atom trong_khung_gio_18_den_21_gio [approved]: thời điểm phát quảng cáo nằm trong khoảng từ 18 giờ đến 21 giờ trong ngày (nguồn: Điều 12 khoản 3 điểm c nhánh (ii))
* atom quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai [approved]: quảng cáo có sẵn trong chương trình thể thao mua bản quyền tiếp sóng trực tiếp từ nước ngoài (nguồn: Điều 12 khoản 3 điểm c nhánh (ii))
* atom thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21 [approved]: quảng cáo thuộc trường hợp ngoại lệ khác do Chính phủ quy định đối với khung giờ 18 giờ đến 21 giờ (nội dung do văn bản khác quy định) (nguồn: Điều 12 khoản 3 điểm c nhánh (ii))
* atom phuong_tien_quang_cao_ngoai_troi [approved]: quảng cáo được thực hiện trên phương tiện quảng cáo ngoài trời (nguồn: Điều 12 khoản 3 điểm d)
* atom vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can [approved]: phương tiện quảng cáo vi phạm quy định về kích thước, khoảng cách đặt tính từ khuôn viên của cơ sở lân cận đang xét (nội dung quy định do Chính phủ quy định) (nguồn: Điều 12 khoản 3 điểm d)
* atom co_so_lan_can_la_co_so_giao_duc [approved]: cơ sở lân cận dùng làm mốc tính khoảng cách là cơ sở giáo dục (khác dia_diem_co_so_giao_duc là nơi diễn ra hành vi) (nguồn: Điều 12 khoản 3 điểm d)
* atom co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi [approved]: cơ sở lân cận dùng làm mốc tính khoảng cách là cơ sở, khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí (khác dia_diem_cham_soc_vui_choi là nơi diễn ra hành vi) (nguồn: Điều 12 khoản 3 điểm d)
* atom co_so_lan_can_danh_cho_nguoi_chua_du_18 [approved]: cơ sở lân cận dùng làm mốc tính khoảng cách là «dành cho» người chưa đủ 18 tuổi (khái niệm mở; khác danh_cho_nguoi_chua_du_18 là địa điểm diễn ra hành vi) (nguồn: Điều 12 khoản 3 điểm d)
* atom quang_cao_co_canh_bao_tac_hai_ruou_bia [approved]: quảng cáo có cảnh báo để phòng, chống tác hại của rượu, bia (nguồn: Điều 12 khoản 4)
* atom quang_cao_tren_moi_truong_dien_tu [approved]: quảng cáo được thực hiện trên báo điện tử, trang thông tin điện tử, phương tiện điện tử, thiết bị đầu cuối hoặc thiết bị viễn thông khác (nguồn: Điều 12 khoản 5)
* atom co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap [approved]: có hệ thống công nghệ chặn lọc, phần mềm kiểm soát tuổi của người truy cập để ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin về rượu, bia (nguồn: Điều 12 khoản 5)
* atom do_con_bia_nguong_5_5 [approved]: độ cồn của bia so với ngưỡng 5,5 độ (tương ứng với do_con_nguong_5_5 nhưng dành cho bia, vì mục đó chỉ nói về rượu) (nguồn: Điều 13)
*   nhãn «dưới 5,5 độ» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 13». Ghi chú: Điều 13 chỉ nêu bia «có độ cồn từ 5,5 độ trở lên»; nhãn này là phần bù để miền giá trị đầy đủ
* atom quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao [approved]: việc quảng cáo diễn ra trong các chương trình, hoạt động văn hóa, sân khấu, điện ảnh, thể thao (nguồn: Điều 13 khoản 1)
* atom quang_cao_tren_phuong_tien_quang_cao_ngoai_troi [approved]: việc quảng cáo được thực hiện trên phương tiện quảng cáo ngoài trời (nguồn: Điều 13 khoản 2)
* atom la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia [approved]: phương tiện quảng cáo là biển hiệu của cơ sở kinh doanh rượu, bia (nguồn: Điều 13 khoản 2)
-/

namespace LexProof.Laws.Article13

open LexProof

def tS : AtomTable :=
  [ { name := "do_con", source := "Điều 2 khoản 4", domain := .enum [⟨"dưới 15 độ", "Điều 2 khoản 4"⟩, ⟨"từ 15 độ trở lên", "Điều 5 khoản 9"⟩] }
  , { name := "loai_do_uong", source := "Điều 5 khoản 7", domain := .enum [⟨"rượu", "Điều 5 khoản 7"⟩, ⟨"bia", "Điều 5 khoản 12 nhánh (ii)"⟩] }
  , { name := "do_con_nguong_5_5", source := "Điều 15 khoản 1", domain := .enum [⟨"dưới 5,5 độ", "Điều 15 khoản 5"⟩, ⟨"từ 5,5 độ trở lên", "Điều 15 khoản 1"⟩] }
  , { name := "noi_dung_khuyen_khich_uong_ruou_bia", source := "Điều 12 khoản 2 điểm a", domain := .bool }
  , { name := "noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh", source := "Điều 12 khoản 2 điểm a", domain := .bool }
  , { name := "su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao", source := "Điều 12 khoản 2 điểm b", domain := .bool }
  , { name := "phuong_tien_quang_cao_la_phuong_tien_giao_thong", source := "Điều 12 khoản 3 điểm b", domain := .bool }
  , { name := "phuong_tien_quang_cao_la_bao_noi_bao_hinh", source := "Điều 12 khoản 3 điểm c", domain := .bool }
  , { name := "trong_khung_gio_18_den_21_gio", source := "Điều 12 khoản 3 điểm c nhánh (ii)", domain := .bool }
  , { name := "quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai", source := "Điều 12 khoản 3 điểm c nhánh (ii)", domain := .bool }
  , { name := "thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21", source := "Điều 12 khoản 3 điểm c nhánh (ii)", domain := .bool }
  , { name := "phuong_tien_quang_cao_ngoai_troi", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "co_so_lan_can_la_co_so_giao_duc", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "quang_cao_co_canh_bao_tac_hai_ruou_bia", source := "Điều 12 khoản 4", domain := .bool }
  , { name := "quang_cao_tren_moi_truong_dien_tu", source := "Điều 12 khoản 5", domain := .bool }
  , { name := "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap", source := "Điều 12 khoản 5", domain := .bool }
  , { name := "do_con_bia_nguong_5_5", source := "Điều 13", domain := .enum [⟨"dưới 5,5 độ", "Điều 13"⟩, ⟨"từ 5,5 độ trở lên", "Điều 13"⟩] }
  , { name := "quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao", source := "Điều 13 khoản 1", domain := .bool }
  , { name := "quang_cao_tren_phuong_tien_quang_cao_ngoai_troi", source := "Điều 13 khoản 2", domain := .bool }
  , { name := "la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia", source := "Điều 13 khoản 2", domain := .bool } ]

def tP : AtomTable :=
  [ { name := "quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai", source := "Điều 12 khoản 2 điểm a", domain := .bool }
  , { name := "su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien", source := "Điều 12 khoản 2 điểm b", domain := .bool }
  , { name := "su_kien_phuong_tien_san_pham_danh_cho_nhom_dac_biet", source := "Điều 12 khoản 3 điểm a", domain := .bool }
  , { name := "ngay_truoc_trong_ngay_sau_chuong_trinh_danh_cho_tre_em", source := "Điều 12 khoản 3 điểm c nhánh (i)", domain := .bool }
  , { name := "co_so_lan_can_danh_cho_nguoi_chua_du_18", source := "Điều 12 khoản 3 điểm d", domain := .bool } ]

def rS : List ReaderSpec :=
  [ ("do_con = dưới 15 độ", 0, 0)
  , ("do_con = từ 15 độ trở lên", 0, 1)
  , ("loai_do_uong = rượu", 1, 0)
  , ("loai_do_uong = bia", 1, 1)
  , ("do_con_nguong_5_5 = dưới 5,5 độ", 2, 0)
  , ("do_con_nguong_5_5 = từ 5,5 độ trở lên", 2, 1)
  , ("noi_dung_khuyen_khich_uong_ruou_bia", 3, 1)
  , ("noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh", 4, 1)
  , ("su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao", 5, 1)
  , ("phuong_tien_quang_cao_la_phuong_tien_giao_thong", 6, 1)
  , ("phuong_tien_quang_cao_la_bao_noi_bao_hinh", 7, 1)
  , ("trong_khung_gio_18_den_21_gio", 8, 1)
  , ("quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai", 9, 1)
  , ("thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21", 10, 1)
  , ("phuong_tien_quang_cao_ngoai_troi", 11, 1)
  , ("vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can", 12, 1)
  , ("co_so_lan_can_la_co_so_giao_duc", 13, 1)
  , ("co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi", 14, 1)
  , ("quang_cao_co_canh_bao_tac_hai_ruou_bia", 15, 1)
  , ("quang_cao_tren_moi_truong_dien_tu", 16, 1)
  , ("co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap", 17, 1)
  , ("do_con_bia_nguong_5_5 = dưới 5,5 độ", 18, 0)
  , ("do_con_bia_nguong_5_5 = từ 5,5 độ trở lên", 18, 1)
  , ("quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao", 19, 1)
  , ("quang_cao_tren_phuong_tien_quang_cao_ngoai_troi", 20, 1)
  , ("la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia", 21, 1) ]

def rP : List ReaderSpec :=
  [ ("quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai", 0, 1)
  , ("su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien", 1, 1)
  , ("su_kien_phuong_tien_san_pham_danh_cho_nhom_dac_biet", 2, 1)
  , ("ngay_truoc_trong_ngay_sau_chuong_trinh_danh_cho_tre_em", 3, 1)
  , ("co_so_lan_can_danh_cho_nguoi_chua_du_18", 4, 1) ]

/-- Every legal unit of the document (articles, clauses, points), for the dangling-reference check. -/
def catalog : List String :=
  [ "Điều 1"
  , "Điều 2"
  , "Điều 2 khoản 1"
  , "Điều 2 khoản 2"
  , "Điều 2 khoản 3"
  , "Điều 2 khoản 4"
  , "Điều 2 khoản 5"
  , "Điều 2 khoản 6"
  , "Điều 2 khoản 7"
  , "Điều 2 khoản 8"
  , "Điều 3"
  , "Điều 3 khoản 1"
  , "Điều 3 khoản 2"
  , "Điều 3 khoản 3"
  , "Điều 3 khoản 4"
  , "Điều 3 khoản 5"
  , "Điều 4"
  , "Điều 4 khoản 1"
  , "Điều 4 khoản 2"
  , "Điều 4 khoản 3"
  , "Điều 4 khoản 4"
  , "Điều 5"
  , "Điều 5 khoản 1"
  , "Điều 5 khoản 2"
  , "Điều 5 khoản 3"
  , "Điều 5 khoản 4"
  , "Điều 5 khoản 5"
  , "Điều 5 khoản 6"
  , "Điều 5 khoản 7"
  , "Điều 5 khoản 8"
  , "Điều 5 khoản 9"
  , "Điều 5 khoản 10"
  , "Điều 5 khoản 11"
  , "Điều 5 khoản 12"
  , "Điều 5 khoản 13"
  , "Điều 6"
  , "Điều 6 khoản 1"
  , "Điều 6 khoản 2"
  , "Điều 6 khoản 2 điểm a"
  , "Điều 6 khoản 2 điểm b"
  , "Điều 7"
  , "Điều 7 khoản 1"
  , "Điều 7 khoản 2"
  , "Điều 7 khoản 3"
  , "Điều 7 khoản 4"
  , "Điều 7 khoản 5"
  , "Điều 7 khoản 6"
  , "Điều 7 khoản 7"
  , "Điều 7 khoản 8"
  , "Điều 8"
  , "Điều 8 khoản 1"
  , "Điều 8 khoản 2"
  , "Điều 8 khoản 3"
  , "Điều 8 khoản 4"
  , "Điều 8 khoản 5"
  , "Điều 9"
  , "Điều 9 khoản 1"
  , "Điều 9 khoản 2"
  , "Điều 10"
  , "Điều 10 khoản 1"
  , "Điều 10 khoản 2"
  , "Điều 10 khoản 3"
  , "Điều 10 khoản 4"
  , "Điều 10 khoản 5"
  , "Điều 10 khoản 6"
  , "Điều 10 khoản 7"
  , "Điều 11"
  , "Điều 12"
  , "Điều 12 khoản 1"
  , "Điều 12 khoản 2"
  , "Điều 12 khoản 2 điểm a"
  , "Điều 12 khoản 2 điểm b"
  , "Điều 12 khoản 3"
  , "Điều 12 khoản 3 điểm a"
  , "Điều 12 khoản 3 điểm b"
  , "Điều 12 khoản 3 điểm c"
  , "Điều 12 khoản 3 điểm d"
  , "Điều 12 khoản 4"
  , "Điều 12 khoản 5"
  , "Điều 12 khoản 6"
  , "Điều 13"
  , "Điều 13 khoản 1"
  , "Điều 13 khoản 2"
  , "Điều 14"
  , "Điều 15"
  , "Điều 15 khoản 1"
  , "Điều 15 khoản 1 điểm a"
  , "Điều 15 khoản 1 điểm b"
  , "Điều 15 khoản 1 điểm c"
  , "Điều 15 khoản 1 điểm d"
  , "Điều 15 khoản 2"
  , "Điều 15 khoản 2 điểm a"
  , "Điều 15 khoản 2 điểm b"
  , "Điều 15 khoản 3"
  , "Điều 15 khoản 3 điểm a"
  , "Điều 15 khoản 3 điểm b"
  , "Điều 15 khoản 4"
  , "Điều 15 khoản 4 điểm a"
  , "Điều 15 khoản 4 điểm b"
  , "Điều 15 khoản 5"
  , "Điều 16"
  , "Điều 16 khoản 1"
  , "Điều 16 khoản 2"
  , "Điều 16 khoản 3"
  , "Điều 16 khoản 4"
  , "Điều 17"
  , "Điều 17 khoản 1"
  , "Điều 17 khoản 2"
  , "Điều 18"
  , "Điều 19"
  , "Điều 19 khoản 1"
  , "Điều 19 khoản 2"
  , "Điều 19 khoản 3"
  , "Điều 19 khoản 4"
  , "Điều 19 khoản 5"
  , "Điều 19 khoản 6"
  , "Điều 20"
  , "Điều 20 khoản 1"
  , "Điều 20 khoản 2"
  , "Điều 20 khoản 3"
  , "Điều 21"
  , "Điều 21 khoản 1"
  , "Điều 21 khoản 2"
  , "Điều 21 khoản 3"
  , "Điều 21 khoản 4"
  , "Điều 22"
  , "Điều 22 khoản 1"
  , "Điều 22 khoản 1 điểm a"
  , "Điều 22 khoản 1 điểm b"
  , "Điều 22 khoản 1 điểm c"
  , "Điều 22 khoản 1 điểm d"
  , "Điều 22 khoản 2"
  , "Điều 23"
  , "Điều 23 khoản 1"
  , "Điều 23 khoản 1 điểm a"
  , "Điều 23 khoản 1 điểm b"
  , "Điều 23 khoản 2"
  , "Điều 23 khoản 2 điểm a"
  , "Điều 23 khoản 2 điểm b"
  , "Điều 23 khoản 2 điểm c"
  , "Điều 23 khoản 2 điểm d"
  , "Điều 23 khoản 2 điểm đ"
  , "Điều 23 khoản 3"
  , "Điều 23 khoản 4"
  , "Điều 23 khoản 5"
  , "Điều 24"
  , "Điều 24 khoản 1"
  , "Điều 24 khoản 2"
  , "Điều 24 khoản 3"
  , "Điều 24 khoản 4"
  , "Điều 24 khoản 5"
  , "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 1 điểm a"
  , "Điều 25 khoản 1 điểm b"
  , "Điều 25 khoản 1 điểm c"
  , "Điều 25 khoản 2"
  , "Điều 25 khoản 3"
  , "Điều 26"
  , "Điều 26 khoản 1"
  , "Điều 26 khoản 1 điểm a"
  , "Điều 26 khoản 1 điểm b"
  , "Điều 26 khoản 2"
  , "Điều 26 khoản 3"
  , "Điều 27"
  , "Điều 27 khoản 1"
  , "Điều 27 khoản 2"
  , "Điều 28"
  , "Điều 28 khoản 1"
  , "Điều 28 khoản 2"
  , "Điều 28 khoản 3"
  , "Điều 29"
  , "Điều 29 khoản 1"
  , "Điều 29 khoản 2"
  , "Điều 29 khoản 3"
  , "Điều 29 khoản 4"
  , "Điều 29 khoản 5"
  , "Điều 29 khoản 6"
  , "Điều 30"
  , "Điều 30 khoản 1"
  , "Điều 30 khoản 2"
  , "Điều 30 khoản 3"
  , "Điều 30 khoản 4"
  , "Điều 31"
  , "Điều 31 khoản 1"
  , "Điều 31 khoản 2"
  , "Điều 31 khoản 2 điểm a"
  , "Điều 31 khoản 2 điểm b"
  , "Điều 31 khoản 2 điểm c"
  , "Điều 31 khoản 2 điểm d"
  , "Điều 31 khoản 3"
  , "Điều 31 khoản 3 điểm a"
  , "Điều 31 khoản 3 điểm b"
  , "Điều 31 khoản 3 điểm c"
  , "Điều 31 khoản 4"
  , "Điều 32"
  , "Điều 32 khoản 1"
  , "Điều 32 khoản 2"
  , "Điều 32 khoản 3"
  , "Điều 32 khoản 4"
  , "Điều 32 khoản 5"
  , "Điều 32 khoản 6"
  , "Điều 32 khoản 7"
  , "Điều 33"
  , "Điều 33 khoản 1"
  , "Điều 33 khoản 2"
  , "Điều 33 khoản 3"
  , "Điều 33 khoản 3 điểm a"
  , "Điều 33 khoản 3 điểm b"
  , "Điều 34"
  , "Điều 34 khoản 1"
  , "Điều 34 khoản 2"
  , "Điều 34 khoản 3"
  , "Điều 35"
  , "Điều 35 khoản 1"
  , "Điều 35 khoản 2"
  , "Điều 35 khoản 3"
  , "Điều 35 khoản 3 điểm a"
  , "Điều 35 khoản 3 điểm b"
  , "Điều 36"
  , "Điều 36 khoản 1"
  , "Điều 36 khoản 2" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "44/2019/QH14", docType := .law, effective := ⟨2020, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "Điều 13:13.1" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.sit 23)) [] "Điều 13 khoản 1" []
  , nrm "Điều 13:13.2" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.sit 24)) [(.sit 25)] "Điều 13 khoản 2" []
  , nrm "Điều 13:13.dan.12.2.a" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.or (.sit 6) (.or (.sit 7) (.param 0)))) [] "Điều 13" ["Điều 12 khoản 2 điểm a"]
  , nrm "Điều 13:13.dan.12.2.b" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.or (.param 1) (.sit 8))) [] "Điều 13" ["Điều 12 khoản 2 điểm b"]
  , nrm "Điều 13:13.dan.12.3.a" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.param 2)) [] "Điều 13" ["Điều 12 khoản 3 điểm a"]
  , nrm "Điều 13:13.dan.12.3.b" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.sit 9)) [] "Điều 13" ["Điều 12 khoản 3 điểm b"]
  , nrm "Điều 13:13.dan.12.3.c.i" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.and (.sit 10) (.param 3))) [] "Điều 13" ["Điều 12 khoản 3 điểm c"]
  , nrm "Điều 13:13.dan.12.3.c.ii" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.and (.sit 10) (.sit 11))) [(.sit 12), (.sit 13)] "Điều 13" ["Điều 12 khoản 3 điểm c"]
  , nrm "Điều 13:13.dan.12.3.d" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.and (.sit 14) (.and (.sit 15) (.or (.sit 16) (.and (.sit 17) (.param 4)))))) [] "Điều 13" ["Điều 12 khoản 3 điểm d"]
  , nrm "Điều 13:13.dan.12.4" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.not (.sit 18))) [] "Điều 13" ["Điều 12 khoản 4"]
  , nrm "Điều 13:13.dan.12.5" .prohibition "quang_cao_ruou_bia" (.and (.or (.and (.sit 2) (.and (.sit 5) (.sit 0))) (.and (.sit 3) (.sit 22))) (.and (.sit 19) (.not (.sit 20)))) [] "Điều 13" ["Điều 12 khoản 5"] ]

/-- Clauses not encoded, with the reason (from the translation or from the reviewer). Never a silent skip. -/
def notEncoded : List (String × String) :=
  []

def acts : List Act := ["quang_cao_ruou_bia"]

def status : ReviewStatus := .reviewed "Vũ Đức Phong" ⟨2026, 12, 16⟩

/-- Every clause reference of the module, as written. -/
def usedRefs : List String :=
  norms.map (fun n => n.source.article) ++ norms.flatMap (·.references) ++ notEncoded.map (·.1) ++
  (tS ++ tP).map (·.source) ++
  (tS ++ tP).flatMap fun a => match a.domain with | .bool => [] | .enum vs => vs.map (·.source)

def unparsable : List String :=
  usedRefs.filter fun s => match parseEntry s with | .ok _ => false | .error _ => true

/-! ## Checked by the kernel -/

theorem refs_parse : unparsable = [] := by decide +kernel

theorem silent : pfindings tS tP rS rP catalog norms = [] := by decide +kernel

theorem consistent :
    analyzeP tS tP rS rP catalog norms = .consistentOn (projScope tS tP rS rP norms) :=
  consistentOn_of_clashHits silent (by decide +kernel)

theorem no_conflict :
    ∀ n₁ ∈ norms, ∀ n₂ ∈ norms, ∀ (π : Valuation tP) (s : Valuation tS),
      ¬ Conflict (atomsOf tS tP rS rP) n₁ n₂ π s :=
  not_conflict_of_consistentOnP consistent

/-- What `analyzeReport` prints for this module (always print this, not only the core result). -/
def report : List String := (analyzeReport status acts tS tP rS rP catalog norms).render ++
  counterexampleLines tS tP (analyzeP tS tP rS rP catalog norms)

end LexProof.Laws.Article13
