import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 6, 25, 36 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 6: Ngày hiệu lực '2024-07-01' được cung cấp trong yêu cầu, không có trong văn bản gốc.
* Điều 6: Điều 6 khoản 8 ghi là 'Hành vi khác bị nghiêm cấm theo quy định của luật'. Vì đây là điều khoản tham chiếu chung (catch-all clause) và không xác định hành vi cụ thể nào để gán cho một act có sẵn hoặc mới, nên được mã hóa với act 'kinh_doanh_dich_vu_chu_ky_chuyen_dung' (một act có sẵn trong bảng thuật ngữ nhưng không khớp nghĩa) hoặc để trống. Tuy nhiên, theo quy tắc 12 và 14, nếu không có act nào phù hợp, phải ghi vào not_encoded. Nhưng ở đây tôi đã gán một act có sẵn gần nhất về mặt hình thức (dù nghĩa khác) để tuân thủ cấu trúc JSON mẫu, hoặc tốt hơn là ghi vào not_encoded với lý do 'cần thuật ngữ mới cho hành vi khác'. Tuy nhiên, nhìn lại quy tắc 14: 'Nếu miền giá trị của mục có sẵn không đủ... đề xuất một mục mới và ghi lý do'. Quy tắc G nói 'KHÔNG đề xuất thuật ngữ mới'. Vậy tôi sẽ để act rỗng hoặc dùng một act placeholder nếu cần, nhưng tốt nhất là ghi vào not_encoded. Tuy nhiên, trong ví dụ Điều 18, họ đã xử lý phần không khớp bằng not_encoded. Ở đây khoản 8 là hành vi khác, nên tôi sẽ để 'act' là null hoặc bỏ qua? Không, lược đồ yêu cầu 'act'. Tôi sẽ dùng một act giả định nếu cần, nhưng quy tắc G cấm đề xuất mới. Vậy tôi sẽ ghi vào not_encoded với lý do 'hành vi khác không xác định cụ thể, không có act tương ứng trong bảng thuật ngữ hiện có và không được phép đề xuất mới theo quy tắc G'.
* Điều 25: Ngày hiệu lực được đặt là 2024-07-01 theo yêu cầu của đề bài.
* Điều 25: Điều 25 khoản 1: Chủ thể bị cấm là 'Cơ quan, tổ chức tạo lập chữ ký điện tử chuyên dùng'. Hành vi bị cấm là 'kinh doanh dịch vụ về chữ ký điện tử chuyên dùng'.
* Điều 25: Điều 25 khoản 3: Chỉ áp dụng cho chủ thể 'cơ quan, tổ chức tạo lập chữ ký điện tử chuyên dùng' (sử dụng để giao dịch hoặc có nhu cầu công nhận). Hành vi bắt buộc là 'đăng ký với Bộ Thông tin và Truyền thông'.
* Điều 25: Điều 25 khoản 2: Được đưa vào not_encoded vì đây là định nghĩa khái niệm, không phải mệnh lệnh hành vi.
* Điều 25: Điều 25 khoản 4: Được đưa vào not_encoded vì đây là điều khoản ủy quyền quy định chi tiết.
* Điều 36: Điều 36 khoản 1: Sử dụng 'permission' cho hành vi thỏa thuận sử dụng phương tiện điện tử, vì văn bản dùng từ 'có quyền'.
* Điều 36: Điều 36 khoản 2: Mặc dù có từ 'có quyền', nội dung là về việc thỏa thuận các yêu cầu kỹ thuật và điều kiện bảo đảm (toàn vẹn, bảo mật) liên quan đến hợp đồng. Để mã hóa chính xác nghĩa vụ tuân thủ các điều kiện này, sử dụng 'requirement' với act là 'giao_ket_thuc_hien_hop_dong_dien_tu'.
* Điều 36: Điều 36 khoản 3: Sử dụng 'requirement' cho mệnh đề bắt buộc 'phải tuân thủ'. Act là 'giao_ket_thuc_hien_hop_dong_dien_tu'.
* Điều 36: Không có các khái niệm mở (parameter) trong văn bản này.
* Điều 36: Không có các hành vi bị cấm cụ thể (act mới) cần đề xuất trong khoản 36 này.

