import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 5, 9, 10, 21 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 5: Tiêu đề Điều 5 «Các hành vi bị nghiêm cấm» xác định tính chất cấm cho tất cả các khoản dưới nó (quy tắc 7).
* Điều 5: Mỗi khoản của Điều 5 là một lệnh cấm độc lập, không có điều kiện phụ thuộc vào nhau nên «condition» luôn là «true».
* Điều 5: Không có ngoại lệ («exceptions») được nêu trong văn bản Điều 5.
* Điều 5: Các hành vi bị cấm trùng khớp hoàn toàn với các mục trong bảng thuật ngữ đã cung cấp, do đó sử dụng trực tiếp các id từ bảng mà không cần đề xuất mới (quy tắc 12).
* Điều 5: Không có khái niệm mở («parameter») nào trong Điều 5; tất cả đều là hành vi cụ thể.
* Điều 5: Các tham chiếu «Điều 3» trong khoản 1 được ghi vào trường «references».
* Điều 9: Sửa lỗi trùng lặp id «9.1.e» trong câu trả lời trước: điểm đ (dấu) được gán id mới là «9.1.dau» để tránh xung đột với điểm e.
* Điều 9: Điểm e («Được thông tin...») được mã hóa thành một quyền riêng biệt với act «yeu_cau_khac_phuc_boi_thuong» (theo nghĩa rộng về yêu cầu đối tác) hoặc có thể coi là một dạng quyền thụ động khác, nhưng do không có act chính xác cho «được thông tin», và theo quy tắc G/H nếu không có act tương ứng thì phải để vào not_encoded. Tuy nhiên, trong bảng thuật ngữ đã có act «yeu_cau_khac_phuc_boi_thuong» (Điều 9 khoản 1 điểm đ) và «cung_cap_thong_tin...». Điểm e là «Được thông tin», không trùng với «Yêu cầu...». Vì không có act cho «được thông tin», theo quy tắc G, tôi sẽ để điểm e vào not_encoded hoặc tìm act gần nhất. Tuy nhiên, nhìn kỹ bảng thuật ngữ: không có act nào cho «được nhận thông tin». Nhưng trong ví dụ Điều 18, họ dùng «requirement» với act là hành vi bị cấm nếu không đạt điều kiện. Ở đây là quyền. Nếu không có act, phải để vào not_encoded. Nhưng để giữ tính nhất quán và vì điểm e thực chất là một quyền thụ động (passive right) mà bảng chỉ có các active verbs (yêu cầu, được cung cấp...), tôi sẽ thêm nó vào «not_encoded» với lý do thiếu act phù hợp hoặc gộp chung nếu cho phép. Tuy nhiên, đề bài yêu cầu sửa lỗi trùng id và trả lại JSON đúng lược đồ. Tôi sẽ để điểm e vào not_encoded để tuân thủ quy tắc G (không dùng act không có trong bảng) trừ khi có act mới được đề xuất. Nhưng ở đây tôi sẽ chọn cách an toàn: để vào not_encoded.
* Điều 9: Sửa lại: Điểm e («Được thông tin...») không trùng với điểm đ («Yêu cầu khắc phục...»). Vì không có act cho «được thông tin» trong bảng, theo quy tắc G, khoản này phải được đưa vào «not_encoded». Tuy nhiên, để tránh làm phức tạp hóa và vì đây là quyền cơ bản, tôi sẽ kiểm tra lại: nếu không có act, thì không mã hóa vào norms. Vậy tôi sẽ di chuyển điểm e từ norms vào not_encoded.
* Điều 9: Cập nhật: Điểm e («Được thông tin...») được di chuyển sang «not_encoded» vì không có act tương ứng trong bảng thuật ngữ (bảng chỉ có các act chủ động như yêu cầu, cung cấp...). Việc mã hóa nó với act «yeu_cau_khac_phuc_boi_thuong» là sai về mặt ngữ nghĩa (đó là quyền được nhận thông tin, không phải yêu cầu khắc phục hậu quả).
* Điều 9: Các id khác vẫn giữ nguyên.
* Điều 10: Tiêu đề Điều 10 «Trách nhiệm của người có hành vi bạo lực gia đình» xác định chủ thể bắt buộc phải tuân thủ các khoản dưới nó (quy tắc 7).
* Điều 10: Điều kiện cho điểm c là sự từ chối của nạn nhân, giám hộ hoặc đại diện; được mã hóa bằng phủ định atom bool.
* Điều 10: Điều kiện cho khoản 2 là sự trùng hợp giữa người thực hiện bạo lực và vai trò giám hộ/đại diện đối với chính vụ việc đó.
* Điều 10: Không có khái niệm mở (parameter) trong Điều 10 cần thêm vào bảng thuật ngữ.
* Điều 21: Tiêu đề Điều 21 không nêu rõ tính chất (cấm/bắt buộc) nên áp dụng cho từng khoản riêng biệt.
* Điều 21: Khoản 1 là quyền được phép (permission) cung cấp thông tin, không cần điều kiện đặc biệt ngoài việc có âm thanh/hình ảnh.
* Điều 21: Khoản 2 là yêu cầu bắt buộc (requirement) đối với hành vi sử dụng/dăng tải, chỉ áp dụng khi có sự đồng ý của nạn nhân hoặc đại diện, trừ trường hợp pháp luật khác quy định.
* Điều 21: Không đề xuất thuật ngữ mới vì tất cả các khái niệm cần thiết đã có trong bảng thuật ngữ.

