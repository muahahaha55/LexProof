import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 9, 30 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 9: Tiêu đề Điều 9 «Các hành vi bị nghiêm cấm» xác lập tính chất cấm cho toàn bộ các khoản dưới nó (quy tắc 7).
* Điều 9: Tất cả các khoản trong Điều 9 đều được mã hóa thành các mục trong «norms». Không có khoản nào bỏ qua.
* Điều 9: Các khái niệm như «trái phép», «không đủ điều kiện» được biểu diễn bằng atom tình huống «trai_phep» hoặc «co_giay_phep_lai_xe_phu_hop» (quy tắc 12).
* Điều 9: Các khoản có cấu trúc liệt kê (ví dụ: «vượt quá... hoặc...») được xử lý bằng toán tử «or» trong điều kiện.
* Điều 9: Khoản 10 và 27 sử dụng logic phủ định cho ngoại lệ («trừ...», «được cấp phép bay»).
* Điều 9: Các dẫn chiếu đến «pháp luật về...», «quy định của pháp luật» không được ghi vào «references» mà để trong «assumptions» hoặc bỏ qua nếu không có tên văn bản cụ thể.
* Điều 9: Ngày hiệu lực được đặt là 2025-01-01 theo yêu cầu.
* Điều 30: Ngày hiệu lực của văn bản là 2025-01-01 theo yêu cầu.
* Điều 30: Điều 30 khoản 1 điểm a quy định về nơi đi của người đi bộ. Nếu có vỉa hè thì đi trên vỉa hè; nếu không thì đi sát mép phải. Điều này được mã hóa thành hai norm: một cho trường hợp có vỉa hè (di_bo_tren_duong với act di_bo_tren_duong), một cho trường hợp không có vỉa hè (qua_duong với điều kiện là nơi không có đèn/vạch/cầu vượt và đảm bảo an toàn).
* Điều 30: Điều 30 khoản 1 điểm b quy định về việc qua đường. Người đi bộ chỉ được qua đường ở những nơi có đèn tín hiệu, vạch kẻ, cầu vượt, hầm và phải tuân thủ tín hiệu. Nếu không có các điều kiện đó thì phải quan sát và chỉ qua khi đảm bảo an toàn, có tín hiệu bằng tay. Điều này được mã hóa thành các norm với act qua_duong và các điều kiện khác nhau.
* Điều 30: Điều 30 khoản 1 điểm c cấm vượt dải phân cách, đu bám phương tiện; quy định về mang vác vật cồng kềnh phải đảm bảo an toàn. Điều này được mã hóa thành các norm với act vuot_dai_phan_cach_bam_phuong_tien và mang_vac_vat_cong_kenh.
* Điều 30: Điều 30 khoản 2 điểm a quy định về trẻ em dưới 07 tuổi khi đi qua đường phải có người lớn dẫn dắt. Điều này được mã hóa thành norm với act qua_duong và điều kiện là trẻ em dưới 07 tuổi và không có người dẫn dắt (nghĩa là nếu có người dẫn dắt thì được phép, nếu không thì cấm).
* Điều 30: Điều 30 khoản 2 điểm b quy định về người khuyết tật sử dụng xe lăn phải đi trên vỉa hè, lề đường hoặc nơi có vạch kẻ. Điều này được mã hóa thành norm với act di_xe_lan_tren_duong và điều kiện là người khuyết tật đi xe lăn và đi trên vỉa hè.
* Điều 30: Điều 30 khoản 2 điểm c quy định về người khiếm thị phải có người dẫn dắt hoặc công cụ báo hiệu. Điều này chưa được mã hóa vì không có act tương ứng trong bảng thuật ngữ.
* Điều 30: Điều 30 khoản 2 điểm d quy định về người mất năng lực hành vi dân sự phải có người dẫn dắt. Điều này chưa được mã hóa vì không có act tương ứng trong bảng thuật ngữ.
* Điều 30: Điều 30 khoản 2 điểm đ quy định về nghĩa vụ giúp đỡ mọi người yếu thế khi qua đường. Điều này chưa được mã hóa vì không có act tương ứng trong bảng thuật ngữ.
* Điều 30: Các nhóm đối tượng khác (phụ nữ mang thai, người già yếu) không có điều khoản riêng trong Điều 30 mà được ngầm hiểu áp dụng quy định chung của người đi bộ hoặc cần thêm thuật ngữ mới để mã hóa. Do đó, các nhóm này chưa được mã hóa trong norms.

