import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 5, 12, 22, 24 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 5: Tiêu đề Điều 5 «Các hành vi bị nghiêm cấm» xác định tính chất của toàn bộ điều là lệnh cấm (prohibition).
* Điều 5: Điều 5 khoản 4 và khoản 5 sử dụng cụm từ «trái quy định của pháp luật». Theo quy tắc, điều kiện cho các hành vi này được biểu diễn bằng atom «trai_quy_dinh_phap_luat».
* Điều 5: Điều 5 khoản 6 cấm sản xuất, tàng trữ... phương tiện, dụng cụ dùng vào việc sản xuất hoặc sử dụng trái phép chất ma túy. Act được chọn là «kinh_doanh_dung_cu_san_xuat_su_dung_ma_tuy» để bao phủ các hành vi kinh doanh/dụng cụ này.
* Điều 5: Điều 5 khoản 7 cấm chống lại hoặc cản trở nhiều hoạt động (xét nghiệm, quản lý...). Act được chọn là «can_tro_xet_nghiem_quan_ly_cai_nghien» để bao phủ tổng thể các hành vi bị cấm trong khoản này.
* Điều 5: Điều 5 khoản 12 không được mã hóa thành norm cụ thể vì nó chỉ dẫn chiếu đến các quy định khác, phù hợp với nguyên tắc không đoán nội dung.
* Điều 12: Tiêu đề Điều 12 «Các hoạt động hợp pháp...» xác định tính chất cho phép (permission) của các khoản dưới nó.
* Điều 12: Điều kiện «duoc_co_quan_co_tham_quyen_cho_phep» là bắt buộc để được thực hiện bất kỳ hoạt động nào trong Điều 12 khoản 1.
* Điều 12: Các hành vi cụ thể (nghiên cứu, vận chuyển...) được mã hóa chung dưới act «hoat_dong_voi_chat_ma_tuy_tien_chat» theo bảng thuật ngữ.
* Điều 12: Khoản 2 quy định về việc kiểm soát chặt chẽ các hoạt động đã được phép; được biểu diễn là yêu cầu (requirement) phải tuân thủ quy định pháp luật, không phải là lệnh cấm trực tiếp nhưng hàm ý cấm nếu vi phạm.
* Điều 12: Không có khái niệm mở nào trong văn bản này cần tạo atom «parameter».
* Điều 22: Tiêu đề «Xét nghiệm chất ma túy trong cơ thể» cho biết tính chất bắt buộc (quy tắc 7).
* Điều 22: Điều kiện áp dụng xét nghiệm được biểu diễn bằng atom «tinh_trang_nguoi_duoc_xet_nghiem» với các nhãn tương ứng từng điểm của khoản 1.
* Điều 22: Khoản 2 quy định nghĩa vụ tiến hành xét nghiệm và gửi kết quả; do có điều kiện phụ «trừ trường hợp người đó đang cai nghiện ma túy bắt buộc», toàn bộ đoạn được đưa vào một norm duy nhất để giữ nguyên văn bản gốc, không tách nhỏ thành các điều kiện logic phức tạp trong JSON.
* Điều 22: Khoản 3 quy định nghĩa vụ bảo đảm kinh phí; dẫn chiếu đến khoản 1.
* Điều 22: Không có khái niệm mở nào cần mã hóa thành tham số (parameter) trong đoạn văn này.
* Điều 24: Tiêu đề Điều 24 «Trách nhiệm của người sử dụng trái phép chất ma túy» xác định chủ thể là người sử dụng trái phép (la_nguoi_su_dung_trai_phep_chat_ma_tuy) và tính chất là nghĩa vụ.
* Điều 24: Khoản 1 yêu cầu cung cấp thông tin cho công an; hành vi này đã có trong bảng thuật ngữ với id «cung_cap_thong_tin_su_dung_ma_tuy_cho_cong_an_xa».
* Điều 24: Khoản 2 yêu cầu chấp hành quản lý của UBND cấp xã; hành vi này đã có trong bảng thuật ngữ với id «chap_hanh_quan_ly_cua_ubnd_xa».
* Điều 24: Không có các khoản nào khác trong Điều 24 được cung cấp trong văn bản gốc, nên không mã hóa thêm.