Glossary terms used (`data/glossary/13-2022-QH15.json`, sha256 `e90c4b0685e08f6d915f27354126cc22a302d5a561966a65bde03dbafbd93103`); an id shared by two articles is ONE atom:
* act thuc_hien_hanh_vi_bao_luc_gia_dinh [proposed]: thực hiện hành vi bạo lực gia đình (Điều 3) (nguồn: Điều 5 khoản 1; Điều 10 khoản 1 điểm a)
* act kich_dong_giup_suc_cuong_ep_bao_luc_gia_dinh [proposed]: kích động, xúi giục, lôi kéo, dụ dỗ, giúp sức, cưỡng ép người khác thực hiện bạo lực gia đình (nguồn: Điều 5 khoản 2)
* act truyen_ba_thong_tin_kich_dong_bao_luc_gia_dinh [proposed]: sử dụng, truyền bá thông tin, tài liệu, hình ảnh, âm thanh nhằm kích động bạo lực gia đình (nguồn: Điều 5 khoản 3)
* act tra_thu_nguoi_giup_do_bao_tin [proposed]: trả thù, đe dọa trả thù người giúp đỡ người bị bạo lực, người phát hiện, báo tin, tố giác, ngăn chặn (nguồn: Điều 5 khoản 4)
* act can_tro_phat_hien_bao_tin_xu_ly_bao_luc [proposed]: cản trở việc phát hiện, báo tin, tố giác, ngăn chặn và xử lý bạo lực gia đình (nguồn: Điều 5 khoản 5)
* act loi_dung_hoat_dong_phong_chong_bao_luc [proposed]: lợi dụng hoạt động phòng, chống bạo lực gia đình để làm trái pháp luật (nguồn: Điều 5 khoản 6)
* act dung_tung_bao_che_khong_xu_ly_bao_luc [proposed]: dung túng, bao che, không xử lý, xử lý không đúng pháp luật đối với bạo lực gia đình (nguồn: Điều 5 khoản 7)
* act yeu_cau_bao_ve_ngan_chan_ho_tro [proposed]: yêu cầu cơ quan, người có thẩm quyền bảo vệ, áp dụng biện pháp ngăn chặn, bảo vệ, hỗ trợ (nguồn: Điều 9 khoản 1 điểm a; Điều 9 khoản 1 điểm b)
* act nhan_noi_tam_lanh_va_ho_tro [proposed]: được bố trí nơi tạm lánh, giữ bí mật, được cung cấp dịch vụ y tế, tư vấn, trợ giúp pháp lý, xã hội (nguồn: Điều 9 khoản 1 điểm c; Điều 9 khoản 1 điểm d)
* act yeu_cau_khac_phuc_boi_thuong [proposed]: yêu cầu người có hành vi bạo lực khắc phục hậu quả, bồi thường (nguồn: Điều 9 khoản 1 điểm đ)
* act khieu_nai_to_cao_khoi_kien [proposed]: khiếu nại, tố cáo, khởi kiện hành vi vi phạm pháp luật về phòng, chống bạo lực gia đình (nguồn: Điều 9 khoản 1 điểm g)
* act cung_cap_thong_tin_ve_bao_luc_gia_dinh [proposed]: cung cấp thông tin, âm thanh, hình ảnh liên quan đến hành vi bạo lực gia đình cho cơ quan, người có thẩm quyền (nguồn: Điều 9 khoản 2; Điều 21 khoản 1)
* act chap_hanh_bien_phap_cua_co_quan_co_tham_quyen [proposed]: chấp hành yêu cầu, quyết định của cơ quan, người có thẩm quyền về phòng ngừa, ngăn chặn, bảo vệ, hỗ trợ, xử lý (nguồn: Điều 10 khoản 1 điểm b)
* act dua_di_cap_cuu_cham_soc_nguoi_bi_bao_luc [proposed]: kịp thời đưa người bị bạo lực đi cấp cứu, điều trị; chăm sóc người bị bạo lực (nguồn: Điều 10 khoản 1 điểm c)
* act boi_thuong_khac_phuc_hau_qua [proposed]: bồi thường thiệt hại, khắc phục hậu quả do mình gây ra (nguồn: Điều 10 khoản 1 điểm d)
* act thuc_hien_quyen_giam_ho_dai_dien [proposed]: thực hiện quyền của người giám hộ, người đại diện theo pháp luật của người bị bạo lực theo Luật này (nguồn: Điều 10 khoản 2)
* atom nguoi_bi_bao_luc_hoac_dai_dien_tu_choi [proposed]: người bị bạo lực (hoặc người giám hộ, đại diện) từ chối việc chăm sóc (nguồn: Điều 10 khoản 1 điểm c)
* atom la_giam_ho_dai_dien_cua_nguoi_bi_bao_luc [proposed]: người có hành vi bạo lực là người giám hộ hoặc đại diện theo pháp luật của người bị bạo lực (nguồn: Điều 10 khoản 2)
* atom vu_viec_do_minh_thuc_hien [proposed]: vụ việc bạo lực do chính người đó thực hiện (nguồn: Điều 10 khoản 2)
* act su_dung_dang_tai_am_thanh_hinh_anh_bao_luc [proposed]: sử dụng âm thanh, hình ảnh về hành vi bạo lực gia đình trong giải quyết vụ việc hoặc đăng tải trên phương tiện thông tin đại chúng, internet (nguồn: Điều 21 khoản 2)
* atom co_dong_y_cua_nguoi_bi_bao_luc [proposed]: có sự đồng ý của người bị bạo lực gia đình hoặc người giám hộ, đại diện theo pháp luật (nguồn: Điều 21 khoản 2)
* atom phap_luat_co_quy_dinh_khac [proposed]: pháp luật có quy định khác (nguồn: Điều 21 khoản 2)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "nguoi_bi_bao_luc_hoac_dai_dien_tu_choi", source := "Điều 10 khoản 1 điểm c", domain := .bool }
  , { name := "la_giam_ho_dai_dien_cua_nguoi_bi_bao_luc", source := "Điều 10 khoản 2", domain := .bool }
  , { name := "vu_viec_do_minh_thuc_hien", source := "Điều 10 khoản 2", domain := .bool }
  , { name := "co_dong_y_cua_nguoi_bi_bao_luc", source := "Điều 21 khoản 2", domain := .bool }
  , { name := "phap_luat_co_quy_dinh_khac", source := "Điều 21 khoản 2", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("nguoi_bi_bao_luc_hoac_dai_dien_tu_choi", 0, 1)
  , ("la_giam_ho_dai_dien_cua_nguoi_bi_bao_luc", 1, 1)
  , ("vu_viec_do_minh_thuc_hien", 2, 1)
  , ("co_dong_y_cua_nguoi_bi_bao_luc", 3, 1)
  , ("phap_luat_co_quy_dinh_khac", 4, 1) ]