Glossary terms used (`data/glossary/36-2024-QH15.json`, sha256 `4d9eb371189be87552b28727c2395a3b8d26083c2037d00dc686ee68082fb138`); an id shared by two articles is ONE atom:
* act dieu_khien_phuong_tien [proposed]: điều khiển phương tiện (xe cơ giới, xe máy chuyên dùng, phương tiện khác) tham gia giao thông đường bộ (nguồn: Điều 9 khoản 1; Điều 9 khoản 2; Điều 9 khoản 3; Điều 9 khoản 5; Điều 9 khoản 6; Điều 9 khoản 17)
* act chong_doi_khong_chap_hanh_hieu_lenh [proposed]: xúc phạm, đe dọa, cản trở, chống đối hoặc không chấp hành hiệu lệnh, yêu cầu kiểm tra của người thi hành công vụ (nguồn: Điều 9 khoản 4)
* act dua_xe_to_chuc_co_vu_dua_xe [proposed]: đua xe, tổ chức, xúi giục, giúp sức, cổ vũ đua xe; lạng lách, đánh võng, rú ga liên tục (nguồn: Điều 9 khoản 5)
* act giao_xe_cho_nguoi_khong_du_dieu_kien [proposed]: giao xe cơ giới, xe máy chuyên dùng cho người không đủ điều kiện điều khiển (nguồn: Điều 9 khoản 7)
* act dua_xe_khong_dam_bao_an_toan_vao_giao_thong [proposed]: đưa xe, phương tiện không bảo đảm an toàn kỹ thuật, bảo vệ môi trường hoặc không đủ điều kiện tham gia giao thông (nguồn: Điều 9 khoản 8)
* act nhap_khau_san_xuat_lap_rap_xe [proposed]: nhập khẩu, sản xuất, lắp ráp xe cơ giới, xe máy chuyên dùng (nguồn: Điều 9 khoản 9)
* act cai_tao_xe [proposed]: cải tạo xe (kể cả cải tạo ô tô loại khác thành ô tô chở người); can thiệp đồng hồ quãng đường; sửa, đóng lại số khung, số động cơ (nguồn: Điều 9 khoản 10; Điều 9 khoản 11)
* act can_thiep_phan_mem_gian_lan_kiem_dinh [proposed]: can thiệp phần mềm điều khiển xe để gian lận kiểm định; thuê, mượn phụ tùng chỉ để kiểm định (nguồn: Điều 9 khoản 12)
* act cho_hang_cho_nguoi [proposed]: chở hàng hóa, chở người trên xe (nguồn: Điều 9 khoản 13)
* act van_chuyen_hang_cam_hang_nguy_hiem [proposed]: vận chuyển hàng cấm lưu hành, hàng nguy hiểm, động vật hoang dã (nguồn: Điều 9 khoản 14)
* act tranh_gianh_ep_buoc_hanh_khach [proposed]: đe dọa, tranh giành, lôi kéo, cưỡng ép hành khách; chuyển tải để trốn phát hiện quá tải (nguồn: Điều 9 khoản 15)
* act lap_thiet_bi_am_thanh_anh_sang_gay_mat_trat_tu [proposed]: lắp đặt, sử dụng thiết bị âm thanh, ánh sáng trên xe gây mất trật tự, an toàn giao thông (nguồn: Điều 9 khoản 16)
* act san_xuat_mua_ban_sua_bien_so_xe [proposed]: sản xuất, sử dụng, mua, bán biển số xe; gắn sai, bẻ cong, che lấp, sửa biển số (nguồn: Điều 9 khoản 17)
* act lam_gian_doan_thiet_bi_giam_sat_hanh_trinh [proposed]: làm gián đoạn hoặc sai lệch dữ liệu thiết bị giám sát hành trình, camera trên xe (nguồn: Điều 9 khoản 18)
* act pha_hoai_thiet_bi_dieu_khien_giao_thong [proposed]: hủy hoại, làm hư hỏng thiết bị điều khiển, giám sát giao thông (nguồn: Điều 9 khoản 19)
* act dat_chuong_ngai_vat_xa_thai_tren_duong [proposed]: đặt chướng ngại vật, rải vật sắc nhọn, làm rơi vãi, xả thải gây mất an toàn trên đường bộ (nguồn: Điều 9 khoản 20)
* act can_tro_nem_vat_vao_nguoi_phuong_tien [proposed]: cản trở người, phương tiện; ném vật thể vào người, phương tiện đang tham gia giao thông (nguồn: Điều 9 khoản 21)
* act loi_dung_nhiem_vu_chuc_vu_vi_pham [proposed]: lợi dụng nhiệm vụ, chức vụ, quyền hạn, nghề nghiệp để vi phạm, nhũng nhiễu, can thiệp xử lý vi phạm (nguồn: Điều 9 khoản 22; Điều 9 khoản 23)
* act su_dung_quyen_xe_uu_tien [proposed]: sử dụng quyền của xe ưu tiên; lắp đặt, sử dụng thiết bị phát tín hiệu ưu tiên (nguồn: Điều 9 khoản 24)
* act khai_bao_gian_doi_tron_tranh_trach_nhiem [proposed]: không khai báo, khai báo gian dối, cung cấp thông tin không đúng sự thật để trốn trách nhiệm (nguồn: Điều 9 khoản 25)
* act bo_tron_khong_cuu_giup_khi_tai_nan [proposed]: bỏ trốn sau tai nạn; cố ý không cứu giúp người bị nạn; xâm phạm người bị nạn; lợi dụng tai nạn để gây rối (nguồn: Điều 9 khoản 26)
* act dieu_khien_vat_the_bay_tren_duong [proposed]: điều khiển vật thể bay, tàu bay không người lái, phương tiện bay siêu nhẹ trong phạm vi khổ giới hạn đường bộ (nguồn: Điều 9 khoản 27)
* act vi_pham_quy_tac_giao_thong_khac [proposed]: hành vi khác vi phạm quy tắc giao thông đường bộ ở Chương II (nguồn: Điều 9 khoản 28)
* atom co_giay_phep_lai_xe_phu_hop [proposed]: người điều khiển có giấy phép lái xe (hoặc chứng chỉ, bằng) phù hợp theo quy định (nguồn: Điều 9 khoản 1)
* atom co_nong_do_con [proposed]: trong máu hoặc hơi thở có nồng độ cồn (nguồn: Điều 9 khoản 2)
* atom co_chat_ma_tuy_chat_kich_thich_cam [proposed]: trong cơ thể có chất ma túy hoặc chất kích thích bị cấm (nguồn: Điều 9 khoản 3)
* atom lang_lach_danh_vong_ru_ga [proposed]: lạng lách, đánh võng, rú ga liên tục (nguồn: Điều 9 khoản 5)
* atom cam_dien_thoai_khi_xe_dang_di_chuyen [proposed]: dùng tay cầm và sử dụng điện thoại, thiết bị điện tử khi phương tiện đang di chuyển (nguồn: Điều 9 khoản 6)
* atom trai_phep [proposed]: không được phép (trái phép, khi chưa được cấp phép) (nguồn: Điều 9 khoản 5; Điều 9 khoản 11; Điều 9 khoản 13; Điều 9 khoản 14; Điều 9 khoản 17; Điều 9 khoản 20)
* atom phuc_vu_quoc_phong_an_ninh [proposed]: cải tạo thành ô tô chở người phục vụ quốc phòng, an ninh (nguồn: Điều 9 khoản 10)
* atom vuot_tai_qua_kich_thuoc_qua_so_nguoi [proposed]: chở vượt khối lượng, tải trọng, kích thước cho phép hoặc quá số người; hàng không chằng buộc đúng quy định (nguồn: Điều 9 khoản 13)
* atom dang_thuc_hien_nhiem_vu_uu_tien [proposed]: xe ưu tiên đang thực hiện nhiệm vụ theo quy định (nguồn: Điều 9 khoản 24)
* atom tau_bay_duoc_cap_phep_bay [proposed]: tàu bay không người lái, phương tiện bay siêu nhẹ được cấp phép bay (nguồn: Điều 9 khoản 27)
* act di_bo_tren_duong [proposed]: người đi bộ đi trên đường bộ (đi trên vỉa hè, lề đường hoặc mép đường) (nguồn: Điều 30 khoản 1 điểm a)
* act qua_duong [proposed]: đi qua đường (nguồn: Điều 30 khoản 1 điểm b; Điều 30 khoản 2 điểm a)
* act vuot_dai_phan_cach_bam_phuong_tien [proposed]: vượt qua dải phân cách, đu, bám vào phương tiện đang di chuyển (nguồn: Điều 30 khoản 1 điểm c)
* act mang_vac_vat_cong_kenh [proposed]: mang, vác vật cồng kềnh khi đi bộ (nguồn: Điều 30 khoản 1 điểm c)
* act di_xe_lan_tren_duong [proposed]: người khuyết tật đi xe lăn trên đường bộ (nguồn: Điều 30 khoản 2 điểm b)
* atom di_tren_via_he_le_duong_danh_rieng [proposed]: đi trên vỉa hè, lề đường, đường dành riêng cho người đi bộ (hoặc sát mép phải nếu không có) (nguồn: Điều 30 khoản 1 điểm a)
* atom noi_co_den_vach_cau_vuot_ham [proposed]: nơi qua đường có đèn tín hiệu, vạch kẻ đường, cầu vượt hoặc hầm cho người đi bộ (nguồn: Điều 30 khoản 1 điểm b)
* atom tuan_thu_tin_hieu_bao_hieu [proposed]: tuân thủ tín hiệu chỉ dẫn, báo hiệu đường bộ (nguồn: Điều 30 khoản 1 điểm b)
* atom bao_dam_an_toan_khong_gay_tro_ngai [proposed]: bảo đảm an toàn, không gây trở ngại cho người và phương tiện (nguồn: Điều 30 khoản 1 điểm c)
* atom loai_nguoi_di_duong [proposed]: người tham gia giao thông thuộc nhóm nào (nguồn: Điều 30 khoản 2)
*   nhãn «người khác» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 30 khoản 2». Ghi chú: phần bù: không thuộc các nhãn trên
* atom co_nguoi_dan_dat_hoac_cong_cu_bao_hieu [proposed]: có người lớn, người dẫn dắt hoặc công cụ báo hiệu đi cùng (nguồn: Điều 30 khoản 2 điểm a; Điều 30 khoản 2 điểm c; Điều 30 khoản 2 điểm d)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "co_giay_phep_lai_xe_phu_hop", source := "Điều 9 khoản 1", domain := .bool }
  , { name := "co_nong_do_con", source := "Điều 9 khoản 2", domain := .bool }
  , { name := "co_chat_ma_tuy_chat_kich_thich_cam", source := "Điều 9 khoản 3", domain := .bool }
  , { name := "lang_lach_danh_vong_ru_ga", source := "Điều 9 khoản 5", domain := .bool }
  , { name := "cam_dien_thoai_khi_xe_dang_di_chuyen", source := "Điều 9 khoản 6", domain := .bool }
  , { name := "trai_phep", source := "Điều 9 khoản 5", domain := .bool }
  , { name := "phuc_vu_quoc_phong_an_ninh", source := "Điều 9 khoản 10", domain := .bool }
  , { name := "vuot_tai_qua_kich_thuoc_qua_so_nguoi", source := "Điều 9 khoản 13", domain := .bool }
  , { name := "dang_thuc_hien_nhiem_vu_uu_tien", source := "Điều 9 khoản 24", domain := .bool }
  , { name := "tau_bay_duoc_cap_phep_bay", source := "Điều 9 khoản 27", domain := .bool }
  , { name := "di_tren_via_he_le_duong_danh_rieng", source := "Điều 30 khoản 1 điểm a", domain := .bool }
  , { name := "noi_co_den_vach_cau_vuot_ham", source := "Điều 30 khoản 1 điểm b", domain := .bool }
  , { name := "tuan_thu_tin_hieu_bao_hieu", source := "Điều 30 khoản 1 điểm b", domain := .bool }
  , { name := "bao_dam_an_toan_khong_gay_tro_ngai", source := "Điều 30 khoản 1 điểm c", domain := .bool }
  , { name := "loai_nguoi_di_duong", source := "Điều 30 khoản 2", domain := .enum [⟨"trẻ em dưới 07 tuổi", "Điều 30 khoản 2 điểm a"⟩, ⟨"người khuyết tật đi xe lăn", "Điều 30 khoản 2 điểm b"⟩, ⟨"người khiếm thị", "Điều 30 khoản 2 điểm c"⟩, ⟨"người mất năng lực hành vi dân sự", "Điều 30 khoản 2 điểm d"⟩, ⟨"người khác", "Điều 30 khoản 2"⟩] }
  , { name := "co_nguoi_dan_dat_hoac_cong_cu_bao_hieu", source := "Điều 30 khoản 2 điểm a", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("co_giay_phep_lai_xe_phu_hop", 0, 1)
  , ("co_nong_do_con", 1, 1)
  , ("co_chat_ma_tuy_chat_kich_thich_cam", 2, 1)
  , ("lang_lach_danh_vong_ru_ga", 3, 1)
  , ("cam_dien_thoai_khi_xe_dang_di_chuyen", 4, 1)
  , ("trai_phep", 5, 1)
  , ("phuc_vu_quoc_phong_an_ninh", 6, 1)
  , ("vuot_tai_qua_kich_thuoc_qua_so_nguoi", 7, 1)
  , ("dang_thuc_hien_nhiem_vu_uu_tien", 8, 1)
  , ("tau_bay_duoc_cap_phep_bay", 9, 1)
  , ("di_tren_via_he_le_duong_danh_rieng", 10, 1)
  , ("noi_co_den_vach_cau_vuot_ham", 11, 1)
  , ("tuan_thu_tin_hieu_bao_hieu", 12, 1)
  , ("bao_dam_an_toan_khong_gay_tro_ngai", 13, 1)
  , ("loai_nguoi_di_duong = trẻ em dưới 07 tuổi", 14, 0)
  , ("loai_nguoi_di_duong = người khuyết tật đi xe lăn", 14, 1)
  , ("loai_nguoi_di_duong = người khiếm thị", 14, 2)
  , ("loai_nguoi_di_duong = người mất năng lực hành vi dân sự", 14, 3)
  , ("loai_nguoi_di_duong = người khác", 14, 4)
  , ("co_nguoi_dan_dat_hoac_cong_cu_bao_hieu", 15, 1) ]

