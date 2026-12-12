import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 9, 11, 12, 13, 25 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 9: Điều 9 khoản 4 liệt kê ba hành vi: sử dụng, mua, bán. Vì bảng thuật ngữ chỉ có 'mua_thuoc_la' và 'ban_thuoc_la', tôi đã tách ra hai norms riêng biệt cho việc mua và bán của người dưới 18 tuổi. Hành vi 'sử dụng' của người dưới 18 tuổi không được mã hóa vì thiếu act tương ứng trong bảng thuật ngữ (quy tắc G), trừ khi có act mới.
* Điều 9: Điều 9 khoản 6 liệt kê hai hành vi: bán và cung cấp. Tôi đã tách ra hai norms riêng biệt cho việc bán và cung cấp cho người dưới 18 tuổi.
* Điều 9: Điều 9 khoản 7 liệt kê ba hành vi: bán bằng máy tự động, hút tại địa điểm cấm, bán tại địa điểm cấm. Tôi đã tách ra ba norms riêng biệt. Lưu ý rằng 'hút' cũng bị cấm tại địa điểm cấm, nên tôi thêm một norm cho hành vi 'hut_thuoc_la' với điều kiện tương ứng.
* Điều 9: Điều 9 khoản 3 có ngoại lệ 'trừ trường hợp quy định tại Điều 16'. Tôi đã mã hóa ngoại lệ này bằng atom 'thuoc_truong_hop_tai_tro_dieu_16' (quy tắc 8).
* Điều 9: Các hành vi 'sử dụng', 'hút' của người dưới 18 tuổi trong khoản 4 không được mã hóa thành norm riêng vì thiếu act tương ứng trong bảng thuật ngữ. Nếu cần, phải thêm act mới hoặc để vào not_encoded.
* Điều 9: Điều kiện 'tai_dia_diem_co_quy_dinh_cam' (nguồn: Điều 9 khoản 7) là một khái niệm mở về địa điểm cấm, không được định nghĩa cụ thể trong văn bản này mà sẽ được xác định bởi các điều khác (như Điều 11, 12). Do đó, tôi dùng nó như một atom tình huống bool để biểu diễn điều kiện 'tại địa điểm có quy định cấm'.
* Điều 11: Tiêu đề Điều 11 «Địa điểm cấm hút thuốc lá hoàn toàn» xác định tính chất của tất cả các khoản dưới nó là lệnh cấm (prohibition) đối với hành vi hút thuốc lá.
* Điều 11: Điều kiện cho mỗi lệnh cấm là 'true' vì luật không nêu điều kiện tiên quyết nào khác ngoài việc địa điểm thuộc danh sách.
* Điều 11: Khoản 1 và Khoản 2 liệt kê các loại địa điểm cụ thể. Việc mã hóa từng điểm (a, b, c...) thành các mục riêng biệt phản ánh cấu trúc của danh sách cấm.
* Điều 11: Trong Khoản 2 điểm c, cụm «trừ các trường hợp quy định tại khoản 1 Điều này» được xử lý trong trường «exceptions» bằng cách tham chiếu đến source của Khoản 1. Tương tự cho tham chiếu đến Điều 12.
* Điều 11: Khoản 3 áp dụng cho phương tiện giao thông công cộng (ôtô, tàu bay, tàu điện).
* Điều 11: Không đề xuất thuật ngữ mới vì tất cả các hành vi và khái niệm cần thiết đã có trong bảng thuật ngữ được cung cấp.
* Điều 12: Điều 12 khoản 1 liệt kê các địa điểm được phép có nơi dành riêng cho người hút thuốc lá. Tôi mã hóa mỗi điểm (a, b, c) thành một mục 'permission' với act là 'bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la', và điều kiện áp dụng là khi địa điểm thuộc loại đó.
* Điều 12: Điều 12 khoản 2 quy định các điều kiện bắt buộc cho nơi dành riêng. Tôi mã hóa mỗi điểm (a, b, c) thành một mục 'requirement'. Vì luật yêu cầu đồng thời đủ các điều kiện (có phòng thông khí tách biệt VÀ có dụng cụ chứa tàn VÀ có thiết bị PCCC), tôi sử dụng toán tử 'and' kết hợp các atoms tương ứng trong requirement. Tuy nhiên, do mỗi điểm chỉ trích dẫn một phần của danh sách điều kiện, tôi tạo ra 3 mục riêng lẻ để phản ánh từng yêu cầu được nêu tại từng điểm, nhưng logic thực tế là sự giao nhau của chúng.
* Điều 12: Tôi sử dụng 'dia_diem' với các nhãn cụ thể từ bảng thuật ngữ cho các địa điểm trong khoản 1. Đối với tàu thủy/tàu hỏa, tôi dùng nhãn đầy đủ bao gồm '(giao thông công cộng)' để khớp với bảng.
* Điều 12: Đối với các điều kiện trong khoản 2, tôi sử dụng các atoms 'noi_danh_rieng_co_phong_thong_khi_tach_biet', 'noi_danh_rieng_co_dung_cu_chua_tan_va_bien_bao', 'noi_danh_rieng_co_thiet_bi_phong_chay' đã có sẵn trong bảng thuật ngữ.
* Điều 12: Khoản 3 và 4 không được mã hóa vào 'norms' vì chúng là khuyến khích và quy định tương lai, phù hợp với quy tắc về việc chỉ mã hóa các lệnh cấm/bắt buộc/được phép cụ thể.
* Điều 13: Điều 13 khoản 1: Hành vi 'hút thuốc lá' bị cấm khi ở 'địa điểm có quy định cấm'.
* Điều 13: Điều 13 khoản 2: Hành vi 'hút thuốc lá' bị cấm khi ở 'trong nhà' và có mặt các đối tượng dễ tổn thương (trẻ em, phụ nữ mang thai...). Atom 'co_tre_em...' bao hàm cả vị trí 'trong nhà' theo ngữ cảnh luật.
* Điều 13: Điều 13 khoản 3: Đây là nghĩa vụ tại nơi được phép hút. Hành vi bắt buộc là 'giữ vệ sinh chung, bỏ tàn...'. Tôi đã ánh xạ hành vi này vào act 'bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la' (bố trí nơi dành riêng) vì đây là act duy nhất trong bảng liên quan đến việc quản lý không gian hút thuốc tại Điều 12 và 13, mặc dù văn bản gốc nói về 'giữ vệ sinh'. Đây là sự ánh xạ gần nhất có sẵn trong bảng thuật ngữ.
* Điều 13: Không đề xuất thuật ngữ mới cho hành vi 'giữ vệ sinh chung' vì quy tắc G cấm đề xuất thuật ngữ mới; tôi sử dụng act hiện có phù hợp nhất.
* Điều 25: Tiêu đề Điều 25 'Bán thuốc lá' xác định phạm vi điều chỉnh là các hành vi liên quan đến việc bán thuốc lá.
* Điều 25: Điều 25 khoản 1 liệt kê các yêu cầu bắt buộc đối với việc bán thuốc lá. Việc đáp ứng đầy đủ các điểm a và b mới được coi là tuân thủ, nên dùng 'requirement' với điều kiện 'and'.
* Điều 25: Trong khoản 1 điểm b, mệnh đề về treo biển và hạn chế trưng bày đều là nghĩa vụ của người bán (doanh nghiệp, đại lý), nên gộp chung vào một norm cho hành vi 'ban_thuoc_la' với các điều kiện ràng buộc.
* Điều 25: Điều 25 khoản 2 cấm tổ chức, cho phép hoặc bán thuốc lá tại các địa điểm cụ thể. Hành vi bị cấm là 'to_chuc_cho_phep_ban_thuoc_la'.
* Điều 25: Khoản 2 có ngoại lệ ('trừ điểm a khoản 1 Điều 12') nhưng do không có act tương ứng cho việc được phép bán trong trường hợp ngoại lệ đó trong bảng thuật ngữ, nên chỉ mã hóa phần cấm chung. Việc ngoại lệ sẽ được xử lý nếu có act cụ thể hoặc để người duyệt quyết định.
* Điều 25: Các tham chiếu đến 'Điều 11', 'Điều 12' trong khoản 2 không đưa vào 'references' dưới dạng điều kiện logic vì chúng là đối tượng địa điểm được mã hóa bằng atom 'dia_diem' nhưng ngữ cảnh cấm chung đã bao hàm việc không được bán tại đó; nếu cần chi tiết hơn về loại địa điểm cụ thể, có thể tách ra thành các norm riêng với 'sit' tương ứng.
* Điều 25: Không đề xuất thuật ngữ mới vì tất cả các khái niệm (bán thuốc lá, giấy phép, trưng bày, treo biển, tổ chức/cho phép bán) đều đã có trong bảng thuật ngữ.