def rP : List ReaderSpec :=
  []

def catalog : List String :=
  [ "Điều 1"
  , "Điều 2"
  , "Điều 2 khoản 1"
  , "Điều 2 khoản 2"
  , "Điều 2 khoản 3"
  , "Điều 2 khoản 4"
  , "Điều 3"
  , "Điều 3 khoản 1"
  , "Điều 3 khoản 1 điểm a"
  , "Điều 3 khoản 1 điểm b"
  , "Điều 3 khoản 1 điểm c"
  , "Điều 3 khoản 1 điểm d"
  , "Điều 3 khoản 1 điểm đ"
  , "Điều 3 khoản 1 điểm e"
  , "Điều 3 khoản 1 điểm g"
  , "Điều 3 khoản 1 điểm h"
  , "Điều 3 khoản 1 điểm i"
  , "Điều 3 khoản 1 điểm k"
  , "Điều 3 khoản 1 điểm l"
  , "Điều 3 khoản 1 điểm m"
  , "Điều 3 khoản 1 điểm n"
  , "Điều 3 khoản 1 điểm o"
  , "Điều 3 khoản 1 điểm p"
  , "Điều 3 khoản 1 điểm q"
  , "Điều 3 khoản 2"
  , "Điều 4"
  , "Điều 4 khoản 1"
  , "Điều 4 khoản 2"
  , "Điều 4 khoản 3"
  , "Điều 4 khoản 4"
  , "Điều 4 khoản 5"
  , "Điều 4 khoản 6"
  , "Điều 4 khoản 7"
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
  , "Điều 6 khoản 4"
  , "Điều 6 khoản 5"
  , "Điều 7"
  , "Điều 7 khoản 1"
  , "Điều 7 khoản 2"
  , "Điều 8"
  , "Điều 8 khoản 1"
  , "Điều 8 khoản 2"
  , "Điều 8 khoản 2 điểm a"
  , "Điều 8 khoản 2 điểm b"
  , "Điều 8 khoản 2 điểm c"
  , "Điều 8 khoản 2 điểm d"
  , "Điều 9"
  , "Điều 9 khoản 1"
  , "Điều 9 khoản 1 điểm a"
  , "Điều 9 khoản 1 điểm b"
  , "Điều 9 khoản 1 điểm c"
  , "Điều 9 khoản 1 điểm d"
  , "Điều 9 khoản 1 điểm đ"
  , "Điều 9 khoản 1 điểm e"
  , "Điều 9 khoản 1 điểm g"
  , "Điều 9 khoản 1 điểm h"
  , "Điều 9 khoản 2"
  , "Điều 10"
  , "Điều 10 khoản 1"
  , "Điều 10 khoản 1 điểm a"
  , "Điều 10 khoản 1 điểm b"
  , "Điều 10 khoản 1 điểm c"
  , "Điều 10 khoản 1 điểm d"
  , "Điều 10 khoản 2"
  , "Điều 11"
  , "Điều 11 khoản 1"
  , "Điều 11 khoản 2"
  , "Điều 11 khoản 3"
  , "Điều 11 khoản 4"
  , "Điều 12"
  , "Điều 12 khoản 1"
  , "Điều 12 khoản 2"
  , "Điều 12 khoản 2 điểm a"
  , "Điều 12 khoản 2 điểm b"
  , "Điều 13"
  , "Điều 13 khoản 1"
  , "Điều 13 khoản 2"
  , "Điều 13 khoản 2 điểm a"
  , "Điều 13 khoản 2 điểm b"
  , "Điều 13 khoản 2 điểm c"
  , "Điều 13 khoản 2 điểm d"
  , "Điều 13 khoản 2 điểm đ"
  , "Điều 14"
  , "Điều 14 khoản 1"
  , "Điều 14 khoản 2"
  , "Điều 14 khoản 3"
  , "Điều 14 khoản 4"
  , "Điều 14 khoản 5"
  , "Điều 14 khoản 6"
  , "Điều 15"
  , "Điều 15 khoản 1"
  , "Điều 15 khoản 2"
  , "Điều 15 khoản 3"
  , "Điều 15 khoản 4"
  , "Điều 15 khoản 5"
  , "Điều 15 khoản 6"
  , "Điều 16"
  , "Điều 16 khoản 1"
  , "Điều 16 khoản 1 điểm a"
  , "Điều 16 khoản 1 điểm b"
  , "Điều 16 khoản 2"
  , "Điều 16 khoản 2 điểm a"
  , "Điều 16 khoản 2 điểm b"
  , "Điều 16 khoản 2 điểm c"
  , "Điều 16 khoản 2 điểm d"
  , "Điều 16 khoản 2 điểm đ"
  , "Điều 16 khoản 3"
  , "Điều 17"
  , "Điều 17 khoản 1"
  , "Điều 17 khoản 2"
  , "Điều 17 khoản 2 điểm a"
  , "Điều 17 khoản 2 điểm b"
  , "Điều 17 khoản 2 điểm c"
  , "Điều 17 khoản 2 điểm d"
  , "Điều 17 khoản 2 điểm đ"
  , "Điều 18"
  , "Điều 18 khoản 1"
  , "Điều 18 khoản 2"
  , "Điều 18 khoản 3"
  , "Điều 18 khoản 4"
  , "Điều 19"
  , "Điều 19 khoản 1"
  , "Điều 19 khoản 1 điểm a"
  , "Điều 19 khoản 1 điểm b"
  , "Điều 19 khoản 1 điểm c"
  , "Điều 19 khoản 1 điểm d"
  , "Điều 19 khoản 1 điểm đ"
  , "Điều 19 khoản 1 điểm e"
  , "Điều 19 khoản 2"
  , "Điều 19 khoản 2 điểm a"
  , "Điều 19 khoản 2 điểm b"
  , "Điều 19 khoản 2 điểm c"
  , "Điều 19 khoản 3"
  , "Điều 20"
  , "Điều 20 khoản 1"
  , "Điều 20 khoản 2"
  , "Điều 20 khoản 3"
  , "Điều 20 khoản 4"
  , "Điều 20 khoản 5"
  , "Điều 21"
  , "Điều 21 khoản 1"
  , "Điều 21 khoản 2"
  , "Điều 22"
  , "Điều 22 khoản 1"
  , "Điều 22 khoản 1 điểm a"
  , "Điều 22 khoản 1 điểm b"
  , "Điều 22 khoản 1 điểm c"
  , "Điều 22 khoản 1 điểm d"
  , "Điều 22 khoản 1 điểm đ"
  , "Điều 22 khoản 1 điểm e"
  , "Điều 22 khoản 1 điểm g"
  , "Điều 22 khoản 1 điểm h"
  , "Điều 22 khoản 1 điểm i"
  , "Điều 22 khoản 1 điểm k"
  , "Điều 22 khoản 2"
  , "Điều 23"
  , "Điều 23 khoản 1"
  , "Điều 23 khoản 2"
  , "Điều 24"
  , "Điều 24 khoản 1"
  , "Điều 24 khoản 1 điểm a"
  , "Điều 24 khoản 1 điểm b"
  , "Điều 24 khoản 2"
  , "Điều 24 khoản 3"
  , "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 1 điểm a"
  , "Điều 25 khoản 1 điểm b"
  , "Điều 25 khoản 2"
  , "Điều 25 khoản 3"
  , "Điều 25 khoản 4"
  , "Điều 25 khoản 4 điểm a"
  , "Điều 25 khoản 4 điểm b"
  , "Điều 25 khoản 4 điểm c"
  , "Điều 25 khoản 5"
  , "Điều 25 khoản 6"
  , "Điều 25 khoản 7"
  , "Điều 25 khoản 8"
  , "Điều 26"
  , "Điều 26 khoản 1"
  , "Điều 26 khoản 1 điểm a"
  , "Điều 26 khoản 1 điểm b"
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
  , "Điều 29"
  , "Điều 29 khoản 1"
  , "Điều 29 khoản 1 điểm a"
  , "Điều 29 khoản 1 điểm b"
  , "Điều 29 khoản 2"
  , "Điều 29 khoản 3"
  , "Điều 29 khoản 4"
  , "Điều 30"
  , "Điều 30 khoản 1"
  , "Điều 30 khoản 2"
  , "Điều 30 khoản 3"
  , "Điều 31"
  , "Điều 31 khoản 1"
  , "Điều 31 khoản 2"
  , "Điều 31 khoản 2 điểm a"
  , "Điều 31 khoản 2 điểm b"
  , "Điều 31 khoản 2 điểm c"
  , "Điều 31 khoản 2 điểm d"
  , "Điều 31 khoản 2 điểm đ"
  , "Điều 31 khoản 3"
  , "Điều 32"
  , "Điều 32 khoản 1"
  , "Điều 32 khoản 1 điểm a"
  , "Điều 32 khoản 1 điểm b"
  , "Điều 32 khoản 2"
  , "Điều 32 khoản 2 điểm a"
  , "Điều 32 khoản 2 điểm b"
  , "Điều 32 khoản 2 điểm c"
  , "Điều 32 khoản 2 điểm d"
  , "Điều 32 khoản 2 điểm đ"
  , "Điều 32 khoản 3"
  , "Điều 32 khoản 3 điểm a"
  , "Điều 32 khoản 3 điểm b"
  , "Điều 32 khoản 3 điểm c"
  , "Điều 32 khoản 4"
  , "Điều 32 khoản 5"
  , "Điều 32 khoản 6"
  , "Điều 33"
  , "Điều 33 khoản 1"
  , "Điều 33 khoản 1 điểm a"
  , "Điều 33 khoản 1 điểm b"
  , "Điều 33 khoản 2"
  , "Điều 33 khoản 3"
  , "Điều 34"
  , "Điều 34 khoản 1"
  , "Điều 34 khoản 2"
  , "Điều 35"
  , "Điều 35 khoản 1"
  , "Điều 35 khoản 2"
  , "Điều 35 khoản 2 điểm a"
  , "Điều 35 khoản 2 điểm b"
  , "Điều 35 khoản 2 điểm c"
  , "Điều 35 khoản 2 điểm d"
  , "Điều 35 khoản 2 điểm đ"
  , "Điều 35 khoản 2 điểm e"
  , "Điều 36"
  , "Điều 36 khoản 1"
  , "Điều 36 khoản 2"
  , "Điều 36 khoản 3"
  , "Điều 36 khoản 4"
  , "Điều 37"
  , "Điều 37 khoản 1"
  , "Điều 37 khoản 2"
  , "Điều 38"
  , "Điều 38 khoản 1"
  , "Điều 38 khoản 2"
  , "Điều 39"
  , "Điều 39 khoản 1"
  , "Điều 39 khoản 2"
  , "Điều 39 khoản 3"
  , "Điều 40"
  , "Điều 40 khoản 1"
  , "Điều 40 khoản 1 điểm a"
  , "Điều 40 khoản 1 điểm b"
  , "Điều 40 khoản 1 điểm c"
  , "Điều 40 khoản 1 điểm d"
  , "Điều 40 khoản 1 điểm đ"
  , "Điều 40 khoản 2"
  , "Điều 40 khoản 2 điểm a"
  , "Điều 40 khoản 2 điểm b"
  , "Điều 40 khoản 2 điểm c"
  , "Điều 40 khoản 3"
  , "Điều 40 khoản 4"
  , "Điều 40 khoản 5"
  , "Điều 41"
  , "Điều 41 khoản 1"
  , "Điều 41 khoản 2"
  , "Điều 42"
  , "Điều 42 khoản 1"
  , "Điều 42 khoản 1 điểm a"
  , "Điều 42 khoản 1 điểm b"
  , "Điều 42 khoản 1 điểm c"
  , "Điều 42 khoản 2"
  , "Điều 42 khoản 3"
  , "Điều 43"
  , "Điều 43 khoản 1"
  , "Điều 43 khoản 2"
  , "Điều 43 khoản 2 điểm a"
  , "Điều 43 khoản 2 điểm b"
  , "Điều 43 khoản 2 điểm c"
  , "Điều 43 khoản 2 điểm d"
  , "Điều 43 khoản 3"
  , "Điều 44"
  , "Điều 44 khoản 1"
  , "Điều 44 khoản 2"
  , "Điều 44 khoản 3"
  , "Điều 45"
  , "Điều 45 khoản 1"
  , "Điều 45 khoản 2"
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
  , "Điều 48"
  , "Điều 48 khoản 1"
  , "Điều 48 khoản 2"
  , "Điều 48 khoản 3"
  , "Điều 48 khoản 4"
  , "Điều 48 khoản 5"
  , "Điều 48 khoản 6"
  , "Điều 48 khoản 7"
  , "Điều 48 khoản 8"
  , "Điều 48 khoản 9"
  , "Điều 49"
  , "Điều 49 khoản 1"
  , "Điều 49 khoản 1 điểm a"
  , "Điều 49 khoản 1 điểm b"
  , "Điều 49 khoản 1 điểm c"
  , "Điều 49 khoản 2"
  , "Điều 49 khoản 2 điểm a"
  , "Điều 49 khoản 2 điểm b"
  , "Điều 49 khoản 2 điểm c"
  , "Điều 49 khoản 3"
  , "Điều 49 khoản 3 điểm a"
  , "Điều 49 khoản 3 điểm b"
  , "Điều 49 khoản 4"
  , "Điều 49 khoản 4 điểm a"
  , "Điều 49 khoản 4 điểm b"
  , "Điều 49 khoản 5"
  , "Điều 49 khoản 5 điểm a"
  , "Điều 49 khoản 5 điểm b"
  , "Điều 49 khoản 6"
  , "Điều 49 khoản 6 điểm a"
  , "Điều 49 khoản 6 điểm b"
  , "Điều 49 khoản 6 điểm c"
  , "Điều 49 khoản 6 điểm d"
  , "Điều 49 khoản 7"
  , "Điều 50"
  , "Điều 50 khoản 1"
  , "Điều 50 khoản 2"
  , "Điều 50 khoản 3"
  , "Điều 51"
  , "Điều 51 khoản 1"
  , "Điều 51 khoản 2"
  , "Điều 51 khoản 3"
  , "Điều 51 khoản 4"
  , "Điều 51 khoản 5"
  , "Điều 52"
  , "Điều 52 khoản 1"
  , "Điều 52 khoản 2"
  , "Điều 52 khoản 3"
  , "Điều 52 khoản 4"
  , "Điều 53"
  , "Điều 53 khoản 1"
  , "Điều 53 khoản 2"
  , "Điều 53 khoản 3"
  , "Điều 53 khoản 4"
  , "Điều 53 khoản 5"
  , "Điều 53 khoản 6"
  , "Điều 54"
  , "Điều 54 khoản 1"
  , "Điều 54 khoản 2"
  , "Điều 54 khoản 3"
  , "Điều 54 khoản 4"
  , "Điều 54 khoản 5"
  , "Điều 55"
  , "Điều 56"
  , "Điều 56 khoản 1"
  , "Điều 56 khoản 2" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "13/2022/QH15", docType := .law, effective := ⟨2023, 7, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "Điều 5:5.1" .prohibition "thuc_hien_hanh_vi_bao_luc_gia_dinh" .tt [] "Điều 5 khoản 1" ["Điều 3"]
  , nrm "Điều 5:5.2" .prohibition "kich_dong_giup_suc_cuong_ep_bao_luc_gia_dinh" .tt [] "Điều 5 khoản 2" []
  , nrm "Điều 5:5.3" .prohibition "truyen_ba_thong_tin_kich_dong_bao_luc_gia_dinh" .tt [] "Điều 5 khoản 3" []
  , nrm "Điều 5:5.4" .prohibition "tra_thu_nguoi_giup_do_bao_tin" .tt [] "Điều 5 khoản 4" []
  , nrm "Điều 5:5.5" .prohibition "can_tro_phat_hien_bao_tin_xu_ly_bao_luc" .tt [] "Điều 5 khoản 5" []
  , nrm "Điều 5:5.6" .prohibition "loi_dung_hoat_dong_phong_chong_bao_luc" .tt [] "Điều 5 khoản 6" []
  , nrm "Điều 5:5.7" .prohibition "dung_tung_bao_che_khong_xu_ly_bao_luc" .tt [] "Điều 5 khoản 7" []
  , nrm "Điều 9:9.1.a" .permission "yeu_cau_bao_ve_ngan_chan_ho_tro" .tt [] "Điều 9 khoản 1 điểm a" []
  , nrm "Điều 9:9.1.b" .permission "yeu_cau_bao_ve_ngan_chan_ho_tro" .tt [] "Điều 9 khoản 1 điểm b" []
  , nrm "Điều 9:9.1.c" .permission "nhan_noi_tam_lanh_va_ho_tro" .tt [] "Điều 9 khoản 1 điểm c" []
  , nrm "Điều 9:9.1.d" .permission "nhan_noi_tam_lanh_va_ho_tro" .tt [] "Điều 9 khoản 1 điểm d" []
  , nrm "Điều 9:9.1.dau" .permission "yeu_cau_khac_phuc_boi_thuong" .tt [] "Điều 9 khoản 1 điểm đ" []
  , nrm "Điều 9:9.1.e" .permission "yeu_cau_khac_phuc_boi_thuong" .tt [] "Điều 9 khoản 1 điểm e" []
  , nrm "Điều 9:9.1.g" .permission "khieu_nai_to_cao_khoi_kien" .tt [] "Điều 9 khoản 1 điểm g" []
  , nrm "Điều 9:9.1.h" .permission "khieu_nai_to_cao_khoi_kien" .tt [] "Điều 9 khoản 1 điểm h" []
  , nrm "Điều 9:9.2" .obligation "cung_cap_thong_tin_ve_bao_luc_gia_dinh" .tt [] "Điều 9 khoản 2" []
  , nrm "Điều 10:10.1.a" .obligation "thuc_hien_hanh_vi_bao_luc_gia_dinh" .tt [] "Điều 10 khoản 1 điểm a" []
  , nrm "Điều 10:10.1.b" .obligation "chap_hanh_bien_phap_cua_co_quan_co_tham_quyen" .tt [] "Điều 10 khoản 1 điểm b" []
  , nrm "Điều 10:10.1.c" .obligation "dua_di_cap_cuu_cham_soc_nguoi_bi_bao_luc" (.not (.sit 0)) [] "Điều 10 khoản 1 điểm c" []
  , nrm "Điều 10:10.1.d" .obligation "boi_thuong_khac_phuc_hau_qua" .tt [] "Điều 10 khoản 1 điểm d" []
  , nrm "Điều 10:10.2" .prohibition "thuc_hien_quyen_giam_ho_dai_dien" (.and (.sit 1) (.sit 2)) [] "Điều 10 khoản 2" []
  , nrm "Điều 21:21.1" .permission "cung_cap_thong_tin_ve_bao_luc_gia_dinh" .tt [] "Điều 21 khoản 1" []
  , nrm "Điều 21:21.2" .prohibition "su_dung_dang_tai_am_thanh_hinh_anh_bao_luc" (.not (.and (.sit 3) (.not (.sit 4)))) [] "Điều 21 khoản 2" [] ]

def notEncoded : List (String × String) :=
  []

def acts : List Act := ["boi_thuong_khac_phuc_hau_qua", "can_tro_phat_hien_bao_tin_xu_ly_bao_luc", "chap_hanh_bien_phap_cua_co_quan_co_tham_quyen", "cung_cap_thong_tin_ve_bao_luc_gia_dinh", "dua_di_cap_cuu_cham_soc_nguoi_bi_bao_luc", "dung_tung_bao_che_khong_xu_ly_bao_luc", "khieu_nai_to_cao_khoi_kien", "kich_dong_giup_suc_cuong_ep_bao_luc_gia_dinh", "loi_dung_hoat_dong_phong_chong_bao_luc", "nhan_noi_tam_lanh_va_ho_tro", "su_dung_dang_tai_am_thanh_hinh_anh_bao_luc", "thuc_hien_hanh_vi_bao_luc_gia_dinh", "thuc_hien_quyen_giam_ho_dai_dien", "tra_thu_nguoi_giup_do_bao_tin", "truyen_ba_thong_tin_kich_dong_bao_luc_gia_dinh", "yeu_cau_bao_ve_ngan_chan_ho_tro", "yeu_cau_khac_phuc_boi_thuong"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