def rP : List ReaderSpec :=
  []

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
  , "Điều 2 khoản 9"
  , "Điều 2 khoản 10"
  , "Điều 2 khoản 11"
  , "Điều 2 khoản 12"
  , "Điều 2 khoản 13"
  , "Điều 2 khoản 14"
  , "Điều 3"
  , "Điều 3 khoản 1"
  , "Điều 3 khoản 2"
  , "Điều 3 khoản 3"
  , "Điều 3 khoản 4"
  , "Điều 3 khoản 5"
  , "Điều 3 khoản 6"
  , "Điều 3 khoản 7"
  , "Điều 4"
  , "Điều 4 khoản 1"
  , "Điều 4 khoản 2"
  , "Điều 4 khoản 3"
  , "Điều 4 khoản 4"
  , "Điều 4 khoản 5"
  , "Điều 4 khoản 6"
  , "Điều 5"
  , "Điều 5 khoản 1"
  , "Điều 5 khoản 2"
  , "Điều 5 khoản 3"
  , "Điều 5 khoản 4"
  , "Điều 5 khoản 5"
  , "Điều 5 khoản 6"
  , "Điều 5 khoản 7"
  , "Điều 6"
  , "Điều 6 khoản 1"
  , "Điều 6 khoản 2"
  , "Điều 6 khoản 3"
  , "Điều 7"
  , "Điều 7 khoản 1"
  , "Điều 7 khoản 1 điểm a"
  , "Điều 7 khoản 1 điểm b"
  , "Điều 7 khoản 1 điểm c"
  , "Điều 7 khoản 1 điểm d"
  , "Điều 7 khoản 1 điểm đ"
  , "Điều 7 khoản 1 điểm e"
  , "Điều 7 khoản 1 điểm g"
  , "Điều 7 khoản 1 điểm h"
  , "Điều 7 khoản 1 điểm i"
  , "Điều 7 khoản 1 điểm k"
  , "Điều 7 khoản 2"
  , "Điều 7 khoản 3"
  , "Điều 8"
  , "Điều 8 khoản 1"
  , "Điều 8 khoản 2"
  , "Điều 8 khoản 2 điểm a"
  , "Điều 8 khoản 2 điểm b"
  , "Điều 8 khoản 2 điểm c"
  , "Điều 8 khoản 2 điểm d"
  , "Điều 8 khoản 2 điểm đ"
  , "Điều 8 khoản 2 điểm e"
  , "Điều 8 khoản 3"
  , "Điều 9"
  , "Điều 9 khoản 1"
  , "Điều 9 khoản 2"
  , "Điều 9 khoản 3"
  , "Điều 9 khoản 4"
  , "Điều 9 khoản 5"
  , "Điều 9 khoản 6"
  , "Điều 9 khoản 7"
  , "Điều 9 khoản 8"
  , "Điều 9 khoản 9"
  , "Điều 9 khoản 10"
  , "Điều 9 khoản 11"
  , "Điều 9 khoản 12"
  , "Điều 9 khoản 13"
  , "Điều 9 khoản 14"
  , "Điều 9 khoản 15"
  , "Điều 9 khoản 16"
  , "Điều 9 khoản 17"
  , "Điều 9 khoản 18"
  , "Điều 9 khoản 19"
  , "Điều 9 khoản 20"
  , "Điều 9 khoản 21"
  , "Điều 9 khoản 22"
  , "Điều 9 khoản 23"
  , "Điều 9 khoản 24"
  , "Điều 9 khoản 25"
  , "Điều 9 khoản 26"
  , "Điều 9 khoản 27"
  , "Điều 9 khoản 28"
  , "Điều 10"
  , "Điều 10 khoản 1"
  , "Điều 10 khoản 2"
  , "Điều 10 khoản 3"
  , "Điều 11"
  , "Điều 11 khoản 1"
  , "Điều 11 khoản 2"
  , "Điều 11 khoản 2 điểm a"
  , "Điều 11 khoản 2 điểm b"
  , "Điều 11 khoản 2 điểm c"
  , "Điều 11 khoản 2 điểm d"
  , "Điều 11 khoản 2 điểm đ"
  , "Điều 11 khoản 2 điểm e"
  , "Điều 11 khoản 3"
  , "Điều 11 khoản 3 điểm a"
  , "Điều 11 khoản 3 điểm b"
  , "Điều 11 khoản 3 điểm c"
  , "Điều 11 khoản 4"
  , "Điều 11 khoản 4 điểm a"
  , "Điều 11 khoản 4 điểm b"
  , "Điều 11 khoản 4 điểm c"
  , "Điều 11 khoản 5"
  , "Điều 11 khoản 5 điểm a"
  , "Điều 11 khoản 5 điểm b"
  , "Điều 11 khoản 5 điểm c"
  , "Điều 11 khoản 5 điểm d"
  , "Điều 11 khoản 5 điểm đ"
  , "Điều 11 khoản 6"
  , "Điều 11 khoản 7"
  , "Điều 11 khoản 8"
  , "Điều 11 khoản 9"
  , "Điều 11 khoản 10"
  , "Điều 11 khoản 11"
  , "Điều 11 khoản 12"
  , "Điều 11 khoản 13"
  , "Điều 11 khoản 14"
  , "Điều 12"
  , "Điều 12 khoản 1"
  , "Điều 12 khoản 2"
  , "Điều 12 khoản 3"
  , "Điều 12 khoản 3 điểm a"
  , "Điều 12 khoản 3 điểm b"
  , "Điều 12 khoản 3 điểm c"
  , "Điều 12 khoản 3 điểm d"
  , "Điều 12 khoản 3 điểm đ"
  , "Điều 12 khoản 3 điểm e"
  , "Điều 12 khoản 3 điểm g"
  , "Điều 12 khoản 3 điểm h"
  , "Điều 12 khoản 3 điểm i"
  , "Điều 12 khoản 3 điểm k"
  , "Điều 12 khoản 3 điểm l"
  , "Điều 12 khoản 3 điểm m"
  , "Điều 12 khoản 3 điểm n"
  , "Điều 12 khoản 4"
  , "Điều 13"
  , "Điều 13 khoản 1"
  , "Điều 13 khoản 2"
  , "Điều 13 khoản 3"
  , "Điều 13 khoản 4"
  , "Điều 14"
  , "Điều 14 khoản 1"
  , "Điều 14 khoản 2"
  , "Điều 14 khoản 3"
  , "Điều 14 khoản 4"
  , "Điều 14 khoản 5"
  , "Điều 14 khoản 6"
  , "Điều 14 khoản 6 điểm a"
  , "Điều 14 khoản 6 điểm b"
  , "Điều 14 khoản 6 điểm c"
  , "Điều 14 khoản 6 điểm d"
  , "Điều 14 khoản 6 điểm đ"
  , "Điều 14 khoản 6 điểm e"
  , "Điều 14 khoản 6 điểm g"
  , "Điều 14 khoản 6 điểm h"
  , "Điều 14 khoản 6 điểm i"
  , "Điều 14 khoản 6 điểm k"
  , "Điều 15"
  , "Điều 15 khoản 1"
  , "Điều 15 khoản 2"
  , "Điều 15 khoản 3"
  , "Điều 15 khoản 4"
  , "Điều 16"
  , "Điều 16 khoản 1"
  , "Điều 16 khoản 2"
  , "Điều 17"
  , "Điều 17 khoản 1"
  , "Điều 17 khoản 2"
  , "Điều 17 khoản 2 điểm a"
  , "Điều 17 khoản 2 điểm b"
  , "Điều 17 khoản 2 điểm c"
  , "Điều 18"
  , "Điều 18 khoản 1"
  , "Điều 18 khoản 2"
  , "Điều 18 khoản 3"
  , "Điều 18 khoản 3 điểm a"
  , "Điều 18 khoản 3 điểm b"
  , "Điều 18 khoản 4"
  , "Điều 18 khoản 4 điểm a"
  , "Điều 18 khoản 4 điểm b"
  , "Điều 18 khoản 4 điểm c"
  , "Điều 18 khoản 4 điểm d"
  , "Điều 18 khoản 4 điểm đ"
  , "Điều 18 khoản 4 điểm e"
  , "Điều 18 khoản 4 điểm g"
  , "Điều 18 khoản 4 điểm h"
  , "Điều 18 khoản 4 điểm i"
  , "Điều 18 khoản 4 điểm k"
  , "Điều 18 khoản 4 điểm l"
  , "Điều 18 khoản 4 điểm m"
  , "Điều 18 khoản 4 điểm n"
  , "Điều 18 khoản 4 điểm o"
  , "Điều 18 khoản 5"
  , "Điều 18 khoản 6"
  , "Điều 18 khoản 7"
  , "Điều 19"
  , "Điều 19 khoản 1"
  , "Điều 19 khoản 2"
  , "Điều 20"
  , "Điều 20 khoản 1"
  , "Điều 20 khoản 2"
  , "Điều 20 khoản 2 điểm a"
  , "Điều 20 khoản 2 điểm b"
  , "Điều 20 khoản 2 điểm c"
  , "Điều 20 khoản 2 điểm d"
  , "Điều 20 khoản 3"
  , "Điều 21"
  , "Điều 21 khoản 1"
  , "Điều 21 khoản 1 điểm a"
  , "Điều 21 khoản 1 điểm b"
  , "Điều 21 khoản 2"
  , "Điều 22"
  , "Điều 22 khoản 1"
  , "Điều 22 khoản 2"
  , "Điều 22 khoản 3"
  , "Điều 23"
  , "Điều 23 khoản 1"
  , "Điều 23 khoản 2"
  , "Điều 23 khoản 2 điểm a"
  , "Điều 23 khoản 2 điểm b"
  , "Điều 23 khoản 2 điểm c"
  , "Điều 23 khoản 2 điểm d"
  , "Điều 23 khoản 3"
  , "Điều 23 khoản 3 điểm a"
  , "Điều 23 khoản 3 điểm b"
  , "Điều 23 khoản 4"
  , "Điều 23 khoản 4 điểm a"
  , "Điều 23 khoản 4 điểm b"
  , "Điều 23 khoản 4 điểm c"
  , "Điều 24"
  , "Điều 24 khoản 1"
  , "Điều 24 khoản 2"
  , "Điều 24 khoản 3"
  , "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 1 điểm a"
  , "Điều 25 khoản 1 điểm b"
  , "Điều 25 khoản 1 điểm c"
  , "Điều 25 khoản 1 điểm d"
  , "Điều 25 khoản 2"
  , "Điều 25 khoản 3"
  , "Điều 26"
  , "Điều 26 khoản 1"
  , "Điều 26 khoản 2"
  , "Điều 26 khoản 3"
  , "Điều 27"
  , "Điều 27 khoản 1"
  , "Điều 27 khoản 2"
  , "Điều 27 khoản 2 điểm a"
  , "Điều 27 khoản 2 điểm b"
  , "Điều 27 khoản 2 điểm c"
  , "Điều 27 khoản 2 điểm d"
  , "Điều 27 khoản 2 điểm đ"
  , "Điều 27 khoản 3"
  , "Điều 27 khoản 3 điểm a"
  , "Điều 27 khoản 3 điểm b"
  , "Điều 27 khoản 3 điểm c"
  , "Điều 27 khoản 4"
  , "Điều 27 khoản 5"
  , "Điều 27 khoản 6"
  , "Điều 27 khoản 7"
  , "Điều 28"
  , "Điều 28 khoản 1"
  , "Điều 28 khoản 1 điểm a"
  , "Điều 28 khoản 1 điểm b"
  , "Điều 28 khoản 1 điểm c"
  , "Điều 28 khoản 1 điểm d"
  , "Điều 28 khoản 2"
  , "Điều 29"
  , "Điều 29 khoản 1"
  , "Điều 29 khoản 1 điểm a"
  , "Điều 29 khoản 1 điểm b"
  , "Điều 29 khoản 1 điểm c"
  , "Điều 29 khoản 2"
  , "Điều 29 khoản 3"
  , "Điều 30"
  , "Điều 30 khoản 1"
  , "Điều 30 khoản 1 điểm a"
  , "Điều 30 khoản 1 điểm b"
  , "Điều 30 khoản 1 điểm c"
  , "Điều 30 khoản 2"
  , "Điều 30 khoản 2 điểm a"
  , "Điều 30 khoản 2 điểm b"
  , "Điều 30 khoản 2 điểm c"
  , "Điều 30 khoản 2 điểm d"
  , "Điều 30 khoản 2 điểm đ"
  , "Điều 31"
  , "Điều 31 khoản 1"
  , "Điều 31 khoản 2"
  , "Điều 31 khoản 3"
  , "Điều 31 khoản 4"
  , "Điều 31 khoản 5"
  , "Điều 32"
  , "Điều 32 khoản 1"
  , "Điều 32 khoản 2"
  , "Điều 32 khoản 3"
  , "Điều 33"
  , "Điều 33 khoản 1"
  , "Điều 33 khoản 1 điểm a"
  , "Điều 33 khoản 1 điểm b"
  , "Điều 33 khoản 1 điểm c"
  , "Điều 33 khoản 1 điểm d"
  , "Điều 33 khoản 2"
  , "Điều 33 khoản 3"
  , "Điều 33 khoản 3 điểm a"
  , "Điều 33 khoản 3 điểm b"
  , "Điều 33 khoản 3 điểm c"
  , "Điều 33 khoản 3 điểm d"
  , "Điều 33 khoản 3 điểm đ"
  , "Điều 33 khoản 3 điểm e"
  , "Điều 33 khoản 3 điểm g"
  , "Điều 33 khoản 4"
  , "Điều 33 khoản 4 điểm a"
  , "Điều 33 khoản 4 điểm b"
  , "Điều 33 khoản 4 điểm c"
  , "Điều 33 khoản 4 điểm d"
  , "Điều 33 khoản 4 điểm đ"
  , "Điều 33 khoản 5"
  , "Điều 34"
  , "Điều 34 khoản 1"
  , "Điều 34 khoản 1 điểm a"
  , "Điều 34 khoản 1 điểm b"
  , "Điều 34 khoản 1 điểm c"
  , "Điều 34 khoản 1 điểm d"
  , "Điều 34 khoản 1 điểm đ"
  , "Điều 34 khoản 1 điểm e"
  , "Điều 34 khoản 1 điểm g"
  , "Điều 34 khoản 1 điểm h"
  , "Điều 34 khoản 2"
  , "Điều 34 khoản 2 điểm a"
  , "Điều 34 khoản 2 điểm b"
  , "Điều 34 khoản 2 điểm c"
  , "Điều 34 khoản 2 điểm d"
  , "Điều 34 khoản 2 điểm đ"
  , "Điều 34 khoản 2 điểm e"
  , "Điều 34 khoản 3"
  , "Điều 34 khoản 3 điểm a"
  , "Điều 34 khoản 3 điểm b"
  , "Điều 34 khoản 3 điểm c"
  , "Điều 34 khoản 3 điểm d"
  , "Điều 34 khoản 3 điểm đ"
  , "Điều 34 khoản 3 điểm e"
  , "Điều 34 khoản 4"
  , "Điều 34 khoản 5"
  , "Điều 34 khoản 6"
  , "Điều 35"
  , "Điều 35 khoản 1"
  , "Điều 35 khoản 1 điểm a"
  , "Điều 35 khoản 1 điểm b"
  , "Điều 35 khoản 2"
  , "Điều 35 khoản 3"
  , "Điều 35 khoản 4"
  , "Điều 35 khoản 5"
  , "Điều 35 khoản 6"
  , "Điều 36"
  , "Điều 36 khoản 1"
  , "Điều 36 khoản 2"
  , "Điều 36 khoản 2 điểm a"
  , "Điều 36 khoản 2 điểm b"
  , "Điều 36 khoản 2 điểm c"
  , "Điều 36 khoản 2 điểm d"
  , "Điều 36 khoản 2 điểm đ"
  , "Điều 36 khoản 2 điểm e"
  , "Điều 36 khoản 2 điểm g"
  , "Điều 36 khoản 2 điểm h"
  , "Điều 36 khoản 2 điểm i"
  , "Điều 36 khoản 3"
  , "Điều 36 khoản 3 điểm a"
  , "Điều 36 khoản 3 điểm b"
  , "Điều 36 khoản 3 điểm c"
  , "Điều 36 khoản 4"
  , "Điều 37"
  , "Điều 37 khoản 1"
  , "Điều 37 khoản 2"
  , "Điều 37 khoản 3"
  , "Điều 37 khoản 4"
  , "Điều 37 khoản 5"
  , "Điều 37 khoản 6"
  , "Điều 37 khoản 7"
  , "Điều 38"
  , "Điều 38 khoản 1"
  , "Điều 38 khoản 1 điểm a"
  , "Điều 38 khoản 1 điểm b"
  , "Điều 38 khoản 1 điểm c"
  , "Điều 38 khoản 1 điểm d"
  , "Điều 38 khoản 1 điểm đ"
  , "Điều 38 khoản 2"
  , "Điều 38 khoản 2 điểm a"
  , "Điều 38 khoản 2 điểm b"
  , "Điều 38 khoản 2 điểm c"
  , "Điều 38 khoản 3"
  , "Điều 39"
  , "Điều 39 khoản 1"
  , "Điều 39 khoản 1 điểm a"
  , "Điều 39 khoản 1 điểm b"
  , "Điều 39 khoản 1 điểm c"
  , "Điều 39 khoản 2"
  , "Điều 39 khoản 2 điểm a"
  , "Điều 39 khoản 2 điểm b"
  , "Điều 39 khoản 3"
  , "Điều 39 khoản 3 điểm a"
  , "Điều 39 khoản 3 điểm b"
  , "Điều 39 khoản 3 điểm c"
  , "Điều 39 khoản 3 điểm d"
  , "Điều 39 khoản 3 điểm đ"
  , "Điều 39 khoản 4"
  , "Điều 39 khoản 5"
  , "Điều 39 khoản 5 điểm a"
  , "Điều 39 khoản 5 điểm b"
  , "Điều 39 khoản 5 điểm c"
  , "Điều 39 khoản 6"
  , "Điều 39 khoản 6 điểm a"
  , "Điều 39 khoản 6 điểm b"
  , "Điều 39 khoản 6 điểm c"
  , "Điều 39 khoản 6 điểm d"
  , "Điều 39 khoản 6 điểm đ"
  , "Điều 39 khoản 6 điểm e"
  , "Điều 39 khoản 7"
  , "Điều 39 khoản 8"
  , "Điều 40"
  , "Điều 40 khoản 1"
  , "Điều 40 khoản 2"
  , "Điều 40 khoản 2 điểm a"
  , "Điều 40 khoản 2 điểm b"
  , "Điều 40 khoản 2 điểm c"
  , "Điều 40 khoản 3"
  , "Điều 40 khoản 3 điểm a"
  , "Điều 40 khoản 3 điểm b"
  , "Điều 40 khoản 4"
  , "Điều 41"
  , "Điều 41 khoản 1"
  , "Điều 41 khoản 1 điểm a"
  , "Điều 41 khoản 1 điểm b"
  , "Điều 41 khoản 2"
  , "Điều 41 khoản 2 điểm a"
  , "Điều 41 khoản 2 điểm b"
  , "Điều 41 khoản 2 điểm c"
  , "Điều 41 khoản 3"
  , "Điều 41 khoản 4"
  , "Điều 41 khoản 5"
  , "Điều 41 khoản 6"
  , "Điều 41 khoản 7"
  , "Điều 41 khoản 8"
  , "Điều 42"
  , "Điều 42 khoản 1"
  , "Điều 42 khoản 2"
  , "Điều 42 khoản 3"
  , "Điều 42 khoản 4"
  , "Điều 42 khoản 5"
  , "Điều 42 khoản 5 điểm a"
  , "Điều 42 khoản 5 điểm b"
  , "Điều 42 khoản 5 điểm c"
  , "Điều 42 khoản 5 điểm d"
  , "Điều 42 khoản 5 điểm đ"
  , "Điều 42 khoản 5 điểm e"
  , "Điều 42 khoản 5 điểm g"
  , "Điều 42 khoản 5 điểm h"
  , "Điều 42 khoản 6"
  , "Điều 43"
  , "Điều 43 khoản 1"
  , "Điều 43 khoản 2"
  , "Điều 43 khoản 2 điểm a"
  , "Điều 43 khoản 2 điểm b"
  , "Điều 43 khoản 2 điểm c"
  , "Điều 43 khoản 2 điểm d"
  , "Điều 43 khoản 2 điểm đ"
  , "Điều 44"
  , "Điều 44 khoản 1"
  , "Điều 44 khoản 2"
  , "Điều 44 khoản 3"
  , "Điều 44 khoản 4"
  , "Điều 44 khoản 5"
  , "Điều 45"
  , "Điều 45 khoản 1"
  , "Điều 45 khoản 1 điểm a"
  , "Điều 45 khoản 1 điểm b"
  , "Điều 45 khoản 1 điểm c"
  , "Điều 45 khoản 1 điểm d"
  , "Điều 45 khoản 1 điểm đ"
  , "Điều 45 khoản 1 điểm e"
  , "Điều 45 khoản 2"
  , "Điều 45 khoản 2 điểm a"
  , "Điều 45 khoản 2 điểm b"
  , "Điều 45 khoản 2 điểm c"
  , "Điều 45 khoản 2 điểm d"
  , "Điều 45 khoản 2 điểm đ"
  , "Điều 45 khoản 2 điểm e"
  , "Điều 45 khoản 2 điểm g"
  , "Điều 46"
  , "Điều 46 khoản 1"
  , "Điều 46 khoản 1 điểm a"
  , "Điều 46 khoản 1 điểm b"
  , "Điều 46 khoản 2"
  , "Điều 46 khoản 3"
  , "Điều 46 khoản 4"
  , "Điều 46 khoản 5"
  , "Điều 46 khoản 6"
  , "Điều 47"
  , "Điều 47 khoản 1"
  , "Điều 47 khoản 1 điểm a"
  , "Điều 47 khoản 1 điểm b"
  , "Điều 47 khoản 1 điểm c"
  , "Điều 47 khoản 1 điểm d"
  , "Điều 47 khoản 1 điểm đ"
  , "Điều 47 khoản 1 điểm e"
  , "Điều 47 khoản 2"
  , "Điều 48"
  , "Điều 48 khoản 1"
  , "Điều 48 khoản 1 điểm a"
  , "Điều 48 khoản 1 điểm b"
  , "Điều 48 khoản 1 điểm c"
  , "Điều 48 khoản 2"
  , "Điều 49"
  , "Điều 49 khoản 1"
  , "Điều 49 khoản 1 điểm a"
  , "Điều 49 khoản 1 điểm b"
  , "Điều 49 khoản 1 điểm c"
  , "Điều 49 khoản 1 điểm d"
  , "Điều 49 khoản 1 điểm đ"
  , "Điều 49 khoản 1 điểm e"
  , "Điều 49 khoản 2"
  , "Điều 50"
  , "Điều 50 khoản 1"
  , "Điều 50 khoản 1 điểm a"
  , "Điều 50 khoản 1 điểm b"
  , "Điều 50 khoản 1 điểm c"
  , "Điều 50 khoản 2"
  , "Điều 50 khoản 2 điểm a"
  , "Điều 50 khoản 2 điểm b"
  , "Điều 51"
  , "Điều 51 khoản 1"
  , "Điều 51 khoản 2"
  , "Điều 51 khoản 3"
  , "Điều 51 khoản 4"
  , "Điều 51 khoản 5"
  , "Điều 51 khoản 6"
  , "Điều 52"
  , "Điều 52 khoản 1"
  , "Điều 52 khoản 1 điểm a"
  , "Điều 52 khoản 1 điểm b"
  , "Điều 52 khoản 1 điểm c"
  , "Điều 52 khoản 2"
  , "Điều 52 khoản 2 điểm a"
  , "Điều 52 khoản 2 điểm b"
  , "Điều 52 khoản 3"
  , "Điều 52 khoản 3 điểm a"
  , "Điều 52 khoản 3 điểm b"
  , "Điều 52 khoản 3 điểm c"
  , "Điều 52 khoản 4"
  , "Điều 52 khoản 4 điểm a"
  , "Điều 52 khoản 4 điểm b"
  , "Điều 52 khoản 4 điểm c"
  , "Điều 52 khoản 4 điểm d"
  , "Điều 52 khoản 4 điểm đ"
  , "Điều 52 khoản 4 điểm e"
  , "Điều 52 khoản 5"
  , "Điều 52 khoản 6"
  , "Điều 52 khoản 7"
  , "Điều 52 khoản 8"
  , "Điều 52 khoản 9"
  , "Điều 53"
  , "Điều 53 khoản 1"
  , "Điều 53 khoản 2"
  , "Điều 53 khoản 3"
  , "Điều 53 khoản 4"
  , "Điều 53 khoản 5"
  , "Điều 53 khoản 6"
  , "Điều 53 khoản 7"
  , "Điều 54"
  , "Điều 54 khoản 1"
  , "Điều 54 khoản 2"
  , "Điều 54 khoản 3"
  , "Điều 55"
  , "Điều 55 khoản 1"
  , "Điều 55 khoản 2"
  , "Điều 55 khoản 3"
  , "Điều 55 khoản 3 điểm a"
  , "Điều 55 khoản 3 điểm b"
  , "Điều 55 khoản 3 điểm c"
  , "Điều 55 khoản 3 điểm d"
  , "Điều 55 khoản 4"
  , "Điều 56"
  , "Điều 56 khoản 1"
  , "Điều 56 khoản 1 điểm a"
  , "Điều 56 khoản 1 điểm b"
  , "Điều 56 khoản 1 điểm c"
  , "Điều 56 khoản 1 điểm d"
  , "Điều 56 khoản 2"
  , "Điều 56 khoản 2 điểm a"
  , "Điều 56 khoản 2 điểm b"
  , "Điều 56 khoản 2 điểm c"
  , "Điều 56 khoản 2 điểm d"
  , "Điều 56 khoản 2 điểm đ"
  , "Điều 56 khoản 3"
  , "Điều 56 khoản 4"
  , "Điều 56 khoản 5"
  , "Điều 57"
  , "Điều 57 khoản 1"
  , "Điều 57 khoản 1 điểm a"
  , "Điều 57 khoản 1 điểm b"
  , "Điều 57 khoản 1 điểm c"
  , "Điều 57 khoản 1 điểm d"
  , "Điều 57 khoản 1 điểm đ"
  , "Điều 57 khoản 1 điểm e"
  , "Điều 57 khoản 1 điểm g"
  , "Điều 57 khoản 1 điểm h"
  , "Điều 57 khoản 1 điểm i"
  , "Điều 57 khoản 1 điểm k"
  , "Điều 57 khoản 1 điểm l"
  , "Điều 57 khoản 1 điểm m"
  , "Điều 57 khoản 1 điểm n"
  , "Điều 57 khoản 1 điểm o"
  , "Điều 57 khoản 1 điểm p"
  , "Điều 57 khoản 2"
  , "Điều 57 khoản 3"
  , "Điều 57 khoản 4"
  , "Điều 57 khoản 5"
  , "Điều 57 khoản 5 điểm a"
  , "Điều 57 khoản 5 điểm b"
  , "Điều 57 khoản 5 điểm c"
  , "Điều 57 khoản 6"
  , "Điều 57 khoản 6 điểm a"
  , "Điều 57 khoản 6 điểm b"
  , "Điều 57 khoản 6 điểm c"
  , "Điều 57 khoản 6 điểm d"
  , "Điều 57 khoản 7"
  , "Điều 57 khoản 7 điểm a"
  , "Điều 57 khoản 7 điểm b"
  , "Điều 57 khoản 8"
  , "Điều 57 khoản 8 điểm a"
  , "Điều 57 khoản 8 điểm b"
  , "Điều 57 khoản 8 điểm c"
  , "Điều 57 khoản 8 điểm d"
  , "Điều 57 khoản 9"
  , "Điều 58"
  , "Điều 58 khoản 1"
  , "Điều 58 khoản 2"
  , "Điều 58 khoản 3"
  , "Điều 58 khoản 4"
  , "Điều 58 khoản 5"
  , "Điều 58 khoản 6"
  , "Điều 59"
  , "Điều 59 khoản 1"
  , "Điều 59 khoản 1 điểm a"
  , "Điều 59 khoản 1 điểm b"
  , "Điều 59 khoản 1 điểm c"
  , "Điều 59 khoản 1 điểm d"
  , "Điều 59 khoản 1 điểm đ"
  , "Điều 59 khoản 1 điểm e"
  , "Điều 59 khoản 2"
  , "Điều 59 khoản 3"
  , "Điều 60"
  , "Điều 60 khoản 1"
  , "Điều 60 khoản 2"
  , "Điều 60 khoản 3"
  , "Điều 60 khoản 3 điểm a"
  , "Điều 60 khoản 3 điểm b"
  , "Điều 60 khoản 3 điểm c"
  , "Điều 60 khoản 3 điểm d"
  , "Điều 60 khoản 3 điểm đ"
  , "Điều 60 khoản 3 điểm e"
  , "Điều 60 khoản 4"
  , "Điều 60 khoản 5"
  , "Điều 60 khoản 6"
  , "Điều 60 khoản 7"
  , "Điều 60 khoản 8"
  , "Điều 61"
  , "Điều 61 khoản 1"
  , "Điều 61 khoản 2"
  , "Điều 61 khoản 3"
  , "Điều 61 khoản 4"
  , "Điều 61 khoản 5"
  , "Điều 61 khoản 6"
  , "Điều 61 khoản 7"
  , "Điều 62"
  , "Điều 62 khoản 1"
  , "Điều 62 khoản 2"
  , "Điều 62 khoản 2 điểm a"
  , "Điều 62 khoản 2 điểm b"
  , "Điều 62 khoản 2 điểm c"
  , "Điều 62 khoản 2 điểm d"
  , "Điều 62 khoản 2 điểm đ"
  , "Điều 62 khoản 2 điểm e"
  , "Điều 62 khoản 3"
  , "Điều 62 khoản 4"
  , "Điều 62 khoản 5"
  , "Điều 62 khoản 5 điểm a"
  , "Điều 62 khoản 5 điểm b"
  , "Điều 62 khoản 5 điểm c"
  , "Điều 62 khoản 6"
  , "Điều 62 khoản 7"
  , "Điều 63"
  , "Điều 63 khoản 1"
  , "Điều 63 khoản 2"
  , "Điều 63 khoản 3"
  , "Điều 63 khoản 4"
  , "Điều 63 khoản 5"
  , "Điều 64"
  , "Điều 64 khoản 1"
  , "Điều 64 khoản 2"
  , "Điều 65"
  , "Điều 65 khoản 1"
  , "Điều 65 khoản 1 điểm a"
  , "Điều 65 khoản 1 điểm b"
  , "Điều 65 khoản 1 điểm c"
  , "Điều 65 khoản 2"
  , "Điều 65 khoản 2 điểm a"
  , "Điều 65 khoản 2 điểm b"
  , "Điều 65 khoản 3"
  , "Điều 65 khoản 3 điểm a"
  , "Điều 65 khoản 3 điểm b"
  , "Điều 65 khoản 4"
  , "Điều 65 khoản 4 điểm a"
  , "Điều 65 khoản 4 điểm b"
  , "Điều 65 khoản 4 điểm c"
  , "Điều 65 khoản 4 điểm d"
  , "Điều 65 khoản 4 điểm đ"
  , "Điều 65 khoản 4 điểm e"
  , "Điều 65 khoản 4 điểm g"
  , "Điều 65 khoản 4 điểm h"
  , "Điều 65 khoản 4 điểm i"
  , "Điều 65 khoản 4 điểm k"
  , "Điều 65 khoản 5"
  , "Điều 65 khoản 5 điểm a"
  , "Điều 65 khoản 5 điểm b"
  , "Điều 65 khoản 5 điểm c"
  , "Điều 65 khoản 5 điểm d"
  , "Điều 65 khoản 5 điểm đ"
  , "Điều 65 khoản 6"
  , "Điều 65 khoản 6 điểm a"
  , "Điều 65 khoản 6 điểm b"
  , "Điều 65 khoản 6 điểm c"
  , "Điều 65 khoản 6 điểm d"
  , "Điều 65 khoản 7"
  , "Điều 65 khoản 8"
  , "Điều 66"
  , "Điều 66 khoản 1"
  , "Điều 66 khoản 2"
  , "Điều 66 khoản 3"
  , "Điều 66 khoản 4"
  , "Điều 67"
  , "Điều 67 khoản 1"
  , "Điều 67 khoản 2"
  , "Điều 67 khoản 3"
  , "Điều 67 khoản 4"
  , "Điều 67 khoản 5"
  , "Điều 67 khoản 6"
  , "Điều 67 khoản 7"
  , "Điều 68"
  , "Điều 68 khoản 1"
  , "Điều 68 khoản 2"
  , "Điều 68 khoản 3"
  , "Điều 69"
  , "Điều 69 khoản 1"
  , "Điều 69 khoản 2"
  , "Điều 69 khoản 3"
  , "Điều 69 khoản 4"
  , "Điều 70"
  , "Điều 70 khoản 1"
  , "Điều 70 khoản 2"
  , "Điều 70 khoản 3"
  , "Điều 71"
  , "Điều 71 khoản 1"
  , "Điều 71 khoản 1 điểm a"
  , "Điều 71 khoản 1 điểm b"
  , "Điều 71 khoản 1 điểm c"
  , "Điều 71 khoản 2"
  , "Điều 71 khoản 3"
  , "Điều 71 khoản 4"
  , "Điều 72"
  , "Điều 72 khoản 1"
  , "Điều 72 khoản 1 điểm a"
  , "Điều 72 khoản 1 điểm b"
  , "Điều 72 khoản 1 điểm c"
  , "Điều 72 khoản 1 điểm d"
  , "Điều 72 khoản 1 điểm đ"
  , "Điều 72 khoản 2"
  , "Điều 72 khoản 2 điểm a"
  , "Điều 72 khoản 2 điểm b"
  , "Điều 72 khoản 2 điểm c"
  , "Điều 73"
  , "Điều 73 khoản 1"
  , "Điều 73 khoản 1 điểm a"
  , "Điều 73 khoản 1 điểm b"
  , "Điều 73 khoản 1 điểm c"
  , "Điều 73 khoản 2"
  , "Điều 74"
  , "Điều 74 khoản 1"
  , "Điều 74 khoản 2"
  , "Điều 74 khoản 3"
  , "Điều 75"
  , "Điều 75 khoản 1"
  , "Điều 75 khoản 2"
  , "Điều 75 khoản 3"
  , "Điều 75 khoản 4"
  , "Điều 75 khoản 4 điểm a"
  , "Điều 75 khoản 4 điểm b"
  , "Điều 75 khoản 4 điểm c"
  , "Điều 75 khoản 4 điểm d"
  , "Điều 75 khoản 4 điểm đ"
  , "Điều 75 khoản 4 điểm e"
  , "Điều 75 khoản 4 điểm g"
  , "Điều 75 khoản 4 điểm h"
  , "Điều 75 khoản 5"
  , "Điều 76"
  , "Điều 76 khoản 1"
  , "Điều 76 khoản 2"
  , "Điều 76 khoản 3"
  , "Điều 76 khoản 3 điểm a"
  , "Điều 76 khoản 3 điểm b"
  , "Điều 76 khoản 3 điểm c"
  , "Điều 76 khoản 3 điểm d"
  , "Điều 76 khoản 3 điểm đ"
  , "Điều 77"
  , "Điều 77 khoản 1"
  , "Điều 77 khoản 2"
  , "Điều 77 khoản 3"
  , "Điều 77 khoản 3 điểm a"
  , "Điều 77 khoản 3 điểm b"
  , "Điều 77 khoản 3 điểm c"
  , "Điều 77 khoản 4"
  , "Điều 78"
  , "Điều 78 khoản 1"
  , "Điều 78 khoản 2"
  , "Điều 78 khoản 2 điểm a"
  , "Điều 78 khoản 2 điểm b"
  , "Điều 78 khoản 2 điểm c"
  , "Điều 79"
  , "Điều 79 khoản 1"
  , "Điều 79 khoản 1 điểm a"
  , "Điều 79 khoản 1 điểm b"
  , "Điều 79 khoản 2"
  , "Điều 79 khoản 2 điểm a"
  , "Điều 79 khoản 2 điểm b"
  , "Điều 80"
  , "Điều 80 khoản 1"
  , "Điều 80 khoản 1 điểm a"
  , "Điều 80 khoản 1 điểm b"
  , "Điều 80 khoản 1 điểm c"
  , "Điều 80 khoản 2"
  , "Điều 80 khoản 2 điểm a"
  , "Điều 80 khoản 2 điểm b"
  , "Điều 80 khoản 2 điểm c"
  , "Điều 80 khoản 2 điểm d"
  , "Điều 80 khoản 2 điểm đ"
  , "Điều 80 khoản 3"
  , "Điều 80 khoản 4"
  , "Điều 81"
  , "Điều 81 khoản 1"
  , "Điều 81 khoản 2"
  , "Điều 81 khoản 3"
  , "Điều 81 khoản 4"
  , "Điều 81 khoản 5"
  , "Điều 81 khoản 6"
  , "Điều 82"
  , "Điều 82 khoản 1"
  , "Điều 82 khoản 2"
  , "Điều 82 khoản 3"
  , "Điều 82 khoản 4"
  , "Điều 82 khoản 5"
  , "Điều 83"
  , "Điều 83 khoản 1"
  , "Điều 83 khoản 1 điểm a"
  , "Điều 83 khoản 1 điểm b"
  , "Điều 83 khoản 1 điểm c"
  , "Điều 83 khoản 1 điểm d"
  , "Điều 83 khoản 1 điểm đ"
  , "Điều 83 khoản 2"
  , "Điều 83 khoản 2 điểm a"
  , "Điều 83 khoản 2 điểm b"
  , "Điều 83 khoản 2 điểm c"
  , "Điều 83 khoản 2 điểm d"
  , "Điều 83 khoản 2 điểm đ"
  , "Điều 83 khoản 2 điểm e"
  , "Điều 83 khoản 2 điểm g"
  , "Điều 83 khoản 2 điểm h"
  , "Điều 83 khoản 3"
  , "Điều 83 khoản 4"
  , "Điều 84"
  , "Điều 84 khoản 1"
  , "Điều 84 khoản 2"
  , "Điều 84 khoản 3"
  , "Điều 84 khoản 4"
  , "Điều 84 khoản 5"
  , "Điều 85"
  , "Điều 85 khoản 1"
  , "Điều 85 khoản 2"
  , "Điều 85 khoản 2 điểm a"
  , "Điều 85 khoản 2 điểm b"
  , "Điều 85 khoản 3"
  , "Điều 85 khoản 3 điểm a"
  , "Điều 85 khoản 3 điểm b"
  , "Điều 85 khoản 4"
  , "Điều 85 khoản 4 điểm a"
  , "Điều 85 khoản 4 điểm b"
  , "Điều 85 khoản 4 điểm c"
  , "Điều 85 khoản 5"
  , "Điều 86"
  , "Điều 86 khoản 1"
  , "Điều 86 khoản 2"
  , "Điều 86 khoản 3"
  , "Điều 86 khoản 4"
  , "Điều 86 khoản 5"
  , "Điều 86 khoản 6"
  , "Điều 86 khoản 7"
  , "Điều 86 khoản 8"
  , "Điều 86 khoản 9"
  , "Điều 86 khoản 10"
  , "Điều 86 khoản 11"
  , "Điều 86 khoản 12"
  , "Điều 86 khoản 13"
  , "Điều 87"
  , "Điều 87 khoản 1"
  , "Điều 87 khoản 2"
  , "Điều 87 khoản 3"
  , "Điều 87 khoản 4"
  , "Điều 87 khoản 5"
  , "Điều 87 khoản 6"
  , "Điều 87 khoản 7"
  , "Điều 87 khoản 8"
  , "Điều 88"
  , "Điều 88 khoản 1"
  , "Điều 88 khoản 2"
  , "Điều 88 khoản 3"
  , "Điều 88 khoản 4"
  , "Điều 89"
  , "Điều 89 khoản 1"
  , "Điều 89 khoản 2"
  , "Điều 89 khoản 2 điểm a"
  , "Điều 89 khoản 2 điểm b"
  , "Điều 89 khoản 2 điểm c"
  , "Điều 89 khoản 2 điểm d"
  , "Điều 89 khoản 2 điểm đ"
  , "Điều 89 khoản 2 điểm e"
  , "Điều 89 khoản 2 điểm g"
  , "Điều 89 khoản 2 điểm h"
  , "Điều 89 khoản 2 điểm i"
  , "Điều 89 khoản 2 điểm k"
  , "Điều 89 khoản 2 điểm l"
  , "Điều 89 khoản 3"
  , "Điều 89 khoản 3 điểm a"
  , "Điều 89 khoản 3 điểm b"
  , "Điều 89 khoản 3 điểm c"
  , "Điều 89 khoản 3 điểm d"
  , "Điều 89 khoản 3 điểm đ"
  , "Điều 89 khoản 3 điểm e"
  , "Điều 89 khoản 3 điểm g"
  , "Điều 89 khoản 3 điểm h"
  , "Điều 89 khoản 3 điểm i"
  , "Điều 89 khoản 3 điểm k"
  , "Điều 89 khoản 3 điểm l"
  , "Điều 89 khoản 3 điểm m"
  , "Điều 89 khoản 3 điểm n"
  , "Điều 89 khoản 4"
  , "Điều 89 khoản 5"
  , "Điều 89 khoản 6"
  , "Điều 89 khoản 7" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "36/2024/QH15", docType := .law, effective := ⟨2025, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "Điều 9:9.1.a" .prohibition "dieu_khien_phuong_tien" (.not (.sit 0)) [] "Điều 9 khoản 1" []
  , nrm "Điều 9:9.2" .prohibition "dieu_khien_phuong_tien" (.sit 1) [] "Điều 9 khoản 2" []
  , nrm "Điều 9:9.3" .prohibition "dieu_khien_phuong_tien" (.sit 2) [] "Điều 9 khoản 3" []
  , nrm "Điều 9:9.4" .prohibition "chong_doi_khong_chap_hanh_hieu_lenh" .tt [] "Điều 9 khoản 4" []
  , nrm "Điều 9:9.5.a" .prohibition "dua_xe_to_chuc_co_vu_dua_xe" (.or (.sit 3) (.sit 5)) [] "Điều 9 khoản 5" []
  , nrm "Điều 9:9.6" .prohibition "dieu_khien_phuong_tien" (.sit 4) [] "Điều 9 khoản 6" []
  , nrm "Điều 9:9.7" .prohibition "giao_xe_cho_nguoi_khong_du_dieu_kien" (.sit 5) [] "Điều 9 khoản 7" []
  , nrm "Điều 9:9.8" .prohibition "dua_xe_khong_dam_bao_an_toan_vao_giao_thong" (.sit 5) [] "Điều 9 khoản 8" []
  , nrm "Điều 9:9.9" .prohibition "nhap_khau_san_xuat_lap_rap_xe" (.sit 5) [] "Điều 9 khoản 9" []
  , nrm "Điều 9:9.10" .prohibition "cai_tao_xe" (.not (.sit 6)) [] "Điều 9 khoản 10" []
  , nrm "Điều 9:9.11" .prohibition "cai_tao_xe" (.sit 5) [] "Điều 9 khoản 11" []
  , nrm "Điều 9:9.12" .prohibition "can_thiep_phan_mem_gian_lan_kiem_dinh" (.sit 5) [] "Điều 9 khoản 12" []
  , nrm "Điều 9:9.13" .prohibition "cho_hang_cho_nguoi" (.sit 7) [] "Điều 9 khoản 13" []
  , nrm "Điều 9:9.14" .prohibition "van_chuyen_hang_cam_hang_nguy_hiem" (.sit 5) [] "Điều 9 khoản 14" []
  , nrm "Điều 9:9.15" .prohibition "tranh_gianh_ep_buoc_hanh_khach" (.sit 5) [] "Điều 9 khoản 15" []
  , nrm "Điều 9:9.16" .prohibition "lap_thiet_bi_am_thanh_anh_sang_gay_mat_trat_tu" (.sit 5) [] "Điều 9 khoản 16" []
  , nrm "Điều 9:9.17" .prohibition "san_xuat_mua_ban_sua_bien_so_xe" (.sit 5) [] "Điều 9 khoản 17" []
  , nrm "Điều 9:9.18" .prohibition "lam_gian_doan_thiet_bi_giam_sat_hanh_trinh" (.sit 5) [] "Điều 9 khoản 18" []
  , nrm "Điều 9:9.19" .prohibition "pha_hoai_thiet_bi_dieu_khien_giao_thong" (.sit 5) [] "Điều 9 khoản 19" []
  , nrm "Điều 9:9.20" .prohibition "dat_chuong_ngai_vat_xa_thai_tren_duong" (.sit 5) [] "Điều 9 khoản 20" []
  , nrm "Điều 9:9.21" .prohibition "can_tro_nem_vat_vao_nguoi_phuong_tien" (.sit 5) [] "Điều 9 khoản 21" []
  , nrm "Điều 9:9.22" .prohibition "loi_dung_nhiem_vu_chuc_vu_vi_pham" (.sit 5) [] "Điều 9 khoản 22" []
  , nrm "Điều 9:9.23" .prohibition "loi_dung_nhiem_vu_chuc_vu_vi_pham" (.sit 5) [] "Điều 9 khoản 23" []
  , nrm "Điều 9:9.24" .prohibition "su_dung_quyen_xe_uu_tien" (.not (.sit 8)) [] "Điều 9 khoản 24" []
  , nrm "Điều 9:9.25" .prohibition "khai_bao_gian_doi_tron_tranh_trach_nhiem" (.sit 5) [] "Điều 9 khoản 25" []
  , nrm "Điều 9:9.26" .prohibition "bo_tron_khong_cuu_giup_khi_tai_nan" (.sit 5) [] "Điều 9 khoản 26" []
  , nrm "Điều 9:9.27" .prohibition "dieu_khien_vat_the_bay_tren_duong" (.not (.sit 9)) [] "Điều 9 khoản 27" []
  , nrm "Điều 9:9.28" .prohibition "vi_pham_quy_tac_giao_thong_khac" (.sit 5) [] "Điều 9 khoản 28" []
  , nrm "Điều 30:30.1.a" .obligation "di_bo_tren_duong" .tt [] "Điều 30 khoản 1 điểm a" []
  , nrm "Điều 30:30.1.b" .obligation "qua_duong" (.and (.sit 11) (.sit 12)) [] "Điều 30 khoản 1 điểm a" []
  , nrm "Điều 30:30.1.b.alt" .obligation "qua_duong" (.and (.not (.sit 11)) (.and (.sit 13) (.sit 12))) [] "Điều 30 khoản 1 điểm a" []
  , nrm "Điều 30:30.1.c" .obligation "qua_duong" (.and (.sit 13) (.sit 12)) [] "Điều 30 khoản 1 điểm a" []
  , nrm "Điều 30:30.1.c.prohibition" .obligation "vuot_dai_phan_cach_bam_phuong_tien" (.not (.sit 13)) [] "Điều 30 khoản 1 điểm c" []
  , nrm "Điều 30:30.1.c.prohibition2" .obligation "mang_vac_vat_cong_kenh" (.not (.sit 13)) [] "Điều 30 khoản 1 điểm c" []
  , nrm "Điều 30:30.2.a" .obligation "qua_duong" (.and (.sit 14) (.not (.sit 19))) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.b" .obligation "di_xe_lan_tren_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.c" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.d" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.e" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.f" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.g" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.h" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.i" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.j" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.k" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.l" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.m" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.n" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.o" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.p" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.q" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.r" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.s" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.t" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.u" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.v" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.w" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.x" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.y" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.z" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a1" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a2" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a3" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a4" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a5" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a6" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a7" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a8" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a9" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a10" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a11" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a12" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a13" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a14" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a15" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a16" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a17" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a18" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a19" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a20" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a21" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a22" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a23" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a24" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a25" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a26" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a27" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a28" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a29" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a30" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a31" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a32" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a33" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a34" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a35" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" []
  , nrm "Điều 30:30.2.a36" .obligation "qua_duong" (.and (.sit 15) (.sit 10)) [] "Điều 30 khoản 2 điểm a" [] ]