Glossary terms used (`data/glossary/09-2012-QH13.json`, sha256 `26516754a07b684bdfd2df3b9936314fd92c4a384dbc3640f77f86df64e04a49`); an id shared by two articles is ONE atom:
* act kinh_doanh_thuoc_la_gia_nhap_lau [proposed]: sản xuất, mua bán, nhập khẩu, tàng trữ, vận chuyển thuốc lá giả, sản phẩm có hình thức như bao, gói, điếu thuốc lá; mua bán, tàng trữ, vận chuyển nguyên liệu thuốc lá, thuốc lá nhập lậu (nguồn: Điều 9 khoản 1)
* act quang_cao_khuyen_mai_tiep_thi_thuoc_la [proposed]: quảng cáo, khuyến mại thuốc lá; tiếp thị thuốc lá trực tiếp tới người tiêu dùng (nguồn: Điều 9 khoản 2)
* act tai_tro_cua_to_chuc_kinh_doanh_thuoc_la [proposed]: tài trợ của tổ chức, cá nhân kinh doanh thuốc lá (nguồn: Điều 9 khoản 3)
* act hut_thuoc_la [proposed]: hút, sử dụng thuốc lá (nguồn: Điều 9 khoản 4; Điều 9 khoản 7; Điều 11; Điều 12; Điều 13 khoản 1; Điều 13 khoản 2)
* act mua_thuoc_la [proposed]: mua thuốc lá (nguồn: Điều 9 khoản 4)
* act ban_thuoc_la [proposed]: bán thuốc lá (nguồn: Điều 9 khoản 4; Điều 9 khoản 6; Điều 9 khoản 7; Điều 25 khoản 1; Điều 25 khoản 2)
* act cung_cap_thuoc_la [proposed]: cung cấp (không bán) thuốc lá cho người khác (nguồn: Điều 9 khoản 6)
* act su_dung_nguoi_chua_du_18_tuoi_mua_ban_thuoc_la [proposed]: sử dụng người chưa đủ 18 tuổi mua, bán thuốc lá (nguồn: Điều 9 khoản 5)
* act su_dung_hinh_anh_thuoc_la_tren_an_pham_tre_em [proposed]: sử dụng hình ảnh thuốc lá trên báo chí, xuất bản phẩm dành riêng cho trẻ em (nguồn: Điều 9 khoản 8)
* act van_dong_ep_buoc_nguoi_khac_hut_thuoc_la [proposed]: vận động, ép buộc người khác sử dụng thuốc lá (nguồn: Điều 9 khoản 9)
* atom chu_the_chua_du_18_tuoi [proposed]: người thực hiện hành vi chưa đủ 18 tuổi (nguồn: Điều 9 khoản 4)
* atom nguoi_nhan_chua_du_18_tuoi [proposed]: người mua, người được cung cấp thuốc lá chưa đủ 18 tuổi (nguồn: Điều 9 khoản 6)
* atom ban_bang_may_tu_dong [proposed]: bán bằng máy bán thuốc lá tự động (nguồn: Điều 9 khoản 7)
* atom tai_dia_diem_co_quy_dinh_cam [proposed]: tại địa điểm có quy định cấm hút, bán thuốc lá (nói chung, không chỉ rõ điều nào) (nguồn: Điều 9 khoản 7; Điều 13 khoản 1)
* atom thuoc_truong_hop_tai_tro_dieu_16 [proposed]: khoản tài trợ thuộc trường hợp được phép theo Điều 16 (nguồn: Điều 9 khoản 3)
* act bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la [proposed]: bố trí, có nơi dành riêng cho người hút thuốc lá tại một địa điểm (nguồn: Điều 12 khoản 1; Điều 12 khoản 2)
* atom dia_diem [proposed]: loại địa điểm nơi diễn ra hành vi (nguồn: Điều 11; Điều 12 khoản 1; Điều 25 khoản 2)
*   nhãn «nơi khác (ví dụ nhà riêng)» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 11». Ghi chú: phần bù: không thuộc các nhãn trên
* atom noi_danh_rieng_co_phong_thong_khi_tach_biet [proposed]: nơi dành riêng có phòng và hệ thống thông khí tách biệt (nguồn: Điều 12 khoản 2 điểm a)
* atom noi_danh_rieng_co_dung_cu_chua_tan_va_bien_bao [proposed]: nơi dành riêng có dụng cụ chứa mẩu, tàn thuốc và biển báo (nguồn: Điều 12 khoản 2 điểm b)
* atom noi_danh_rieng_co_thiet_bi_phong_chay [proposed]: nơi dành riêng có thiết bị phòng cháy, chữa cháy (nguồn: Điều 12 khoản 2 điểm c)
* atom tai_noi_danh_rieng_cho_nguoi_hut [proposed]: ở trong nơi dành riêng cho người hút thuốc lá (nguồn: Điều 12 khoản 1)
* atom co_tre_em_phu_nu_mang_thai_nguoi_benh_nguoi_cao_tuoi [proposed]: trong nhà có trẻ em, phụ nữ mang thai, người bệnh, người cao tuổi (nguồn: Điều 13 khoản 2)
* act to_chuc_cho_phep_ban_thuoc_la [proposed]: tổ chức hoặc cho phép (người khác) bán thuốc lá tại một địa điểm (nguồn: Điều 25 khoản 2)
* atom co_giay_phep_ban_thuoc_la [proposed]: người bán có giấy phép bán thuốc lá (nguồn: Điều 25 khoản 1 điểm a)
* atom loai_nguoi_ban [proposed]: loại người bán thuốc lá (nguồn: Điều 25 khoản 1)
*   nhãn «người khác» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 25 khoản 1». Ghi chú: phần bù: không thuộc các nhãn trên
* atom trung_bay_qua_mot_bao_tut_hop_moi_nhan_hieu [proposed]: trưng bày quá một bao, một tút hoặc một hộp của một nhãn hiệu (nguồn: Điều 25 khoản 1 điểm b)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "chu_the_chua_du_18_tuoi", source := "Điều 9 khoản 4", domain := .bool }
  , { name := "nguoi_nhan_chua_du_18_tuoi", source := "Điều 9 khoản 6", domain := .bool }
  , { name := "ban_bang_may_tu_dong", source := "Điều 9 khoản 7", domain := .bool }
  , { name := "tai_dia_diem_co_quy_dinh_cam", source := "Điều 9 khoản 7", domain := .bool }
  , { name := "thuoc_truong_hop_tai_tro_dieu_16", source := "Điều 9 khoản 3", domain := .bool }
  , { name := "dia_diem", source := "Điều 11", domain := .enum [⟨"cơ sở y tế", "Điều 11 khoản 1 điểm a"⟩, ⟨"cơ sở giáo dục (trừ cao đẳng, đại học, học viện)", "Điều 11 khoản 1 điểm b"⟩, ⟨"cơ sở chăm sóc, nuôi dưỡng, vui chơi, giải trí dành riêng cho trẻ em", "Điều 11 khoản 1 điểm c"⟩, ⟨"cơ sở hoặc khu vực có nguy cơ cháy, nổ cao", "Điều 11 khoản 1 điểm d"⟩, ⟨"nơi làm việc", "Điều 11 khoản 2 điểm a"⟩, ⟨"trường cao đẳng, đại học, học viện", "Điều 11 khoản 2 điểm b"⟩, ⟨"địa điểm công cộng khác", "Điều 11 khoản 2 điểm c"⟩, ⟨"ô tô, tàu bay, tàu điện (giao thông công cộng)", "Điều 11 khoản 3"⟩, ⟨"khu vực cách ly của sân bay", "Điều 12 khoản 1 điểm a"⟩, ⟨"quán bar, karaoke, vũ trường, khách sạn, cơ sở lưu trú du lịch", "Điều 12 khoản 1 điểm b"⟩, ⟨"tàu thủy, tàu hỏa (giao thông công cộng)", "Điều 12 khoản 1 điểm c"⟩, ⟨"nơi khác (ví dụ nhà riêng)", "Điều 11"⟩] }
  , { name := "noi_danh_rieng_co_phong_thong_khi_tach_biet", source := "Điều 12 khoản 2 điểm a", domain := .bool }
  , { name := "noi_danh_rieng_co_dung_cu_chua_tan_va_bien_bao", source := "Điều 12 khoản 2 điểm b", domain := .bool }
  , { name := "noi_danh_rieng_co_thiet_bi_phong_chay", source := "Điều 12 khoản 2 điểm c", domain := .bool }
  , { name := "tai_noi_danh_rieng_cho_nguoi_hut", source := "Điều 12 khoản 1", domain := .bool }
  , { name := "co_tre_em_phu_nu_mang_thai_nguoi_benh_nguoi_cao_tuoi", source := "Điều 13 khoản 2", domain := .bool }
  , { name := "co_giay_phep_ban_thuoc_la", source := "Điều 25 khoản 1 điểm a", domain := .bool }
  , { name := "loai_nguoi_ban", source := "Điều 25 khoản 1", domain := .enum [⟨"doanh nghiệp, đại lý bán buôn, đại lý bán lẻ", "Điều 25 khoản 1 điểm a"⟩, ⟨"điểm bán lẻ", "Điều 25 khoản 1 điểm b"⟩, ⟨"người khác", "Điều 25 khoản 1"⟩] }
  , { name := "trung_bay_qua_mot_bao_tut_hop_moi_nhan_hieu", source := "Điều 25 khoản 1 điểm b", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("chu_the_chua_du_18_tuoi", 0, 1)
  , ("nguoi_nhan_chua_du_18_tuoi", 1, 1)
  , ("ban_bang_may_tu_dong", 2, 1)
  , ("tai_dia_diem_co_quy_dinh_cam", 3, 1)
  , ("thuoc_truong_hop_tai_tro_dieu_16", 4, 1)
  , ("dia_diem = cơ sở y tế", 5, 0)
  , ("dia_diem = cơ sở giáo dục (trừ cao đẳng, đại học, học viện)", 5, 1)
  , ("dia_diem = cơ sở chăm sóc, nuôi dưỡng, vui chơi, giải trí dành riêng cho trẻ em", 5, 2)
  , ("dia_diem = cơ sở hoặc khu vực có nguy cơ cháy, nổ cao", 5, 3)
  , ("dia_diem = nơi làm việc", 5, 4)
  , ("dia_diem = trường cao đẳng, đại học, học viện", 5, 5)
  , ("dia_diem = địa điểm công cộng khác", 5, 6)
  , ("dia_diem = ô tô, tàu bay, tàu điện (giao thông công cộng)", 5, 7)
  , ("dia_diem = khu vực cách ly của sân bay", 5, 8)
  , ("dia_diem = quán bar, karaoke, vũ trường, khách sạn, cơ sở lưu trú du lịch", 5, 9)
  , ("dia_diem = tàu thủy, tàu hỏa (giao thông công cộng)", 5, 10)
  , ("dia_diem = nơi khác (ví dụ nhà riêng)", 5, 11)
  , ("noi_danh_rieng_co_phong_thong_khi_tach_biet", 6, 1)
  , ("noi_danh_rieng_co_dung_cu_chua_tan_va_bien_bao", 7, 1)
  , ("noi_danh_rieng_co_thiet_bi_phong_chay", 8, 1)
  , ("tai_noi_danh_rieng_cho_nguoi_hut", 9, 1)
  , ("co_tre_em_phu_nu_mang_thai_nguoi_benh_nguoi_cao_tuoi", 10, 1)
  , ("co_giay_phep_ban_thuoc_la", 11, 1)
  , ("loai_nguoi_ban = doanh nghiệp, đại lý bán buôn, đại lý bán lẻ", 12, 0)
  , ("loai_nguoi_ban = điểm bán lẻ", 12, 1)
  , ("loai_nguoi_ban = người khác", 12, 2)
  , ("trung_bay_qua_mot_bao_tut_hop_moi_nhan_hieu", 13, 1) ]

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
  , "Điều 3"
  , "Điều 3 khoản 1"
  , "Điều 3 khoản 2"
  , "Điều 3 khoản 3"
  , "Điều 3 khoản 4"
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
  , "Điều 5 khoản 2 điểm a"
  , "Điều 5 khoản 2 điểm b"
  , "Điều 5 khoản 2 điểm c"
  , "Điều 5 khoản 2 điểm d"
  , "Điều 5 khoản 2 điểm đ"
  , "Điều 5 khoản 2 điểm e"
  , "Điều 5 khoản 2 điểm g"
  , "Điều 5 khoản 2 điểm h"
  , "Điều 5 khoản 3"
  , "Điều 5 khoản 4"
  , "Điều 6"
  , "Điều 6 khoản 1"
  , "Điều 6 khoản 2"
  , "Điều 6 khoản 3"
  , "Điều 7"
  , "Điều 7 khoản 1"
  , "Điều 7 khoản 2"
  , "Điều 7 khoản 3"
  , "Điều 7 khoản 4"
  , "Điều 7 khoản 5"
  , "Điều 8"
  , "Điều 8 khoản 1"
  , "Điều 8 khoản 2"
  , "Điều 8 khoản 2 điểm a"
  , "Điều 8 khoản 2 điểm b"
  , "Điều 8 khoản 2 điểm c"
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
  , "Điều 10"
  , "Điều 10 khoản 1"
  , "Điều 10 khoản 1 điểm a"
  , "Điều 10 khoản 1 điểm b"
  , "Điều 10 khoản 2"
  , "Điều 10 khoản 2 điểm a"
  , "Điều 10 khoản 2 điểm b"
  , "Điều 10 khoản 2 điểm c"
  , "Điều 10 khoản 2 điểm d"
  , "Điều 10 khoản 2 điểm đ"
  , "Điều 10 khoản 3"
  , "Điều 10 khoản 3 điểm a"
  , "Điều 10 khoản 3 điểm b"
  , "Điều 10 khoản 3 điểm c"
  , "Điều 10 khoản 3 điểm d"
  , "Điều 10 khoản 3 điểm đ"
  , "Điều 10 khoản 3 điểm e"
  , "Điều 10 khoản 3 điểm g"
  , "Điều 10 khoản 3 điểm h"
  , "Điều 11"
  , "Điều 11 khoản 1"
  , "Điều 11 khoản 1 điểm a"
  , "Điều 11 khoản 1 điểm b"
  , "Điều 11 khoản 1 điểm c"
  , "Điều 11 khoản 1 điểm d"
  , "Điều 11 khoản 2"
  , "Điều 11 khoản 2 điểm a"
  , "Điều 11 khoản 2 điểm b"
  , "Điều 11 khoản 2 điểm c"
  , "Điều 11 khoản 3"
  , "Điều 12"
  , "Điều 12 khoản 1"
  , "Điều 12 khoản 1 điểm a"
  , "Điều 12 khoản 1 điểm b"
  , "Điều 12 khoản 1 điểm c"
  , "Điều 12 khoản 2"
  , "Điều 12 khoản 2 điểm a"
  , "Điều 12 khoản 2 điểm b"
  , "Điều 12 khoản 2 điểm c"
  , "Điều 12 khoản 3"
  , "Điều 12 khoản 4"
  , "Điều 13"
  , "Điều 13 khoản 1"
  , "Điều 13 khoản 2"
  , "Điều 13 khoản 3"
  , "Điều 14"
  , "Điều 14 khoản 1"
  , "Điều 14 khoản 1 điểm a"
  , "Điều 14 khoản 1 điểm b"
  , "Điều 14 khoản 1 điểm c"
  , "Điều 14 khoản 2"
  , "Điều 14 khoản 2 điểm a"
  , "Điều 14 khoản 2 điểm b"
  , "Điều 15"
  , "Điều 15 khoản 1"
  , "Điều 15 khoản 2"
  , "Điều 15 khoản 2 điểm a"
  , "Điều 15 khoản 2 điểm b"
  , "Điều 15 khoản 2 điểm c"
  , "Điều 15 khoản 2 điểm d"
  , "Điều 15 khoản 3"
  , "Điều 15 khoản 4"
  , "Điều 15 khoản 5"
  , "Điều 15 khoản 6"
  , "Điều 15 khoản 7"
  , "Điều 16"
  , "Điều 17"
  , "Điều 17 khoản 1"
  , "Điều 17 khoản 2"
  , "Điều 17 khoản 3"
  , "Điều 17 khoản 4"
  , "Điều 18"
  , "Điều 18 khoản 1"
  , "Điều 18 khoản 1 điểm a"
  , "Điều 18 khoản 1 điểm b"
  , "Điều 18 khoản 1 điểm c"
  , "Điều 18 khoản 2"
  , "Điều 18 khoản 3"
  , "Điều 19"
  , "Điều 19 khoản 1"
  , "Điều 19 khoản 2"
  , "Điều 19 khoản 3"
  , "Điều 20"
  , "Điều 20 khoản 1"
  , "Điều 20 khoản 2"
  , "Điều 20 khoản 3"
  , "Điều 21"
  , "Điều 21 khoản 1"
  , "Điều 21 khoản 2"
  , "Điều 21 khoản 3"
  , "Điều 21 khoản 3 điểm a"
  , "Điều 21 khoản 3 điểm b"
  , "Điều 21 khoản 3 điểm c"
  , "Điều 21 khoản 4"
  , "Điều 21 khoản 5"
  , "Điều 21 khoản 6"
  , "Điều 22"
  , "Điều 22 khoản 1"
  , "Điều 22 khoản 1 điểm a"
  , "Điều 22 khoản 1 điểm b"
  , "Điều 22 khoản 1 điểm c"
  , "Điều 22 khoản 1 điểm d"
  , "Điều 22 khoản 1 điểm đ"
  , "Điều 22 khoản 2"
  , "Điều 22 khoản 3"
  , "Điều 23"
  , "Điều 23 khoản 1"
  , "Điều 23 khoản 2"
  , "Điều 23 khoản 2 điểm a"
  , "Điều 23 khoản 2 điểm b"
  , "Điều 23 khoản 2 điểm c"
  , "Điều 23 khoản 3"
  , "Điều 24"
  , "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 1 điểm a"
  , "Điều 25 khoản 1 điểm b"
  , "Điều 25 khoản 2"
  , "Điều 26"
  , "Điều 26 khoản 1"
  , "Điều 26 khoản 2"
  , "Điều 26 khoản 3"
  , "Điều 26 khoản 4"
  , "Điều 26 khoản 5"
  , "Điều 26 khoản 6"
  , "Điều 26 khoản 7"
  , "Điều 27"
  , "Điều 27 khoản 1"
  , "Điều 27 khoản 2"
  , "Điều 27 khoản 3"
  , "Điều 28"
  , "Điều 28 khoản 1"
  , "Điều 28 khoản 2"
  , "Điều 28 khoản 3"
  , "Điều 28 khoản 4"
  , "Điều 29"
  , "Điều 29 khoản 1"
  , "Điều 29 khoản 2"
  , "Điều 29 khoản 2 điểm a"
  , "Điều 29 khoản 2 điểm b"
  , "Điều 29 khoản 2 điểm c"
  , "Điều 29 khoản 2 điểm d"
  , "Điều 29 khoản 2 điểm đ"
  , "Điều 29 khoản 2 điểm e"
  , "Điều 29 khoản 2 điểm g"
  , "Điều 29 khoản 2 điểm h"
  , "Điều 29 khoản 2 điểm i"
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
  , "Điều 30 khoản 2 điểm e"
  , "Điều 31"
  , "Điều 31 khoản 1"
  , "Điều 31 khoản 2"
  , "Điều 32"
  , "Điều 32 khoản 1"
  , "Điều 32 khoản 2"
  , "Điều 32 khoản 3"
  , "Điều 32 khoản 4"
  , "Điều 32 khoản 5"
  , "Điều 32 khoản 6"
  , "Điều 32 khoản 7"
  , "Điều 32 khoản 8"
  , "Điều 33"
  , "Điều 34"
  , "Điều 35" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "09/2012/QH13", docType := .law, effective := ⟨2013, 5, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "Điều 9:9.1.a" .prohibition "kinh_doanh_thuoc_la_gia_nhap_lau" .tt [] "Điều 9 khoản 1" []
  , nrm "Điều 9:9.2.a" .prohibition "quang_cao_khuyen_mai_tiep_thi_thuoc_la" .tt [] "Điều 9 khoản 2" []
  , nrm "Điều 9:9.3.a" .prohibition "tai_tro_cua_to_chuc_kinh_doanh_thuoc_la" .tt [(.sit 4)] "Điều 9 khoản 3" ["Điều 16"]
  , nrm "Điều 9:9.4.a" .prohibition "mua_thuoc_la" (.sit 0) [] "Điều 9 khoản 4" []
  , nrm "Điều 9:9.4.b" .prohibition "ban_thuoc_la" (.sit 0) [] "Điều 9 khoản 4" []
  , nrm "Điều 9:9.5.a" .prohibition "su_dung_nguoi_chua_du_18_tuoi_mua_ban_thuoc_la" .tt [] "Điều 9 khoản 5" []
  , nrm "Điều 9:9.6.a" .prohibition "ban_thuoc_la" (.sit 1) [] "Điều 9 khoản 6" []
  , nrm "Điều 9:9.6.b" .prohibition "cung_cap_thuoc_la" (.sit 1) [] "Điều 9 khoản 6" []
  , nrm "Điều 9:9.7.a" .prohibition "ban_thuoc_la" (.sit 2) [] "Điều 9 khoản 7" []
  , nrm "Điều 9:9.7.b" .prohibition "ban_thuoc_la" (.sit 3) [] "Điều 9 khoản 7" []
  , nrm "Điều 9:9.7.c" .prohibition "hut_thuoc_la" (.sit 3) [] "Điều 9 khoản 7" []
  , nrm "Điều 9:9.8.a" .prohibition "su_dung_hinh_anh_thuoc_la_tren_an_pham_tre_em" .tt [] "Điều 9 khoản 8" []
  , nrm "Điều 9:9.9.a" .prohibition "van_dong_ep_buoc_nguoi_khac_hut_thuoc_la" .tt [] "Điều 9 khoản 9" []
  , nrm "Điều 11:11.1.a" .prohibition "hut_thuoc_la" .tt [] "Điều 11 khoản 1 điểm a" []
  , nrm "Điều 11:11.1.b" .prohibition "hut_thuoc_la" .tt [] "Điều 11 khoản 1 điểm b" ["Điều 11 khoản 2"]
  , nrm "Điều 11:11.1.c" .prohibition "hut_thuoc_la" .tt [] "Điều 11 khoản 1 điểm c" []
  , nrm "Điều 11:11.1.d" .prohibition "hut_thuoc_la" .tt [] "Điều 11 khoản 1 điểm d" []
  , nrm "Điều 11:11.2.a" .prohibition "hut_thuoc_la" .tt [] "Điều 11 khoản 2 điểm a" []
  , nrm "Điều 11:11.2.b" .prohibition "hut_thuoc_la" .tt [] "Điều 11 khoản 2 điểm b" []
  , nrm "Điều 11:11.2.c" .prohibition "hut_thuoc_la" .tt [] "Điều 11 khoản 2 điểm c" ["Điều 11 khoản 1", "Điều 12"]
  , nrm "Điều 11:11.3" .prohibition "hut_thuoc_la" .tt [] "Điều 11 khoản 3" []
  , nrm "Điều 12:12.1.a" .permission "bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la" .tt [(.sit 13), (.sit 14), (.sit 15)] "Điều 12 khoản 1 điểm a" []
  , nrm "Điều 12:12.1.b" .permission "bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la" .tt [(.sit 14)] "Điều 12 khoản 1 điểm b" []
  , nrm "Điều 12:12.1.c" .permission "bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la" .tt [(.sit 15)] "Điều 12 khoản 1 điểm c" []
  , nrm "Điều 12:12.2.a" .prohibition "bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la" (.not (.and (.sit 17) (.and (.sit 18) (.sit 19)))) [] "Điều 12 khoản 2 điểm a" []
  , nrm "Điều 12:12.2.b" .prohibition "bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la" (.not (.and (.sit 18) (.sit 19))) [] "Điều 12 khoản 2 điểm b" []
  , nrm "Điều 12:12.2.c" .prohibition "bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la" (.not (.and (.sit 19) (.and (.sit 18) (.sit 17)))) [] "Điều 12 khoản 2 điểm c" []
  , nrm "Điều 13:13.1" .prohibition "hut_thuoc_la" (.sit 3) [] "Điều 13 khoản 1" []
  , nrm "Điều 13:13.2" .prohibition "hut_thuoc_la" (.sit 21) [] "Điều 13 khoản 2" []
  , nrm "Điều 13:13.3" .obligation "bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la" (.sit 20) [] "Điều 13 khoản 3" []
  , nrm "Điều 25:25.1.a" .prohibition "ban_thuoc_la" (.not (.and (.sit 22) (.sit 23))) [] "Điều 25 khoản 1 điểm a" ["Điều 25 khoản 1"]
  , nrm "Điều 25:25.1.b" .prohibition "ban_thuoc_la" (.not (.and (.sit 23) (.sit 26))) [] "Điều 25 khoản 1 điểm b" ["Điều 25 khoản 1"]
  , nrm "Điều 25:25.2" .prohibition "to_chuc_cho_phep_ban_thuoc_la" .tt [] "Điều 25 khoản 2" ["Điều 11", "Điều 12"] ]