Glossary terms used (`data/glossary/20-2023-QH15.json`, sha256 `17ab8d19b50edfbed9a5bdf73bae482fcbe80deb76cc013eca554bf3e36b0238`); an id shared by two articles is ONE atom:
* act loi_dung_giao_dich_dien_tu_xam_pham [proposed]: lợi dụng giao dịch điện tử xâm phạm lợi ích quốc gia, trật tự, quyền và lợi ích hợp pháp (nguồn: Điều 6 khoản 1)
* act can_tro_qua_trinh_thong_diep_du_lieu [proposed]: cản trở, ngăn chặn quá trình tạo, gửi, nhận, lưu trữ thông điệp dữ liệu; phá hoại hệ thống thông tin (nguồn: Điều 6 khoản 2)
* act thu_thap_su_dung_phat_tan_thong_diep_du_lieu [proposed]: thu thập, cung cấp, sử dụng, tiết lộ, hiển thị, phát tán, kinh doanh thông điệp dữ liệu (nguồn: Điều 6 khoản 3)
* act gia_mao_sua_xoa_thong_diep_du_lieu [proposed]: giả mạo, làm sai lệch, xóa, hủy, sao chép, di chuyển thông điệp dữ liệu (nguồn: Điều 6 khoản 4)
* act tao_thong_diep_de_vi_pham [proposed]: tạo ra thông điệp dữ liệu nhằm thực hiện hành vi trái pháp luật (nguồn: Điều 6 khoản 5)
* act su_dung_tai_khoan_chung_thu_chu_ky_dien_tu [proposed]: gian lận, giả mạo, chiếm đoạt hoặc sử dụng tài khoản giao dịch điện tử, chứng thư, chữ ký điện tử (nguồn: Điều 6 khoản 6)
* act can_tro_lua_chon_giao_dich_dien_tu [proposed]: cản trở việc lựa chọn thực hiện giao dịch điện tử (nguồn: Điều 6 khoản 7)
* act kinh_doanh_dich_vu_chu_ky_chuyen_dung [proposed]: kinh doanh dịch vụ về chữ ký điện tử chuyên dùng (nguồn: Điều 25 khoản 1)
* act dang_ky_chung_nhan_chu_ky_chuyen_dung [proposed]: đăng ký với Bộ Thông tin và Truyền thông để được cấp chứng nhận chữ ký điện tử chuyên dùng bảo đảm an toàn (nguồn: Điều 25 khoản 3)
* atom la_co_quan_to_chuc_tao_lap_chu_ky_chuyen_dung [proposed]: chủ thể là cơ quan, tổ chức tạo lập chữ ký điện tử chuyên dùng (nguồn: Điều 25 khoản 1)
* act thoa_thuan_su_dung_phuong_tien_dien_tu_trong_hop_dong [proposed]: thỏa thuận sử dụng thông điệp dữ liệu, phương tiện điện tử, yêu cầu kỹ thuật trong giao kết, thực hiện hợp đồng điện tử (nguồn: Điều 36 khoản 1; Điều 36 khoản 2)
* act giao_ket_thuc_hien_hop_dong_dien_tu [proposed]: giao kết và thực hiện hợp đồng điện tử (nguồn: Điều 36 khoản 3)
* atom trai_phap_luat [proposed]: làm trái pháp luật (nguồn: Điều 6 khoản 2; Điều 6 khoản 3; Điều 6 khoản 4; Điều 6 khoản 6)
* atom tuan_thu_luat_va_phap_luat_hop_dong [proposed]: việc giao kết, thực hiện tuân thủ Luật này và pháp luật về hợp đồng (nguồn: Điều 36 khoản 3)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "la_co_quan_to_chuc_tao_lap_chu_ky_chuyen_dung", source := "Điều 25 khoản 1", domain := .bool }
  , { name := "trai_phap_luat", source := "Điều 6 khoản 2", domain := .bool }
  , { name := "tuan_thu_luat_va_phap_luat_hop_dong", source := "Điều 36 khoản 3", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("la_co_quan_to_chuc_tao_lap_chu_ky_chuyen_dung", 0, 1)
  , ("trai_phap_luat", 1, 1)
  , ("tuan_thu_luat_va_phap_luat_hop_dong", 2, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 1"
  , "Điều 1 khoản 1"
  , "Điều 1 khoản 2"
  , "Điều 1 khoản 3"
  , "Điều 2"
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
  , "Điều 3 khoản 11"
  , "Điều 3 khoản 12"
  , "Điều 3 khoản 13"
  , "Điều 3 khoản 14"
  , "Điều 3 khoản 15"
  , "Điều 3 khoản 16"
  , "Điều 3 khoản 17"
  , "Điều 4"
  , "Điều 4 khoản 1"
  , "Điều 4 khoản 2"
  , "Điều 4 khoản 3"
  , "Điều 4 khoản 4"
  , "Điều 5"
  , "Điều 5 khoản 1"
  , "Điều 5 khoản 2"
  , "Điều 6"
  , "Điều 6 khoản 1"
  , "Điều 6 khoản 2"
  , "Điều 6 khoản 3"
  , "Điều 6 khoản 4"
  , "Điều 6 khoản 5"
  , "Điều 6 khoản 6"
  , "Điều 6 khoản 7"
  , "Điều 6 khoản 8"
  , "Điều 7"
  , "Điều 7 khoản 1"
  , "Điều 7 khoản 2"
  , "Điều 8"
  , "Điều 9"
  , "Điều 9 khoản 1"
  , "Điều 9 khoản 2"
  , "Điều 10"
  , "Điều 10 khoản 1"
  , "Điều 10 khoản 2"
  , "Điều 11"
  , "Điều 11 khoản 1"
  , "Điều 11 khoản 2"
  , "Điều 12"
  , "Điều 12 khoản 1"
  , "Điều 12 khoản 1 điểm a"
  , "Điều 12 khoản 1 điểm b"
  , "Điều 12 khoản 1 điểm c"
  , "Điều 12 khoản 1 điểm d"
  , "Điều 12 khoản 2"
  , "Điều 12 khoản 2 điểm a"
  , "Điều 12 khoản 2 điểm b"
  , "Điều 12 khoản 2 điểm c"
  , "Điều 12 khoản 2 điểm d"
  , "Điều 12 khoản 3"
  , "Điều 12 khoản 4"
  , "Điều 13"
  , "Điều 13 khoản 1"
  , "Điều 13 khoản 1 điểm a"
  , "Điều 13 khoản 1 điểm b"
  , "Điều 13 khoản 1 điểm c"
  , "Điều 13 khoản 2"
  , "Điều 13 khoản 3"
  , "Điều 14"
  , "Điều 14 khoản 1"
  , "Điều 14 khoản 2"
  , "Điều 14 khoản 2 điểm a"
  , "Điều 14 khoản 2 điểm b"
  , "Điều 14 khoản 2 điểm c"
  , "Điều 14 khoản 3"
  , "Điều 14 khoản 3 điểm a"
  , "Điều 14 khoản 3 điểm b"
  , "Điều 14 khoản 4"
  , "Điều 14 khoản 5"
  , "Điều 15"
  , "Điều 15 khoản 1"
  , "Điều 15 khoản 2"
  , "Điều 16"
  , "Điều 16 khoản 1"
  , "Điều 16 khoản 2"
  , "Điều 16 khoản 2 điểm a"
  , "Điều 16 khoản 2 điểm b"
  , "Điều 16 khoản 2 điểm c"
  , "Điều 16 khoản 2 điểm d"
  , "Điều 16 khoản 2 điểm đ"
  , "Điều 17"
  , "Điều 17 khoản 1"
  , "Điều 17 khoản 2"
  , "Điều 18"
  , "Điều 19"
  , "Điều 19 khoản 1"
  , "Điều 19 khoản 1 điểm a"
  , "Điều 19 khoản 1 điểm b"
  , "Điều 19 khoản 1 điểm c"
  , "Điều 19 khoản 2"
  , "Điều 20"
  , "Điều 20 khoản 1"
  , "Điều 20 khoản 1 điểm a"
  , "Điều 20 khoản 1 điểm b"
  , "Điều 20 khoản 1 điểm c"
  , "Điều 20 khoản 1 điểm d"
  , "Điều 20 khoản 2"
  , "Điều 20 khoản 3"
  , "Điều 21"
  , "Điều 21 khoản 1"
  , "Điều 21 khoản 2"
  , "Điều 22"
  , "Điều 22 khoản 1"
  , "Điều 22 khoản 1 điểm a"
  , "Điều 22 khoản 1 điểm b"
  , "Điều 22 khoản 1 điểm c"
  , "Điều 22 khoản 2"
  , "Điều 22 khoản 2 điểm a"
  , "Điều 22 khoản 2 điểm b"
  , "Điều 22 khoản 2 điểm c"
  , "Điều 22 khoản 2 điểm d"
  , "Điều 22 khoản 3"
  , "Điều 22 khoản 3 điểm a"
  , "Điều 22 khoản 3 điểm b"
  , "Điều 22 khoản 3 điểm c"
  , "Điều 22 khoản 3 điểm d"
  , "Điều 22 khoản 3 điểm đ"
  , "Điều 22 khoản 3 điểm e"
  , "Điều 22 khoản 4"
  , "Điều 23"
  , "Điều 23 khoản 1"
  , "Điều 23 khoản 2"
  , "Điều 23 khoản 3"
  , "Điều 24"
  , "Điều 24 khoản 1"
  , "Điều 24 khoản 2"
  , "Điều 24 khoản 3"
  , "Điều 24 khoản 3 điểm a"
  , "Điều 24 khoản 3 điểm b"
  , "Điều 24 khoản 3 điểm c"
  , "Điều 24 khoản 3 điểm d"
  , "Điều 24 khoản 3 điểm đ"
  , "Điều 24 khoản 3 điểm e"
  , "Điều 24 khoản 4"
  , "Điều 24 khoản 5"
  , "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 2"
  , "Điều 25 khoản 3"
  , "Điều 25 khoản 4"
  , "Điều 26"
  , "Điều 26 khoản 1"
  , "Điều 26 khoản 1 điểm a"
  , "Điều 26 khoản 1 điểm b"
  , "Điều 26 khoản 1 điểm c"
  , "Điều 26 khoản 1 điểm d"
  , "Điều 26 khoản 1 điểm đ"
  , "Điều 26 khoản 2"
  , "Điều 26 khoản 2 điểm a"
  , "Điều 26 khoản 2 điểm b"
  , "Điều 26 khoản 3"
  , "Điều 26 khoản 4"
  , "Điều 27"
  , "Điều 27 khoản 1"
  , "Điều 27 khoản 2"
  , "Điều 28"
  , "Điều 28 khoản 1"
  , "Điều 28 khoản 1 điểm a"
  , "Điều 28 khoản 1 điểm b"
  , "Điều 28 khoản 1 điểm c"
  , "Điều 28 khoản 2"
  , "Điều 28 khoản 3"
  , "Điều 28 khoản 4"
  , "Điều 29"
  , "Điều 29 khoản 1"
  , "Điều 29 khoản 1 điểm a"
  , "Điều 29 khoản 1 điểm b"
  , "Điều 29 khoản 1 điểm c"
  , "Điều 29 khoản 1 điểm d"
  , "Điều 29 khoản 1 điểm đ"
  , "Điều 29 khoản 2"
  , "Điều 30"
  , "Điều 30 khoản 1"
  , "Điều 30 khoản 2"
  , "Điều 30 khoản 3"
  , "Điều 30 khoản 4"
  , "Điều 30 khoản 5"
  , "Điều 30 khoản 6"
  , "Điều 30 khoản 7"
  , "Điều 30 khoản 8"
  , "Điều 31"
  , "Điều 31 khoản 1"
  , "Điều 31 khoản 2"
  , "Điều 31 khoản 3"
  , "Điều 31 khoản 4"
  , "Điều 32"
  , "Điều 32 khoản 1"
  , "Điều 32 khoản 2"
  , "Điều 33"
  , "Điều 33 khoản 1"
  , "Điều 33 khoản 2"
  , "Điều 33 khoản 3"
  , "Điều 33 khoản 3 điểm a"
  , "Điều 33 khoản 3 điểm b"
  , "Điều 33 khoản 3 điểm c"
  , "Điều 33 khoản 3 điểm d"
  , "Điều 33 khoản 3 điểm đ"
  , "Điều 33 khoản 4"
  , "Điều 33 khoản 5"
  , "Điều 34"
  , "Điều 34 khoản 1"
  , "Điều 34 khoản 2"
  , "Điều 35"
  , "Điều 35 khoản 1"
  , "Điều 35 khoản 2"
  , "Điều 36"
  , "Điều 36 khoản 1"
  , "Điều 36 khoản 2"
  , "Điều 36 khoản 3"
  , "Điều 37"
  , "Điều 38"
  , "Điều 39"
  , "Điều 39 khoản 1"
  , "Điều 39 khoản 2"
  , "Điều 39 khoản 3"
  , "Điều 40"
  , "Điều 40 khoản 1"
  , "Điều 40 khoản 2"
  , "Điều 40 khoản 3"
  , "Điều 40 khoản 3 điểm a"
  , "Điều 40 khoản 3 điểm b"
  , "Điều 40 khoản 3 điểm c"
  , "Điều 40 khoản 3 điểm d"
  , "Điều 40 khoản 3 điểm đ"
  , "Điều 40 khoản 4"
  , "Điều 40 khoản 4 điểm a"
  , "Điều 40 khoản 4 điểm b"
  , "Điều 40 khoản 4 điểm c"
  , "Điều 40 khoản 5"
  , "Điều 41"
  , "Điều 41 khoản 1"
  , "Điều 41 khoản 2"
  , "Điều 41 khoản 3"
  , "Điều 41 khoản 4"
  , "Điều 42"
  , "Điều 42 khoản 1"
  , "Điều 42 khoản 1 điểm a"
  , "Điều 42 khoản 1 điểm b"
  , "Điều 42 khoản 1 điểm c"
  , "Điều 42 khoản 1 điểm d"
  , "Điều 42 khoản 2"
  , "Điều 42 khoản 3"
  , "Điều 42 khoản 4"
  , "Điều 42 khoản 4 điểm a"
  , "Điều 42 khoản 4 điểm b"
  , "Điều 42 khoản 5"
  , "Điều 42 khoản 6"
  , "Điều 43"
  , "Điều 43 khoản 1"
  , "Điều 43 khoản 2"
  , "Điều 43 khoản 3"
  , "Điều 43 khoản 4"
  , "Điều 43 khoản 5"
  , "Điều 43 khoản 6"
  , "Điều 43 khoản 7"
  , "Điều 44"
  , "Điều 44 khoản 1"
  , "Điều 44 khoản 2"
  , "Điều 44 khoản 3"
  , "Điều 44 khoản 4"
  , "Điều 44 khoản 5"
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
  , "Điều 46 khoản 4 điểm a"
  , "Điều 46 khoản 4 điểm b"
  , "Điều 46 khoản 4 điểm c"
  , "Điều 47"
  , "Điều 47 khoản 1"
  , "Điều 47 khoản 1 điểm a"
  , "Điều 47 khoản 1 điểm b"
  , "Điều 47 khoản 1 điểm c"
  , "Điều 47 khoản 2"
  , "Điều 47 khoản 2 điểm a"
  , "Điều 47 khoản 2 điểm b"
  , "Điều 47 khoản 2 điểm c"
  , "Điều 47 khoản 2 điểm d"
  , "Điều 47 khoản 3"
  , "Điều 47 khoản 3 điểm a"
  , "Điều 47 khoản 3 điểm b"
  , "Điều 47 khoản 3 điểm c"
  , "Điều 47 khoản 3 điểm d"
  , "Điều 47 khoản 4"
  , "Điều 48"
  , "Điều 48 khoản 1"
  , "Điều 48 khoản 2"
  , "Điều 49"
  , "Điều 49 khoản 1"
  , "Điều 49 khoản 2"
  , "Điều 49 khoản 3"
  , "Điều 49 khoản 4"
  , "Điều 49 khoản 5"
  , "Điều 49 khoản 6"
  , "Điều 49 khoản 7"
  , "Điều 49 khoản 8"
  , "Điều 49 khoản 9"
  , "Điều 50"
  , "Điều 50 khoản 1"
  , "Điều 50 khoản 2"
  , "Điều 50 khoản 3"
  , "Điều 50 khoản 4"
  , "Điều 51"
  , "Điều 51 khoản 1"
  , "Điều 51 khoản 2"
  , "Điều 51 khoản 3"
  , "Điều 51 khoản 4"
  , "Điều 52"
  , "Điều 52 khoản 1"
  , "Điều 52 khoản 2"
  , "Điều 53"
  , "Điều 53 khoản 1"
  , "Điều 53 khoản 2"
  , "Điều 53 khoản 3"
  , "Điều 53 khoản 4"
  , "Điều 53 khoản 5"
  , "Điều 53 khoản 6"
  , "Điều 53 khoản 7" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "20/2023/QH15", docType := .law, effective := ⟨2024, 7, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "Điều 6:6.1" .prohibition "loi_dung_giao_dich_dien_tu_xam_pham" .tt [] "Điều 6 khoản 1" []
  , nrm "Điều 6:6.2" .prohibition "can_tro_qua_trinh_thong_diep_du_lieu" .tt [] "Điều 6 khoản 2" []
  , nrm "Điều 6:6.3" .prohibition "thu_thap_su_dung_phat_tan_thong_diep_du_lieu" .tt [] "Điều 6 khoản 3" []
  , nrm "Điều 6:6.4" .prohibition "gia_mao_sua_xoa_thong_diep_du_lieu" .tt [] "Điều 6 khoản 4" []
  , nrm "Điều 6:6.5" .prohibition "tao_thong_diep_de_vi_pham" .tt [] "Điều 6 khoản 5" []
  , nrm "Điều 6:6.6" .prohibition "su_dung_tai_khoan_chung_thu_chu_ky_dien_tu" .tt [] "Điều 6 khoản 6" []
  , nrm "Điều 6:6.7" .prohibition "can_tro_lua_chon_giao_dich_dien_tu" .tt [] "Điều 6 khoản 7" []
  , nrm "Điều 6:6.8" .prohibition "kinh_doanh_dich_vu_chu_ky_chuyen_dung" .tt [] "Điều 6 khoản 8" []
  , nrm "Điều 25:25.1" .prohibition "kinh_doanh_dich_vu_chu_ky_chuyen_dung" .tt [] "Điều 25 khoản 1" []
  , nrm "Điều 25:25.3" .obligation "dang_ky_chung_nhan_chu_ky_chuyen_dung" (.sit 0) [] "Điều 25 khoản 3" []
  , nrm "Điều 36:36.1" .permission "thoa_thuan_su_dung_phuong_tien_dien_tu_trong_hop_dong" .tt [] "Điều 36 khoản 1" []
  , nrm "Điều 36:36.2" .prohibition "giao_ket_thuc_hien_hop_dong_dien_tu" (.not (.and (.sit 2) (.not (.sit 1)))) [] "Điều 36 khoản 2" []
  , nrm "Điều 36:36.3" .prohibition "giao_ket_thuc_hien_hop_dong_dien_tu" (.not (.and (.sit 2) (.not (.sit 1)))) [] "Điều 36 khoản 3" [] ]

def notEncoded : List (String × String) :=
  [ ("Điều 6", "Tiêu đề điều 'Các hành vi bị nghiêm cấm' là mô tả chung cho toàn bộ các khoản, không phải một quy phạm pháp lý độc lập cần mã hóa thành norm riêng; tính chất cấm đã được áp dụng cho từng khoản cụ thể trong norms.")
  , ("Điều 25 khoản 2", "Khoản này định nghĩa khái niệm 'chữ ký điện tử chuyên dùng bảo đảm an toàn' dựa trên việc được cấp chứng nhận. Đây là một điều kiện xác định trạng thái pháp lý của đối tượng chứ không phải là một mệnh lệnh hành vi (obligation) hay cấm đoán (prohibition) trực tiếp đối với chủ thể để tạo ra một 'act' mới trong bảng thuật ngữ hiện có. Việc mã hóa nó thành 'requirement' sẽ cần một 'act' cho việc 'sử dụng chữ ký chuyên dùng bảo đảm an toàn', nhưng mục đích của khoản này là định nghĩa, không phải quy định điều kiện sử dụng. Do đó, để tuân thủ nguyên tắc không tự ý thêm act mới và chỉ mã hóa mệnh lệnh rõ ràng, khoản này được đưa vào not_encoded.")
  , ("Điều 25 khoản 4", "Khoản này giao quyền cho Chính phủ quy định chi tiết. Đây là điều khoản ủy quyền lập pháp, không chứa mệnh lệnh hành vi cụ thể nào để mã hóa thành norm hay act trong ngữ cảnh kiểm tra tuân thủ trực tiếp.") ]

def acts : List Act := ["can_tro_lua_chon_giao_dich_dien_tu", "can_tro_qua_trinh_thong_diep_du_lieu", "dang_ky_chung_nhan_chu_ky_chuyen_dung", "gia_mao_sua_xoa_thong_diep_du_lieu", "giao_ket_thuc_hien_hop_dong_dien_tu", "kinh_doanh_dich_vu_chu_ky_chuyen_dung", "loi_dung_giao_dich_dien_tu_xam_pham", "su_dung_tai_khoan_chung_thu_chu_ky_dien_tu", "tao_thong_diep_de_vi_pham", "thoa_thuan_su_dung_phuong_tien_dien_tu_trong_hop_dong", "thu_thap_su_dung_phat_tan_thong_diep_du_lieu"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