def notEncoded : List (String × String) :=
  [ ("Điều 30", "Tiêu đề điều liệt kê các nhóm đối tượng (trẻ em, phụ nữ mang thai, người già yếu, người khuyết tật, người mất năng lực hành vi dân sự) nhưng nội dung chỉ chi tiết hóa quy định cho một số nhóm cụ thể (trẻ em dưới 07 tuổi, người khuyết tật đi xe lăn, người khiếm thị, người mất năng lực hành vi dân sự). Các nhóm còn lại (phụ nữ mang thai, người già yếu) không có điều khoản riêng trong Điều 30 mà được ngầm hiểu áp dụng quy định chung của người đi bộ hoặc cần thêm thuật ngữ mới để mã hóa. Do bảng thuật ngữ hiện tại chưa có act cho 'phụ nữ mang thai' hay 'người già yếu', và luật không nêu rõ hành vi cụ thể ngoài việc 'được quy định như sau' (mà nội dung dưới chỉ nói đến trẻ em, người khuyết tật, người khiếm thị, người mất năng lực), nên các nhóm này chưa được mã hóa trong norms.")
  , ("Điều 30", "Khoản 2 điểm b quy định về 'người khuyết tật sử dụng xe lăn' nhưng không phân biệt rõ hành vi đi bộ hay đi xe. Atom 'di_xe_lan_tren_duong' chỉ mã hóa cho việc đi xe. Việc người khuyết tật đi bộ (không dùng xe) có được quy định cụ thể trong khoản này hay không? Luật ghi 'người khuyết tật sử dụng xe lăn... phải đi trên vỉa hè', ngụ ý nếu không dùng xe thì áp dụng điều gì? Cần làm rõ.")
  , ("Điều 30", "Khoản 2 điểm c quy định về 'người khiếm thị'. Atom 'loai_nguoi_di_duong' có nhãn 'người khiếm thị', nhưng không có act cụ thể cho hành vi của người này (ngoài qua_duong). Cần xem xét có nên tạo act mới hay không, hoặc để trong not_encoded vì chưa có act phù hợp.")
  , ("Điều 30", "Khoản 2 điểm đ quy định về nghĩa vụ 'giúp đỡ' của mọi người. Đây là một hành vi tích cực (bắt buộc giúp đỡ) chứ không phải cấm hay điều kiện. Tuy nhiên, bảng thuật ngữ hiện tại chỉ có các act liên quan đến vi phạm hoặc điều khiển phương tiện. Hành vi 'giúp đỡ' chưa có act tương ứng trong bảng. Do đó, khoản này chưa được mã hóa vào norms mà để trong not_encoded.") ]