Glossary terms used (`data/glossary/73-2021-QH14.json`, sha256 `645ae288fb70b6ca132459631ce478510fa44fe8e962e68cb55071cd473d61c2`); an id shared by two articles is ONE atom:
* act trong_cay_co_chat_ma_tuy [proposed]: trồng cây có chứa chất ma túy (nguồn: Điều 5 khoản 1)
* act huong_dan_trong_cay_co_chat_ma_tuy [proposed]: hướng dẫn trồng cây có chứa chất ma túy (nguồn: Điều 5 khoản 1)
* act hoat_dong_voi_chat_ma_tuy_tien_chat [proposed]: nghiên cứu, giám định, kiểm nghiệm, sản xuất, tàng trữ, vận chuyển, bảo quản, mua bán, phân phối, xử lý, trao đổi, xuất nhập khẩu, quá cảnh chất ma túy, tiền chất, thuốc gây nghiện, thuốc hướng thần và các chất kể ở Điều 5 khoản 2 (nguồn: Điều 5 khoản 2; Điều 12 khoản 1 điểm a; Điều 12 khoản 1 điểm b; Điều 12 khoản 1 điểm c)
* act chiem_doat_chat_ma_tuy_tien_chat [proposed]: chiếm đoạt chất ma túy, tiền chất, thuốc gây nghiện, thuốc hướng thần … (nguồn: Điều 5 khoản 3)
* act quan_ly_cap_phat_chat_ma_tuy_tien_chat [proposed]: giao nhận, quản lý, kiểm soát, lưu giữ, cấp phát, bảo quản chất ma túy, tiền chất (nguồn: Điều 5 khoản 4)
* act cho_phep_nguoi_khac_su_dung_thuoc_gay_nghien [proposed]: cho phép người sử dụng chất ma túy, thuốc gây nghiện, thuốc hướng thần (nguồn: Điều 5 khoản 4)
* act su_dung_chat_ma_tuy [proposed]: sử dụng chất ma túy (nguồn: Điều 5 khoản 5; Điều 12 khoản 1 điểm b)
* act to_chuc_su_dung_chat_ma_tuy [proposed]: tổ chức sử dụng chất ma túy (nguồn: Điều 5 khoản 5)
* act cuong_buc_loi_keo_nguoi_khac_su_dung_ma_tuy [proposed]: cưỡng bức, lôi kéo người khác sử dụng chất ma túy (nguồn: Điều 5 khoản 5)
* act chua_chap_ho_tro_su_dung_ma_tuy [proposed]: chứa chấp, hỗ trợ việc sử dụng chất ma túy (nguồn: Điều 5 khoản 5)
* act kinh_doanh_dung_cu_san_xuat_su_dung_ma_tuy [proposed]: sản xuất, tàng trữ, vận chuyển, mua bán phương tiện, dụng cụ dùng vào việc sản xuất hoặc sử dụng trái phép chất ma túy (nguồn: Điều 5 khoản 6)
* act can_tro_xet_nghiem_quan_ly_cai_nghien [proposed]: chống lại hoặc cản trở xét nghiệm chất ma túy, xác định tình trạng nghiện, quản lý người sử dụng, cai nghiện, quản lý sau cai nghiện (nguồn: Điều 5 khoản 7)
* act tra_thu_can_tro_nguoi_phong_chong_ma_tuy [proposed]: trả thù hoặc cản trở người thực thi nhiệm vụ, người tham gia phòng, chống ma túy (nguồn: Điều 5 khoản 8)
* act loi_dung_chuc_vu_vi_pham_phap_luat_ma_tuy [proposed]: lợi dụng chức vụ, quyền hạn, nghề nghiệp để vi phạm pháp luật về phòng, chống ma túy (nguồn: Điều 5 khoản 9)
* act huong_dan_quang_cao_tiep_thi_ma_tuy [proposed]: hướng dẫn sản xuất, hướng dẫn sử dụng trái phép chất ma túy; quảng cáo, tiếp thị chất ma túy (nguồn: Điều 5 khoản 10)
* act ky_thi_nguoi_su_dung_cai_nghien_ma_tuy [proposed]: kỳ thị người sử dụng trái phép chất ma túy, người cai nghiện, người sau cai nghiện (nguồn: Điều 5 khoản 11)
* atom trai_quy_dinh_phap_luat [proposed]: làm trái quy định của pháp luật (nguồn: Điều 5 khoản 4)
* atom duoc_co_quan_co_tham_quyen_cho_phep [proposed]: hoạt động được cơ quan quản lý nhà nước có thẩm quyền cho phép (ngược lại là «trái phép») (nguồn: Điều 12 khoản 1; Điều 5 khoản 2; Điều 5 khoản 5)
* act xet_nghiem_chat_ma_tuy_trong_co_the [proposed]: xét nghiệm chất ma túy trong cơ thể một người (tự tiến hành hoặc đề nghị người có chuyên môn) (nguồn: Điều 22 khoản 1; Điều 22 khoản 2)
* act bao_dam_kinh_phi_xet_nghiem [proposed]: bảo đảm kinh phí xét nghiệm chất ma túy trong cơ thể (nguồn: Điều 22 khoản 3)
* atom tinh_trang_nguoi_duoc_xet_nghiem [proposed]: người có thể bị xét nghiệm thuộc trường hợp nào (nguồn: Điều 22 khoản 1)
*   nhãn «không thuộc trường hợp nào» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 22 khoản 1». Ghi chú: phần bù: không thuộc các nhãn trên
* act cung_cap_thong_tin_su_dung_ma_tuy_cho_cong_an_xa [proposed]: cung cấp đầy đủ, chính xác thông tin về hành vi sử dụng trái phép chất ma túy của mình cho công an cấp xã nơi cư trú (nguồn: Điều 24 khoản 1)
* act chap_hanh_quan_ly_cua_ubnd_xa [proposed]: chấp hành việc quản lý của UBND cấp xã (nguồn: Điều 24 khoản 2)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "trai_quy_dinh_phap_luat", source := "Điều 5 khoản 4", domain := .bool }
  , { name := "duoc_co_quan_co_tham_quyen_cho_phep", source := "Điều 12 khoản 1", domain := .bool }
  , { name := "tinh_trang_nguoi_duoc_xet_nghiem", source := "Điều 22 khoản 1", domain := .enum [⟨"bị phát hiện sử dụng trái phép chất ma túy", "Điều 22 khoản 1 điểm a"⟩, ⟨"có căn cứ cho rằng có hành vi sử dụng trái phép chất ma túy", "Điều 22 khoản 1 điểm b"⟩, ⟨"người sử dụng trái phép đang trong thời hạn quản lý", "Điều 22 khoản 1 điểm c"⟩, ⟨"đang bị áp dụng biện pháp giáo dục tại xã, đang cai nghiện, điều trị thay thế hoặc quản lý sau cai nghiện", "Điều 22 khoản 1 điểm d"⟩, ⟨"không thuộc trường hợp nào", "Điều 22 khoản 1"⟩] } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("trai_quy_dinh_phap_luat", 0, 1)
  , ("duoc_co_quan_co_tham_quyen_cho_phep", 1, 1)
  , ("tinh_trang_nguoi_duoc_xet_nghiem = bị phát hiện sử dụng trái phép chất ma túy", 2, 0)
  , ("tinh_trang_nguoi_duoc_xet_nghiem = có căn cứ cho rằng có hành vi sử dụng trái phép chất ma túy", 2, 1)
  , ("tinh_trang_nguoi_duoc_xet_nghiem = người sử dụng trái phép đang trong thời hạn quản lý", 2, 2)
  , ("tinh_trang_nguoi_duoc_xet_nghiem = đang bị áp dụng biện pháp giáo dục tại xã, đang cai nghiện, điều trị thay thế hoặc quản lý sau cai nghiện", 2, 3)
  , ("tinh_trang_nguoi_duoc_xet_nghiem = không thuộc trường hợp nào", 2, 4) ]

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
  , "Điều 3 khoản 8"
  , "Điều 3 khoản 9"
  , "Điều 3 khoản 10"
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
  , "Điều 6"
  , "Điều 6 khoản 1"
  , "Điều 6 khoản 2"
  , "Điều 6 khoản 3"
  , "Điều 6 khoản 4"
  , "Điều 7"
  , "Điều 7 khoản 1"
  , "Điều 7 khoản 2"
  , "Điều 8"
  , "Điều 8 khoản 1"
  , "Điều 8 khoản 2"
  , "Điều 8 khoản 3"
  , "Điều 9"
  , "Điều 10"
  , "Điều 10 khoản 1"
  , "Điều 10 khoản 2"
  , "Điều 10 khoản 3"
  , "Điều 11"
  , "Điều 11 khoản 1"
  , "Điều 11 khoản 1 điểm a"
  , "Điều 11 khoản 1 điểm b"
  , "Điều 11 khoản 2"
  , "Điều 11 khoản 3"
  , "Điều 11 khoản 4"
  , "Điều 11 khoản 5"
  , "Điều 12"
  , "Điều 12 khoản 1"
  , "Điều 12 khoản 1 điểm a"
  , "Điều 12 khoản 1 điểm b"
  , "Điều 12 khoản 1 điểm c"
  , "Điều 12 khoản 2"
  , "Điều 13"
  , "Điều 13 khoản 1"
  , "Điều 13 khoản 2"
  , "Điều 14"
  , "Điều 14 khoản 1"
  , "Điều 14 khoản 2"
  , "Điều 15"
  , "Điều 16"
  , "Điều 17"
  , "Điều 17 khoản 1"
  , "Điều 17 khoản 1 điểm a"
  , "Điều 17 khoản 1 điểm b"
  , "Điều 17 khoản 2"
  , "Điều 17 khoản 3"
  , "Điều 18"
  , "Điều 19"
  , "Điều 20"
  , "Điều 20 khoản 1"
  , "Điều 20 khoản 2"
  , "Điều 21"
  , "Điều 22"
  , "Điều 22 khoản 1"
  , "Điều 22 khoản 1 điểm a"
  , "Điều 22 khoản 1 điểm b"
  , "Điều 22 khoản 1 điểm c"
  , "Điều 22 khoản 1 điểm d"
  , "Điều 22 khoản 2"
  , "Điều 22 khoản 3"
  , "Điều 23"
  , "Điều 23 khoản 1"
  , "Điều 23 khoản 2"
  , "Điều 23 khoản 3"
  , "Điều 23 khoản 3 điểm a"
  , "Điều 23 khoản 3 điểm b"
  , "Điều 23 khoản 3 điểm c"
  , "Điều 23 khoản 4"
  , "Điều 23 khoản 5"
  , "Điều 23 khoản 5 điểm a"
  , "Điều 23 khoản 5 điểm b"
  , "Điều 23 khoản 5 điểm c"
  , "Điều 23 khoản 5 điểm d"
  , "Điều 23 khoản 5 điểm đ"
  , "Điều 23 khoản 6"
  , "Điều 24"
  , "Điều 24 khoản 1"
  , "Điều 24 khoản 2"
  , "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 1 điểm a"
  , "Điều 25 khoản 1 điểm b"
  , "Điều 25 khoản 1 điểm c"
  , "Điều 25 khoản 1 điểm d"
  , "Điều 25 khoản 2"
  , "Điều 25 khoản 2 điểm a"
  , "Điều 25 khoản 2 điểm b"
  , "Điều 26"
  , "Điều 26 khoản 1"
  , "Điều 26 khoản 2"
  , "Điều 26 khoản 3"
  , "Điều 26 khoản 3 điểm a"
  , "Điều 26 khoản 3 điểm b"
  , "Điều 26 khoản 3 điểm c"
  , "Điều 27"
  , "Điều 27 khoản 1"
  , "Điều 27 khoản 1 điểm a"
  , "Điều 27 khoản 1 điểm b"
  , "Điều 27 khoản 1 điểm c"
  , "Điều 27 khoản 1 điểm d"
  , "Điều 27 khoản 1 điểm đ"
  , "Điều 27 khoản 2"
  , "Điều 27 khoản 3"
  , "Điều 27 khoản 4"
  , "Điều 27 khoản 5"
  , "Điều 27 khoản 5 điểm a"
  , "Điều 27 khoản 5 điểm b"
  , "Điều 27 khoản 5 điểm c"
  , "Điều 27 khoản 6"
  , "Điều 27 khoản 7"
  , "Điều 27 khoản 8"
  , "Điều 28"
  , "Điều 28 khoản 1"
  , "Điều 28 khoản 1 điểm a"
  , "Điều 28 khoản 1 điểm b"
  , "Điều 28 khoản 2"
  , "Điều 29"
  , "Điều 29 khoản 1"
  , "Điều 29 khoản 1 điểm a"
  , "Điều 29 khoản 1 điểm b"
  , "Điều 29 khoản 1 điểm c"
  , "Điều 29 khoản 1 điểm d"
  , "Điều 29 khoản 1 điểm đ"
  , "Điều 29 khoản 2"
  , "Điều 29 khoản 3"
  , "Điều 30"
  , "Điều 30 khoản 1"
  , "Điều 30 khoản 2"
  , "Điều 30 khoản 3"
  , "Điều 30 khoản 4"
  , "Điều 30 khoản 4 điểm a"
  , "Điều 30 khoản 4 điểm b"
  , "Điều 30 khoản 5"
  , "Điều 30 khoản 5 điểm a"
  , "Điều 30 khoản 5 điểm b"
  , "Điều 30 khoản 5 điểm c"
  , "Điều 30 khoản 6"
  , "Điều 30 khoản 6 điểm a"
  , "Điều 30 khoản 6 điểm b"
  , "Điều 30 khoản 6 điểm c"
  , "Điều 30 khoản 6 điểm d"
  , "Điều 30 khoản 6 điểm đ"
  , "Điều 30 khoản 7"
  , "Điều 30 khoản 7 điểm a"
  , "Điều 30 khoản 7 điểm b"
  , "Điều 30 khoản 7 điểm c"
  , "Điều 30 khoản 8"
  , "Điều 30 khoản 9"
  , "Điều 31"
  , "Điều 31 khoản 1"
  , "Điều 31 khoản 2"
  , "Điều 31 khoản 3"
  , "Điều 31 khoản 3 điểm a"
  , "Điều 31 khoản 3 điểm b"
  , "Điều 31 khoản 4"
  , "Điều 31 khoản 5"
  , "Điều 32"
  , "Điều 32 khoản 1"
  , "Điều 32 khoản 2"
  , "Điều 32 khoản 3"
  , "Điều 32 khoản 4"
  , "Điều 33"
  , "Điều 33 khoản 1"
  , "Điều 33 khoản 1 điểm a"
  , "Điều 33 khoản 1 điểm b"
  , "Điều 33 khoản 1 điểm c"
  , "Điều 33 khoản 2"
  , "Điều 33 khoản 2 điểm a"
  , "Điều 33 khoản 2 điểm b"
  , "Điều 33 khoản 3"
  , "Điều 33 khoản 4"
  , "Điều 33 khoản 5"
  , "Điều 34"
  , "Điều 34 khoản 1"
  , "Điều 34 khoản 1 điểm a"
  , "Điều 34 khoản 1 điểm b"
  , "Điều 34 khoản 1 điểm c"
  , "Điều 34 khoản 1 điểm d"
  , "Điều 34 khoản 2"
  , "Điều 34 khoản 3"
  , "Điều 34 khoản 4"
  , "Điều 34 khoản 4 điểm a"
  , "Điều 34 khoản 4 điểm b"
  , "Điều 34 khoản 5"
  , "Điều 34 khoản 6"
  , "Điều 35"
  , "Điều 35 khoản 1"
  , "Điều 35 khoản 2"
  , "Điều 35 khoản 2 điểm a"
  , "Điều 35 khoản 2 điểm b"
  , "Điều 35 khoản 2 điểm c"
  , "Điều 35 khoản 2 điểm d"
  , "Điều 35 khoản 2 điểm đ"
  , "Điều 35 khoản 2 điểm e"
  , "Điều 35 khoản 3"
  , "Điều 35 khoản 4"
  , "Điều 35 khoản 4 điểm a"
  , "Điều 35 khoản 4 điểm b"
  , "Điều 35 khoản 4 điểm c"
  , "Điều 35 khoản 5"
  , "Điều 35 khoản 5 điểm a"
  , "Điều 35 khoản 5 điểm b"
  , "Điều 35 khoản 6"
  , "Điều 35 khoản 6 điểm a"
  , "Điều 35 khoản 6 điểm b"
  , "Điều 35 khoản 6 điểm c"
  , "Điều 35 khoản 6 điểm d"
  , "Điều 35 khoản 6 điểm đ"
  , "Điều 35 khoản 6 điểm e"
  , "Điều 35 khoản 7"
  , "Điều 36"
  , "Điều 36 khoản 1"
  , "Điều 36 khoản 2"
  , "Điều 36 khoản 2 điểm a"
  , "Điều 36 khoản 2 điểm b"
  , "Điều 36 khoản 2 điểm c"
  , "Điều 36 khoản 3"
  , "Điều 36 khoản 3 điểm a"
  , "Điều 36 khoản 3 điểm b"
  , "Điều 36 khoản 3 điểm c"
  , "Điều 36 khoản 3 điểm d"
  , "Điều 36 khoản 3 điểm đ"
  , "Điều 36 khoản 3 điểm e"
  , "Điều 36 khoản 3 điểm g"
  , "Điều 37"
  , "Điều 37 khoản 1"
  , "Điều 37 khoản 2"
  , "Điều 38"
  , "Điều 38 khoản 1"
  , "Điều 38 khoản 2"
  , "Điều 39"
  , "Điều 40"
  , "Điều 40 khoản 1"
  , "Điều 40 khoản 2"
  , "Điều 40 khoản 3"
  , "Điều 40 khoản 3 điểm a"
  , "Điều 40 khoản 3 điểm b"
  , "Điều 40 khoản 3 điểm c"
  , "Điều 40 khoản 4"
  , "Điều 40 khoản 4 điểm a"
  , "Điều 40 khoản 4 điểm b"
  , "Điều 40 khoản 5"
  , "Điều 40 khoản 6"
  , "Điều 41"
  , "Điều 41 khoản 1"
  , "Điều 41 khoản 2"
  , "Điều 41 khoản 2 điểm a"
  , "Điều 41 khoản 2 điểm b"
  , "Điều 42"
  , "Điều 42 khoản 1"
  , "Điều 42 khoản 1 điểm a"
  , "Điều 42 khoản 1 điểm b"
  , "Điều 42 khoản 2"
  , "Điều 42 khoản 2 điểm a"
  , "Điều 42 khoản 2 điểm b"
  , "Điều 43"
  , "Điều 43 khoản 1"
  , "Điều 43 khoản 2"
  , "Điều 43 khoản 3"
  , "Điều 43 khoản 3 điểm a"
  , "Điều 43 khoản 3 điểm b"
  , "Điều 43 khoản 3 điểm c"
  , "Điều 43 khoản 3 điểm d"
  , "Điều 44"
  , "Điều 44 khoản 1"
  , "Điều 44 khoản 2"
  , "Điều 44 khoản 3"
  , "Điều 44 khoản 4"
  , "Điều 44 khoản 5"
  , "Điều 44 khoản 6"
  , "Điều 44 khoản 7"
  , "Điều 44 khoản 8"
  , "Điều 44 khoản 9"
  , "Điều 44 khoản 10"
  , "Điều 44 khoản 11"
  , "Điều 45"
  , "Điều 45 khoản 1"
  , "Điều 45 khoản 2"
  , "Điều 45 khoản 3"
  , "Điều 45 khoản 4"
  , "Điều 46"
  , "Điều 46 khoản 1"
  , "Điều 46 khoản 2"
  , "Điều 46 khoản 3"
  , "Điều 46 khoản 4"
  , "Điều 46 khoản 5"
  , "Điều 46 khoản 6"
  , "Điều 46 khoản 7"
  , "Điều 47"
  , "Điều 47 khoản 1"
  , "Điều 47 khoản 2"
  , "Điều 47 khoản 3"
  , "Điều 47 khoản 4"
  , "Điều 47 khoản 5"
  , "Điều 47 khoản 6"
  , "Điều 47 khoản 7"
  , "Điều 48"
  , "Điều 48 khoản 1"
  , "Điều 48 khoản 2"
  , "Điều 48 khoản 3"
  , "Điều 48 khoản 4"
  , "Điều 48 khoản 5"
  , "Điều 49"
  , "Điều 49 khoản 1"
  , "Điều 49 khoản 2"
  , "Điều 49 khoản 3"
  , "Điều 50"
  , "Điều 51"
  , "Điều 51 khoản 1"
  , "Điều 51 khoản 2"
  , "Điều 52"
  , "Điều 53"
  , "Điều 54"
  , "Điều 54 khoản 1"
  , "Điều 54 khoản 2"
  , "Điều 55"
  , "Điều 55 khoản 1"
  , "Điều 55 khoản 1 điểm a"
  , "Điều 55 khoản 1 điểm b"
  , "Điều 55 khoản 1 điểm c"
  , "Điều 55 khoản 1 điểm d"
  , "Điều 55 khoản 1 điểm đ"
  , "Điều 55 khoản 2" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "73/2021/QH14", docType := .law, effective := ⟨2022, 1, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "Điều 5:5.1.1" .prohibition "trong_cay_co_chat_ma_tuy" .tt [] "Điều 5 khoản 1" []
  , nrm "Điều 5:5.1.2" .prohibition "huong_dan_trong_cay_co_chat_ma_tuy" .tt [] "Điều 5 khoản 1" []
  , nrm "Điều 5:5.2" .prohibition "hoat_dong_voi_chat_ma_tuy_tien_chat" .tt [] "Điều 5 khoản 2" []
  , nrm "Điều 5:5.3" .prohibition "chiem_doat_chat_ma_tuy_tien_chat" .tt [] "Điều 5 khoản 3" []
  , nrm "Điều 5:5.4.1" .prohibition "quan_ly_cap_phat_chat_ma_tuy_tien_chat" (.sit 0) [] "Điều 5 khoản 4" []
  , nrm "Điều 5:5.4.2" .prohibition "cho_phep_nguoi_khac_su_dung_thuoc_gay_nghien" (.sit 0) [] "Điều 5 khoản 4" []
  , nrm "Điều 5:5.5.1" .prohibition "su_dung_chat_ma_tuy" (.sit 0) [] "Điều 5 khoản 5" []
  , nrm "Điều 5:5.5.2" .prohibition "to_chuc_su_dung_chat_ma_tuy" (.sit 0) [] "Điều 5 khoản 5" []
  , nrm "Điều 5:5.5.3" .prohibition "cuong_buc_loi_keo_nguoi_khac_su_dung_ma_tuy" (.sit 0) [] "Điều 5 khoản 5" []
  , nrm "Điều 5:5.5.4" .prohibition "chua_chap_ho_tro_su_dung_ma_tuy" (.sit 0) [] "Điều 5 khoản 5" []
  , nrm "Điều 5:5.6" .prohibition "kinh_doanh_dung_cu_san_xuat_su_dung_ma_tuy" .tt [] "Điều 5 khoản 6" []
  , nrm "Điều 5:5.7" .prohibition "can_tro_xet_nghiem_quan_ly_cai_nghien" .tt [] "Điều 5 khoản 7" []
  , nrm "Điều 5:5.8" .prohibition "tra_thu_can_tro_nguoi_phong_chong_ma_tuy" .tt [] "Điều 5 khoản 8" []
  , nrm "Điều 5:5.9" .prohibition "loi_dung_chuc_vu_vi_pham_phap_luat_ma_tuy" .tt [] "Điều 5 khoản 9" []
  , nrm "Điều 5:5.10" .prohibition "huong_dan_quang_cao_tiep_thi_ma_tuy" .tt [] "Điều 5 khoản 10" []
  , nrm "Điều 5:5.11" .prohibition "ky_thi_nguoi_su_dung_cai_nghien_ma_tuy" .tt [] "Điều 5 khoản 11" []
  , nrm "Điều 12:12.1.a" .permission "hoat_dong_voi_chat_ma_tuy_tien_chat" (.and (.sit 1) (.sit 0)) [] "Điều 12 khoản 1 điểm a" ["Điều 12 khoản 1"]
  , nrm "Điều 12:12.1.b" .permission "hoat_dong_voi_chat_ma_tuy_tien_chat" (.and (.sit 1) (.sit 0)) [] "Điều 12 khoản 1 điểm b" ["Điều 12 khoản 1"]
  , nrm "Điều 12:12.1.c" .permission "hoat_dong_voi_chat_ma_tuy_tien_chat" (.and (.sit 1) (.sit 0)) [] "Điều 12 khoản 1 điểm c" ["Điều 12 khoản 1"]
  , nrm "Điều 12:12.2" .prohibition "hoat_dong_voi_chat_ma_tuy_tien_chat" (.and (.sit 1) (.not (.and (.not (.sit 0)) (.sit 1)))) [] "Điều 12 khoản 2" ["Điều 12 khoản 1"]
  , nrm "Điều 22:22.1.a" .prohibition "xet_nghiem_chat_ma_tuy_trong_co_the" (.not (.sit 2)) [] "Điều 22 khoản 1 điểm a" []
  , nrm "Điều 22:22.1.b" .prohibition "xet_nghiem_chat_ma_tuy_trong_co_the" (.not (.sit 3)) [] "Điều 22 khoản 1 điểm b" []
  , nrm "Điều 22:22.1.c" .prohibition "xet_nghiem_chat_ma_tuy_trong_co_the" (.not (.sit 4)) [] "Điều 22 khoản 1 điểm c" []
  , nrm "Điều 22:22.1.d.i" .prohibition "xet_nghiem_chat_ma_tuy_trong_co_the" (.not (.sit 5)) [] "Điều 22 khoản 1 điểm d" []
  , nrm "Điều 22:22.2" .obligation "xet_nghiem_chat_ma_tuy_trong_co_the" .tt [] "Điều 22 khoản 2" ["Điều 22 khoản 1"]
  , nrm "Điều 22:22.3" .obligation "bao_dam_kinh_phi_xet_nghiem" .tt [] "Điều 22 khoản 3" ["Điều 22 khoản 1"]
  , nrm "Điều 24:24.1" .obligation "cung_cap_thong_tin_su_dung_ma_tuy_cho_cong_an_xa" .tt [] "Điều 24 khoản 1" []
  , nrm "Điều 24:24.2" .obligation "chap_hanh_quan_ly_cua_ubnd_xa" .tt [] "Điều 24 khoản 2" [] ]