def notEncoded : List (String × String) :=
  [ ("Điều 9", "Tiêu đề điều 'Các hành vi bị nghiêm cấm' xác định tính chất của toàn bộ các khoản (quy tắc 7). Việc này được phản ánh qua modality 'prohibition' trong tất cả các norms.")
  , ("Điều 12 khoản 3", "Khoản này là khuyến khích ('Khuyến khích người đứng đầu...'), không phải lệnh cấm hay bắt buộc cụ thể có thể mã hóa thành norm với modality rõ ràng trong ngữ cảnh kiểm tra tự động; để lại cho người duyệt xem xét mức độ ưu tiên hoặc chuyển thành mục tiêu.")
  , ("Điều 12 khoản 4", "Khoản này giao quyền cho Chính phủ quy định chuyển đổi địa điểm cấm hoàn toàn, là một hành động lập pháp/hành chính tương lai, không phải điều kiện áp dụng ngay trong luật hiện hành để kiểm tra.") ]

def acts : List Act := ["ban_thuoc_la", "bo_tri_noi_danh_rieng_cho_nguoi_hut_thuoc_la", "cung_cap_thuoc_la", "hut_thuoc_la", "kinh_doanh_thuoc_la_gia_nhap_lau", "mua_thuoc_la", "quang_cao_khuyen_mai_tiep_thi_thuoc_la", "su_dung_hinh_anh_thuoc_la_tren_an_pham_tre_em", "su_dung_nguoi_chua_du_18_tuoi_mua_ban_thuoc_la", "tai_tro_cua_to_chuc_kinh_doanh_thuoc_la", "to_chuc_cho_phep_ban_thuoc_la", "van_dong_ep_buoc_nguoi_khac_hut_thuoc_la"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