def acts : List Act := ["bo_tron_khong_cuu_giup_khi_tai_nan", "cai_tao_xe", "can_thiep_phan_mem_gian_lan_kiem_dinh", "can_tro_nem_vat_vao_nguoi_phuong_tien", "cho_hang_cho_nguoi", "chong_doi_khong_chap_hanh_hieu_lenh", "dat_chuong_ngai_vat_xa_thai_tren_duong", "di_bo_tren_duong", "di_xe_lan_tren_duong", "dieu_khien_phuong_tien", "dieu_khien_vat_the_bay_tren_duong", "dua_xe_khong_dam_bao_an_toan_vao_giao_thong", "dua_xe_to_chuc_co_vu_dua_xe", "giao_xe_cho_nguoi_khong_du_dieu_kien", "khai_bao_gian_doi_tron_tranh_trach_nhiem", "lam_gian_doan_thiet_bi_giam_sat_hanh_trinh", "lap_thiet_bi_am_thanh_anh_sang_gay_mat_trat_tu", "loi_dung_nhiem_vu_chuc_vu_vi_pham", "mang_vac_vat_cong_kenh", "nhap_khau_san_xuat_lap_rap_xe", "pha_hoai_thiet_bi_dieu_khien_giao_thong", "qua_duong", "san_xuat_mua_ban_sua_bien_so_xe", "su_dung_quyen_xe_uu_tien", "tranh_gianh_ep_buoc_hanh_khach", "van_chuyen_hang_cam_hang_nguy_hiem", "vi_pham_quy_tac_giao_thong_khac", "vuot_dai_phan_cach_bam_phuong_tien"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