def notEncoded : List (String × String) :=
  [ ("Điều 5 khoản 12", "Khoản này quy định hành vi bị nghiêm cấm khác do luật định liên quan đến ma túy. Đây là điều khoản mở, không liệt kê cụ thể các hành vi nên không thể mã hóa thành một norm cố định mà phải để người duyệt đối chiếu với các văn bản pháp luật khác.") ]

def acts : List Act := ["bao_dam_kinh_phi_xet_nghiem", "can_tro_xet_nghiem_quan_ly_cai_nghien", "chap_hanh_quan_ly_cua_ubnd_xa", "chiem_doat_chat_ma_tuy_tien_chat", "cho_phep_nguoi_khac_su_dung_thuoc_gay_nghien", "chua_chap_ho_tro_su_dung_ma_tuy", "cung_cap_thong_tin_su_dung_ma_tuy_cho_cong_an_xa", "cuong_buc_loi_keo_nguoi_khac_su_dung_ma_tuy", "hoat_dong_voi_chat_ma_tuy_tien_chat", "huong_dan_quang_cao_tiep_thi_ma_tuy", "huong_dan_trong_cay_co_chat_ma_tuy", "kinh_doanh_dung_cu_san_xuat_su_dung_ma_tuy", "ky_thi_nguoi_su_dung_cai_nghien_ma_tuy", "loi_dung_chuc_vu_vi_pham_phap_luat_ma_tuy", "quan_ly_cap_phat_chat_ma_tuy_tien_chat", "su_dung_chat_ma_tuy", "to_chuc_su_dung_chat_ma_tuy", "tra_thu_can_tro_nguoi_phong_chong_ma_tuy", "trong_cay_co_chat_ma_tuy", "xet_nghiem_chat_ma_tuy_trong_co_the"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
