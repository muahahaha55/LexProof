import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 5, 7, 19, 29 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 5: Điều 5 khoản 1 và khoản 2 quy định về quyền (được phép) nên dùng modality: permission.
* Điều 5: Điều 5 khoản 3 quy định về nghĩa vụ (phải làm) nên dùng modality: obligation.
* Điều 5: Điều kiện cho các hành vi trong Điều 5 là 'la_cong_dan_viet_nam' hoặc 'nguoi_goc_viet_nam_chua_xac_dinh_quoc_tich'. Vì bảng thuật ngữ chỉ có 'la_cong_dan_viet_nam', nên đối với người gốc Việt Nam chưa xác định quốc tịch, ta dùng cùng id này nhưng hiểu theo ngữ cảnh của khoản 2 (hoặc giả định rằng 'la_cong_dan_viet_nam' bao hàm cả nhóm này trong hệ thống logic tổng thể, hoặc để an toàn chỉ mã hóa cho công dân Việt Nam ở khoản 1 và ghi chú cho khoản 2). Tuy nhiên, theo quy tắc 12, nếu không có id tương ứng chính xác thì phải dùng id bảng. Ở đây tôi sẽ dùng 'la_cong_dan_viet_nam' cho cả hai nhóm trong điều kiện để đảm bảo tính nhất quán với bảng thuật ngữ đã cho, coi đó là trạng thái chung của đối tượng được bảo vệ.
* Điều 5: Điều 5 khoản 4 không tạo ra hành vi mới nên đưa vào not_encoded.
* Điều 5: Các tham số mở như 'co_nhu_cau' hay 'do_tuoi' chưa xuất hiện trong văn bản Điều 5 cụ thể này (chỉ có ở Điều 19), nên không dùng trong điều kiện của Điều 5.
* Điều 7: Tiêu đề Điều 7 «Các hành vi bị nghiêm cấm» cho biết tính chất của tất cả các khoản dưới nó là lệnh cấm (prohibition) theo quy tắc 7.
* Điều 7: Tất cả các khoản trong Điều 7 đều có điều kiện áp dụng là 'true' vì chúng định nghĩa các hành vi bị cấm một cách tuyệt đối trừ khi có ngoại lệ cụ thể (không có ngoại lệ nào được nêu trong văn bản).
* Điều 19: Điều 19 khoản 1: Quy định ai 'được' cấp (công dân VN). Vì đây là điều kiện tiên quyết để thực hiện hành vi 'làm thủ tục', nên mã hóa dưới dạng 'permission' với act là 'lam_thu_tuc_cap_the_can_cuoc'.
* Điều 19: Điều 19 khoản 2: Sử dụng từ 'phải' -> 'obligation'. Điều kiện là độ tuổi >= 14.
* Điều 19: Điều 19 khoản 3: Sử dụng từ 'được' nhưng có điều kiện 'theo nhu cầu'. Trong bảng thuật ngữ, khái niệm 'nhu cầu' không có id riêng biệt. Tuy nhiên, dựa trên quy tắc 6 và 12, tôi sẽ sử dụng tham số mở 'co_quan_giu_the_xem_xet_cho_phep' (cơ quan xem xét cho phép) để đại diện cho việc 'theo nhu cầu' được phê duyệt, vì đây là khái niệm duy nhất trong bảng liên quan đến sự cho phép có điều kiện. Nếu không dùng tham số này, khoản này sẽ bị bỏ qua hoặc phải tạo atom mới vi phạm quy tắc 12.
* Điều 19: Quyết định về 'co_quan_giu_the_xem_xet_cho_phep' cho khoản 3: Từ ngữ 'theo nhu cầu' trong luật thường hàm ý một cơ quan có thẩm quyền (thường là cơ quan quản lý căn cước) phải xem xét và phê duyệt. Vì bảng thuật ngữ chỉ có tham số liên quan đến việc 'xem xét cho phép' ở Điều 29, tôi áp dụng nó vào đây để đảm bảo tính nhất quán với dữ liệu có sẵn, thay vì tạo atom mới.
* Điều 19: Không sử dụng các act khác như 'cap_thu_hoi_the_can_cuoc' hay 'giu_the_can_cuoc' vì chúng không xuất hiện trong Điều 19.
* Điều 29: Điều 29 khoản 1 và khoản 2 chỉ nêu các trường hợp (situation) mà thẻ bị thu hồi hoặc giữ, không nêu chủ thể thực hiện hay nghĩa vụ cụ thể trong chính các khoản đó. Chủ thể và nghĩa vụ được phân định chi tiết tại khoản 5.
* Điều 29: Điều 29 khoản 3 quy định về quyền 'xem xét cho phép' sử dụng thẻ của người đang bị giữ thẻ. Đây là một hành vi đặc thù nên dùng act 'cho_phep_su_dung_the_bi_giu'.
* Điều 29: Điều 29 khoản 4 quy định về việc trả lại thẻ khi hết hạn hoặc hoàn thành biện pháp. Đây là điều kiện bắt buộc để trả lại thẻ, được mã hóa là requirement với act 'tra_lai_the_can_cuoc'.
* Điều 29: Điều 29 khoản 5 phân chia thẩm quyền thu hồi và giữ thẻ cho các cơ quan khác nhau. Mỗi điểm (a, b, c) tạo ra một nghĩa vụ riêng biệt của một loại cơ quan cụ thể.
* Điều 29: Điều 29 khoản 6 quy định Chính phủ ban hành văn bản chi tiết. Đây là một nghĩa vụ hành chính chung cho Chính phủ, được mã hóa là obligation với act 'cap_thu_hoi_the_can_cuoc' (trong ngữ cảnh quản lý tổng thể) hoặc có thể hiểu là yêu cầu về việc ban hành văn bản dưới luật.
* Điều 29: Các trường hợp thu hồi và giữ thẻ tại khoản 1 và 2 được gộp chung vào atom 'truong_hop_thu_hoi' với các nhãn tương ứng để sử dụng làm điều kiện cho các norm ở khoản 5.
* Điều 29: Atom 'dang_chap_hanh_bien_phap_tam_giu_tam_giam_an_phat_tu' được dùng để xác định đối tượng là người đang bị giữ thẻ (nguồn: Điều 29 khoản 2).
* Điều 29: Atom 'het_thoi_han_giu' được dùng để xác định điều kiện trả lại thẻ (nguồn: Điều 29 khoản 4).

Glossary terms used (`data/glossary/26-2023-QH15.json`, sha256 `520533df57f3645c39ac310ede23099b977d76fc3790880b55b6e39630fc5d98`); an id shared by two articles is ONE atom:
* act yeu_cau_cap_nhat_dieu_chinh_thong_tin [proposed]: yêu cầu cơ quan quản lý căn cước cập nhật, điều chỉnh thông tin của mình (nguồn: Điều 5 khoản 1 điểm b; Điều 5 khoản 2 điểm b)
* act su_dung_the_can_cuoc [proposed]: sử dụng thẻ căn cước, căn cước điện tử, giấy chứng nhận căn cước trong giao dịch, thực hiện quyền (nguồn: Điều 5 khoản 1 điểm d; Điều 5 khoản 2 điểm d; Điều 29 khoản 3)
* act khai_thac_thong_tin_cua_minh [proposed]: khai thác thông tin của mình trong Cơ sở dữ liệu quốc gia về dân cư, Cơ sở dữ liệu căn cước (nguồn: Điều 5 khoản 1 điểm đ; Điều 5 khoản 2 điểm đ)
* act lam_thu_tuc_cap_the_can_cuoc [proposed]: làm thủ tục cấp, cấp đổi, cấp lại thẻ căn cước, giấy chứng nhận căn cước (nguồn: Điều 5 khoản 3 điểm a; Điều 7 khoản 5; Điều 19 khoản 2; Điều 19 khoản 3)
* act cung_cap_thong_tin_cua_minh [proposed]: cung cấp đầy đủ, chính xác, kịp thời thông tin, tài liệu của mình (nguồn: Điều 5 khoản 3 điểm b; Điều 5 khoản 3 điểm c)
* act xuat_trinh_the_can_cuoc [proposed]: xuất trình thẻ căn cước, căn cước điện tử, giấy chứng nhận căn cước hoặc cung cấp số định danh (nguồn: Điều 5 khoản 3 điểm d)
* act nop_the_can_cuoc [proposed]: nộp thẻ căn cước, giấy chứng nhận căn cước cho cơ quan có thẩm quyền (nguồn: Điều 5 khoản 3 điểm đ)
* atom la_cong_dan_viet_nam [proposed]: người liên quan là công dân Việt Nam (nguồn: Điều 19 khoản 1)
* act cap_thu_hoi_the_can_cuoc [proposed]: cấp, cấp đổi, cấp lại, thu hồi thẻ căn cước, giấy chứng nhận căn cước (nguồn: Điều 7 khoản 1; Điều 29 khoản 1; Điều 29 khoản 5)
* act giu_the_can_cuoc [proposed]: giữ thẻ căn cước, giấy chứng nhận căn cước của người khác (nguồn: Điều 7 khoản 2; Điều 29 khoản 2; Điều 29 khoản 5)
* act nhung_nhieu_phan_biet_doi_xu_khi_giai_quyet_thu_tuc [proposed]: nhũng nhiễu, gây phiền hà, phân biệt đối xử khi giải quyết thủ tục về căn cước (nguồn: Điều 7 khoản 3)
* act lam_sai_lech_ho_so_cung_cap_sai_thong_tin [proposed]: làm sai lệch sổ sách, hồ sơ, thông tin; không cung cấp, cung cấp không đủ, không chính xác, trái quy định thông tin về căn cước (nguồn: Điều 7 khoản 4)
* act gay_can_tro_ha_tang_co_so_du_lieu [proposed]: sản xuất, đưa vào sử dụng công cụ hoặc hành vi gây cản trở, rối loạn hạ tầng cơ sở dữ liệu, hệ thống định danh (nguồn: Điều 7 khoản 6)
* act lam_gia_chiem_doat_thue_cam_co_the_can_cuoc [proposed]: làm giả, sửa chữa thẻ; chiếm đoạt, sử dụng trái phép thẻ người khác; thuê, cho thuê, cầm cố, hủy hoại thẻ; sử dụng thẻ giả (nguồn: Điều 7 khoản 7)
* act xu_ly_du_lieu_ca_nhan_trong_csdl [proposed]: truy nhập, thay đổi, xóa, hủy, phát tán, xử lý dữ liệu cá nhân trong cơ sở dữ liệu dân cư, căn cước, hệ thống định danh (nguồn: Điều 7 khoản 8)
* act khai_thac_mua_ban_thong_tin_csdl [proposed]: khai thác, chia sẻ, mua, bán, trao đổi, chiếm đoạt, sử dụng thông tin trong cơ sở dữ liệu dân cư, căn cước (nguồn: Điều 7 khoản 9)
* atom do_tuoi [proposed]: độ tuổi của công dân (nguồn: Điều 19)
* atom co_quan_giu_the_xem_xet_cho_phep [proposed]: cơ quan giữ thẻ «xem xét cho phép» sử dụng thẻ (khái niệm mở: quyết định từng trường hợp) (nguồn: Điều 29 khoản 3)
* act tra_lai_the_can_cuoc [proposed]: trả lại thẻ căn cước đã giữ (nguồn: Điều 29 khoản 4)
* act cho_phep_su_dung_the_bi_giu [proposed]: cơ quan giữ thẻ cho phép người bị giữ thẻ sử dụng thẻ của mình (nguồn: Điều 29 khoản 3)
* atom truong_hop_thu_hoi [proposed]: trường hợp thẻ căn cước bị thu hồi (nguồn: Điều 29 khoản 1)
*   nhãn «không thuộc trường hợp nào» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 29 khoản 1». Ghi chú: phần bù: không thuộc các nhãn trên
* atom dang_chap_hanh_bien_phap_tam_giu_tam_giam_an_phat_tu [proposed]: đang chấp hành biện pháp giáo dưỡng, đưa vào cơ sở giáo dục, cai nghiện bắt buộc, hoặc bị tạm giữ, tạm giam, chấp hành án phạt tù (nguồn: Điều 29 khoản 2)
* atom het_thoi_han_giu [proposed]: đã hết thời hạn tạm giữ, tạm giam hoặc chấp hành xong án, biện pháp (nguồn: Điều 29 khoản 4)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "la_cong_dan_viet_nam", source := "Điều 19 khoản 1", domain := .bool }
  , { name := "do_tuoi", source := "Điều 19", domain := .enum [⟨"dưới 14 tuổi", "Điều 19 khoản 3"⟩, ⟨"từ đủ 14 tuổi trở lên", "Điều 19 khoản 2"⟩] }
  , { name := "truong_hop_thu_hoi", source := "Điều 29 khoản 1", domain := .enum [⟨"công dân bị tước, được thôi, bị hủy quyết định nhập quốc tịch", "Điều 29 khoản 1 điểm a"⟩, ⟨"thẻ cấp sai quy định", "Điều 29 khoản 1 điểm b"⟩, ⟨"thẻ đã tẩy xóa, sửa chữa", "Điều 29 khoản 1 điểm c"⟩, ⟨"không thuộc trường hợp nào", "Điều 29 khoản 1"⟩] }
  , { name := "dang_chap_hanh_bien_phap_tam_giu_tam_giam_an_phat_tu", source := "Điều 29 khoản 2", domain := .bool }
  , { name := "het_thoi_han_giu", source := "Điều 29 khoản 4", domain := .bool } ]

def tP : AtomTable :=
  [ { name := "co_quan_giu_the_xem_xet_cho_phep", source := "Điều 29 khoản 3", domain := .bool } ]

def rS : List ReaderSpec :=
  [ ("la_cong_dan_viet_nam", 0, 1)
  , ("do_tuoi = dưới 14 tuổi", 1, 0)
  , ("do_tuoi = từ đủ 14 tuổi trở lên", 1, 1)
  , ("truong_hop_thu_hoi = công dân bị tước, được thôi, bị hủy quyết định nhập quốc tịch", 2, 0)
  , ("truong_hop_thu_hoi = thẻ cấp sai quy định", 2, 1)
  , ("truong_hop_thu_hoi = thẻ đã tẩy xóa, sửa chữa", 2, 2)
  , ("truong_hop_thu_hoi = không thuộc trường hợp nào", 2, 3)
  , ("dang_chap_hanh_bien_phap_tam_giu_tam_giam_an_phat_tu", 3, 1)
  , ("het_thoi_han_giu", 4, 1) ]

def rP : List ReaderSpec :=
  [ ("co_quan_giu_the_xem_xet_cho_phep", 0, 1) ]

def catalog : List String :=
  [ "Điều 1"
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
  , "Điều 3 khoản 13 điểm a"
  , "Điều 3 khoản 13 điểm b"
  , "Điều 3 khoản 13 điểm c"
  , "Điều 3 khoản 13 điểm d"
  , "Điều 3 khoản 13 điểm đ"
  , "Điều 3 khoản 13 điểm e"
  , "Điều 3 khoản 14"
  , "Điều 3 khoản 15"
  , "Điều 3 khoản 16"
  , "Điều 3 khoản 17"
  , "Điều 3 khoản 18"
  , "Điều 3 khoản 19"
  , "Điều 4"
  , "Điều 4 khoản 1"
  , "Điều 4 khoản 2"
  , "Điều 4 khoản 3"
  , "Điều 4 khoản 4"
  , "Điều 5"
  , "Điều 5 khoản 1"
  , "Điều 5 khoản 1 điểm a"
  , "Điều 5 khoản 1 điểm b"
  , "Điều 5 khoản 1 điểm c"
  , "Điều 5 khoản 1 điểm d"
  , "Điều 5 khoản 1 điểm đ"
  , "Điều 5 khoản 2"
  , "Điều 5 khoản 2 điểm a"
  , "Điều 5 khoản 2 điểm b"
  , "Điều 5 khoản 2 điểm c"
  , "Điều 5 khoản 2 điểm d"
  , "Điều 5 khoản 2 điểm đ"
  , "Điều 5 khoản 3"
  , "Điều 5 khoản 3 điểm a"
  , "Điều 5 khoản 3 điểm b"
  , "Điều 5 khoản 3 điểm c"
  , "Điều 5 khoản 3 điểm d"
  , "Điều 5 khoản 3 điểm đ"
  , "Điều 5 khoản 4"
  , "Điều 6"
  , "Điều 6 khoản 1"
  , "Điều 6 khoản 2"
  , "Điều 6 khoản 3"
  , "Điều 6 khoản 4"
  , "Điều 6 khoản 5"
  , "Điều 6 khoản 6"
  , "Điều 6 khoản 7"
  , "Điều 7"
  , "Điều 7 khoản 1"
  , "Điều 7 khoản 2"
  , "Điều 7 khoản 3"
  , "Điều 7 khoản 4"
  , "Điều 7 khoản 5"
  , "Điều 7 khoản 6"
  , "Điều 7 khoản 7"
  , "Điều 7 khoản 8"
  , "Điều 7 khoản 9"
  , "Điều 8"
  , "Điều 8 khoản 1"
  , "Điều 8 khoản 2"
  , "Điều 8 khoản 3"
  , "Điều 8 khoản 4"
  , "Điều 8 khoản 5"
  , "Điều 8 khoản 6"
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
  , "Điều 10"
  , "Điều 10 khoản 1"
  , "Điều 10 khoản 2"
  , "Điều 10 khoản 3"
  , "Điều 10 khoản 4"
  , "Điều 10 khoản 5"
  , "Điều 10 khoản 5 điểm a"
  , "Điều 10 khoản 5 điểm b"
  , "Điều 10 khoản 5 điểm c"
  , "Điều 10 khoản 5 điểm d"
  , "Điều 10 khoản 5 điểm đ"
  , "Điều 10 khoản 5 điểm e"
  , "Điều 10 khoản 6"
  , "Điều 10 khoản 7"
  , "Điều 10 khoản 8"
  , "Điều 10 khoản 9"
  , "Điều 10 khoản 10"
  , "Điều 10 khoản 11"
  , "Điều 11"
  , "Điều 11 khoản 1"
  , "Điều 11 khoản 2"
  , "Điều 11 khoản 3"
  , "Điều 11 khoản 4"
  , "Điều 11 khoản 5"
  , "Điều 12"
  , "Điều 12 khoản 1"
  , "Điều 12 khoản 2"
  , "Điều 12 khoản 3"
  , "Điều 12 khoản 4"
  , "Điều 13"
  , "Điều 13 khoản 1"
  , "Điều 13 khoản 1 điểm a"
  , "Điều 13 khoản 1 điểm b"
  , "Điều 13 khoản 1 điểm c"
  , "Điều 13 khoản 2"
  , "Điều 13 khoản 2 điểm a"
  , "Điều 13 khoản 2 điểm b"
  , "Điều 13 khoản 3"
  , "Điều 13 khoản 3 điểm a"
  , "Điều 13 khoản 3 điểm b"
  , "Điều 14"
  , "Điều 14 khoản 1"
  , "Điều 14 khoản 2"
  , "Điều 14 khoản 3"
  , "Điều 14 khoản 4"
  , "Điều 14 khoản 5"
  , "Điều 15"
  , "Điều 15 khoản 1"
  , "Điều 15 khoản 2"
  , "Điều 15 khoản 3"
  , "Điều 15 khoản 4"
  , "Điều 15 khoản 5"
  , "Điều 16"
  , "Điều 16 khoản 1"
  , "Điều 16 khoản 1 điểm a"
  , "Điều 16 khoản 1 điểm b"
  , "Điều 16 khoản 1 điểm c"
  , "Điều 16 khoản 1 điểm d"
  , "Điều 16 khoản 2"
  , "Điều 16 khoản 2 điểm a"
  , "Điều 16 khoản 2 điểm b"
  , "Điều 16 khoản 3"
  , "Điều 16 khoản 3 điểm a"
  , "Điều 16 khoản 3 điểm b"
  , "Điều 16 khoản 3 điểm c"
  , "Điều 16 khoản 3 điểm d"
  , "Điều 16 khoản 4"
  , "Điều 16 khoản 5"
  , "Điều 17"
  , "Điều 17 khoản 1"
  , "Điều 17 khoản 1 điểm a"
  , "Điều 17 khoản 1 điểm b"
  , "Điều 17 khoản 1 điểm c"
  , "Điều 17 khoản 2"
  , "Điều 17 khoản 2 điểm a"
  , "Điều 17 khoản 2 điểm b"
  , "Điều 17 khoản 3"
  , "Điều 17 khoản 3 điểm a"
  , "Điều 17 khoản 3 điểm b"
  , "Điều 18"
  , "Điều 18 khoản 1"
  , "Điều 18 khoản 2"
  , "Điều 18 khoản 2 điểm a"
  , "Điều 18 khoản 2 điểm b"
  , "Điều 18 khoản 2 điểm c"
  , "Điều 18 khoản 2 điểm d"
  , "Điều 18 khoản 2 điểm đ"
  , "Điều 18 khoản 2 điểm e"
  , "Điều 18 khoản 2 điểm g"
  , "Điều 18 khoản 2 điểm h"
  , "Điều 18 khoản 2 điểm i"
  , "Điều 18 khoản 2 điểm k"
  , "Điều 18 khoản 2 điểm l"
  , "Điều 18 khoản 2 điểm m"
  , "Điều 18 khoản 2 điểm n"
  , "Điều 18 khoản 3"
  , "Điều 18 khoản 4"
  , "Điều 19"
  , "Điều 19 khoản 1"
  , "Điều 19 khoản 2"
  , "Điều 19 khoản 3"
  , "Điều 20"
  , "Điều 20 khoản 1"
  , "Điều 20 khoản 2"
  , "Điều 20 khoản 3"
  , "Điều 20 khoản 4"
  , "Điều 21"
  , "Điều 21 khoản 1"
  , "Điều 21 khoản 2"
  , "Điều 22"
  , "Điều 22 khoản 1"
  , "Điều 22 khoản 2"
  , "Điều 22 khoản 3"
  , "Điều 22 khoản 4"
  , "Điều 22 khoản 5"
  , "Điều 22 khoản 5 điểm a"
  , "Điều 22 khoản 5 điểm b"
  , "Điều 22 khoản 5 điểm c"
  , "Điều 22 khoản 5 điểm d"
  , "Điều 22 khoản 6"
  , "Điều 23"
  , "Điều 23 khoản 1"
  , "Điều 23 khoản 1 điểm a"
  , "Điều 23 khoản 1 điểm b"
  , "Điều 23 khoản 1 điểm c"
  , "Điều 23 khoản 1 điểm d"
  , "Điều 23 khoản 1 điểm đ"
  , "Điều 23 khoản 2"
  , "Điều 23 khoản 2 điểm a"
  , "Điều 23 khoản 2 điểm b"
  , "Điều 23 khoản 3"
  , "Điều 23 khoản 4"
  , "Điều 23 khoản 5"
  , "Điều 24"
  , "Điều 24 khoản 1"
  , "Điều 24 khoản 1 điểm a"
  , "Điều 24 khoản 1 điểm b"
  , "Điều 24 khoản 1 điểm c"
  , "Điều 24 khoản 1 điểm d"
  , "Điều 24 khoản 1 điểm đ"
  , "Điều 24 khoản 1 điểm e"
  , "Điều 24 khoản 1 điểm g"
  , "Điều 24 khoản 2"
  , "Điều 24 khoản 2 điểm a"
  , "Điều 24 khoản 2 điểm b"
  , "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 2"
  , "Điều 25 khoản 3"
  , "Điều 25 khoản 4"
  , "Điều 25 khoản 5"
  , "Điều 26"
  , "Điều 27"
  , "Điều 27 khoản 1"
  , "Điều 27 khoản 2"
  , "Điều 27 khoản 3"
  , "Điều 28"
  , "Điều 29"
  , "Điều 29 khoản 1"
  , "Điều 29 khoản 1 điểm a"
  , "Điều 29 khoản 1 điểm b"
  , "Điều 29 khoản 1 điểm c"
  , "Điều 29 khoản 2"
  , "Điều 29 khoản 2 điểm a"
  , "Điều 29 khoản 2 điểm b"
  , "Điều 29 khoản 3"
  , "Điều 29 khoản 4"
  , "Điều 29 khoản 5"
  , "Điều 29 khoản 5 điểm a"
  , "Điều 29 khoản 5 điểm b"
  , "Điều 29 khoản 5 điểm c"
  , "Điều 29 khoản 6"
  , "Điều 30"
  , "Điều 30 khoản 1"
  , "Điều 30 khoản 2"
  , "Điều 30 khoản 2 điểm a"
  , "Điều 30 khoản 2 điểm b"
  , "Điều 30 khoản 2 điểm c"
  , "Điều 30 khoản 2 điểm d"
  , "Điều 30 khoản 3"
  , "Điều 30 khoản 3 điểm a"
  , "Điều 30 khoản 3 điểm b"
  , "Điều 30 khoản 3 điểm c"
  , "Điều 30 khoản 3 điểm d"
  , "Điều 30 khoản 3 điểm đ"
  , "Điều 30 khoản 3 điểm e"
  , "Điều 30 khoản 3 điểm g"
  , "Điều 30 khoản 3 điểm h"
  , "Điều 30 khoản 3 điểm i"
  , "Điều 30 khoản 3 điểm k"
  , "Điều 30 khoản 3 điểm l"
  , "Điều 30 khoản 3 điểm m"
  , "Điều 30 khoản 3 điểm n"
  , "Điều 30 khoản 3 điểm o"
  , "Điều 30 khoản 3 điểm p"
  , "Điều 30 khoản 3 điểm q"
  , "Điều 30 khoản 3 điểm r"
  , "Điều 30 khoản 4"
  , "Điều 30 khoản 4 điểm a"
  , "Điều 30 khoản 4 điểm b"
  , "Điều 30 khoản 5"
  , "Điều 30 khoản 5 điểm a"
  , "Điều 30 khoản 5 điểm b"
  , "Điều 30 khoản 5 điểm c"
  , "Điều 30 khoản 6"
  , "Điều 31"
  , "Điều 31 khoản 1"
  , "Điều 31 khoản 2"
  , "Điều 31 khoản 2 điểm a"
  , "Điều 31 khoản 2 điểm b"
  , "Điều 31 khoản 3"
  , "Điều 31 khoản 4"
  , "Điều 31 khoản 5"
  , "Điều 32"
  , "Điều 32 khoản 1"
  , "Điều 32 khoản 2"
  , "Điều 32 khoản 3"
  , "Điều 33"
  , "Điều 33 khoản 1"
  , "Điều 33 khoản 2"
  , "Điều 34"
  , "Điều 34 khoản 1"
  , "Điều 34 khoản 1 điểm a"
  , "Điều 34 khoản 1 điểm b"
  , "Điều 34 khoản 1 điểm c"
  , "Điều 34 khoản 1 điểm d"
  , "Điều 34 khoản 1 điểm đ"
  , "Điều 34 khoản 2"
  , "Điều 34 khoản 2 điểm a"
  , "Điều 34 khoản 2 điểm b"
  , "Điều 34 khoản 2 điểm c"
  , "Điều 34 khoản 2 điểm d"
  , "Điều 34 khoản 3"
  , "Điều 34 khoản 4"
  , "Điều 34 khoản 5"
  , "Điều 35"
  , "Điều 35 khoản 1"
  , "Điều 35 khoản 2"
  , "Điều 36"
  , "Điều 36 khoản 1"
  , "Điều 36 khoản 2"
  , "Điều 36 khoản 3"
  , "Điều 37"
  , "Điều 37 khoản 1"
  , "Điều 37 khoản 2"
  , "Điều 37 khoản 3"
  , "Điều 38"
  , "Điều 38 khoản 1"
  , "Điều 38 khoản 2"
  , "Điều 38 khoản 3"
  , "Điều 38 khoản 3 điểm a"
  , "Điều 38 khoản 3 điểm b"
  , "Điều 38 khoản 4"
  , "Điều 39"
  , "Điều 39 khoản 1"
  , "Điều 39 khoản 1 điểm a"
  , "Điều 39 khoản 1 điểm b"
  , "Điều 39 khoản 1 điểm c"
  , "Điều 39 khoản 2"
  , "Điều 40"
  , "Điều 40 khoản 1"
  , "Điều 40 khoản 2"
  , "Điều 41"
  , "Điều 41 khoản 1"
  , "Điều 41 khoản 2"
  , "Điều 41 khoản 3"
  , "Điều 41 khoản 4"
  , "Điều 41 khoản 5"
  , "Điều 41 khoản 6"
  , "Điều 41 khoản 7"
  , "Điều 41 khoản 8"
  , "Điều 41 khoản 9"
  , "Điều 41 khoản 10"
  , "Điều 41 khoản 11"
  , "Điều 41 khoản 12"
  , "Điều 41 khoản 13"
  , "Điều 41 khoản 14"
  , "Điều 42"
  , "Điều 42 khoản 1"
  , "Điều 42 khoản 1 điểm a"
  , "Điều 42 khoản 1 điểm b"
  , "Điều 42 khoản 2"
  , "Điều 42 khoản 3"
  , "Điều 42 khoản 4"
  , "Điều 43"
  , "Điều 43 khoản 1"
  , "Điều 43 khoản 2"
  , "Điều 43 khoản 3"
  , "Điều 44"
  , "Điều 45"
  , "Điều 45 khoản 1"
  , "Điều 45 khoản 2"
  , "Điều 45 khoản 3"
  , "Điều 46"
  , "Điều 46 khoản 1"
  , "Điều 46 khoản 2"
  , "Điều 46 khoản 3"
  , "Điều 46 khoản 4" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "26/2023/QH15", docType := .law, effective := ⟨2024, 7, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "Điều 5:5.1.a" .permission "yeu_cau_cap_nhat_dieu_chinh_thong_tin" .tt [] "Điều 5 khoản 1 điểm a" []
  , nrm "Điều 5:5.1.b" .permission "yeu_cau_cap_nhat_dieu_chinh_thong_tin" .tt [] "Điều 5 khoản 1 điểm b" []
  , nrm "Điều 5:5.1.c" .permission "lam_thu_tuc_cap_the_can_cuoc" .tt [] "Điều 5 khoản 1 điểm c" []
  , nrm "Điều 5:5.1.d" .permission "su_dung_the_can_cuoc" .tt [] "Điều 5 khoản 1 điểm d" []
  , nrm "Điều 5:5.1.e" .permission "khai_thac_thong_tin_cua_minh" .tt [] "Điều 5 khoản 1 điểm đ" []
  , nrm "Điều 5:5.2.a" .permission "yeu_cau_cap_nhat_dieu_chinh_thong_tin" (.sit 0) [] "Điều 5 khoản 2 điểm a" []
  , nrm "Điều 5:5.2.b" .permission "yeu_cau_cap_nhat_dieu_chinh_thong_tin" (.sit 0) [] "Điều 5 khoản 2 điểm b" []
  , nrm "Điều 5:5.2.c" .permission "lam_thu_tuc_cap_the_can_cuoc" (.sit 0) [] "Điều 5 khoản 2 điểm c" []
  , nrm "Điều 5:5.2.d" .permission "su_dung_the_can_cuoc" (.sit 0) [] "Điều 5 khoản 2 điểm d" []
  , nrm "Điều 5:5.2.e" .permission "khai_thac_thong_tin_cua_minh" (.sit 0) [] "Điều 5 khoản 2 điểm đ" []
  , nrm "Điều 5:5.3.a" .obligation "lam_thu_tuc_cap_the_can_cuoc" (.sit 0) [] "Điều 5 khoản 3 điểm a" []
  , nrm "Điều 5:5.3.b" .obligation "cung_cap_thong_tin_cua_minh" (.sit 0) [] "Điều 5 khoản 3 điểm b" []
  , nrm "Điều 5:5.3.c" .obligation "cung_cap_thong_tin_cua_minh" (.sit 0) [] "Điều 5 khoản 3 điểm c" []
  , nrm "Điều 5:5.3.d" .obligation "xuat_trinh_the_can_cuoc" (.sit 0) [] "Điều 5 khoản 3 điểm d" []
  , nrm "Điều 5:5.3.e" .obligation "nop_the_can_cuoc" (.sit 0) [] "Điều 5 khoản 3 điểm đ" []
  , nrm "Điều 7:7.1" .prohibition "cap_thu_hoi_the_can_cuoc" .tt [] "Điều 7 khoản 1" []
  , nrm "Điều 7:7.2" .prohibition "giu_the_can_cuoc" .tt [] "Điều 7 khoản 2" []
  , nrm "Điều 7:7.3" .prohibition "nhung_nhieu_phan_biet_doi_xu_khi_giai_quyet_thu_tuc" .tt [] "Điều 7 khoản 3" []
  , nrm "Điều 7:7.4" .prohibition "lam_sai_lech_ho_so_cung_cap_sai_thong_tin" .tt [] "Điều 7 khoản 4" []
  , nrm "Điều 7:7.5" .prohibition "lam_thu_tuc_cap_the_can_cuoc" .tt [] "Điều 7 khoản 5" ["Điều 19 khoản 2"]
  , nrm "Điều 7:7.6" .prohibition "gay_can_tro_ha_tang_co_so_du_lieu" .tt [] "Điều 7 khoản 6" []
  , nrm "Điều 7:7.7" .prohibition "lam_gia_chiem_doat_thue_cam_co_the_can_cuoc" .tt [] "Điều 7 khoản 7" []
  , nrm "Điều 7:7.8" .prohibition "xu_ly_du_lieu_ca_nhan_trong_csdl" .tt [] "Điều 7 khoản 8" []
  , nrm "Điều 7:7.9" .prohibition "khai_thac_mua_ban_thong_tin_csdl" .tt [] "Điều 7 khoản 9" []
  , nrm "Điều 19:19.1" .permission "lam_thu_tuc_cap_the_can_cuoc" (.and (.sit 0) (.not (.sit 1))) [] "Điều 19 khoản 1" []
  , nrm "Điều 19:19.2" .obligation "lam_thu_tuc_cap_the_can_cuoc" (.sit 2) [] "Điều 19 khoản 2" []
  , nrm "Điều 19:19.3" .permission "lam_thu_tuc_cap_the_can_cuoc" (.and (.sit 1) (.param 0)) [] "Điều 19 khoản 3" []
  , nrm "Điều 29:29.3" .permission "cho_phep_su_dung_the_bi_giu" (.and (.sit 7) (.param 0)) [] "Điều 29 khoản 3" ["Điều 29 khoản 2"]
  , nrm "Điều 29:29.4" .prohibition "tra_lai_the_can_cuoc" (.not (.and (.sit 7) (.not (.sit 8)))) [] "Điều 29 khoản 4" ["Điều 29 khoản 2"]
  , nrm "Điều 29:29.5.a" .obligation "cap_thu_hoi_the_can_cuoc" (.sit 3) [] "Điều 29 khoản 5 điểm a" ["Điều 29 khoản 1"]
  , nrm "Điều 29:29.5.b" .obligation "cap_thu_hoi_the_can_cuoc" (.sit 4) [] "Điều 29 khoản 5 điểm b" ["Điều 29 khoản 1"]
  , nrm "Điều 29:29.5.c" .obligation "giu_the_can_cuoc" (.sit 5) [] "Điều 29 khoản 5 điểm c" ["Điều 29 khoản 2"]
  , nrm "Điều 29:29.6" .obligation "cap_thu_hoi_the_can_cuoc" (.sit 3) [] "Điều 29 khoản 6" ["Điều 29 khoản 2"] ]

def notEncoded : List (String × String) :=
  [ ("Điều 5 khoản 4", "Khoản này quy định về chủ thể thực hiện quyền và nghĩa vụ (người mất năng lực, người dưới 14 tuổi) chứ không tạo ra một hành vi mới hay điều kiện pháp lý cụ thể để mã hóa thành norm. Đây là quy tắc chung về đại diện được áp dụng cho toàn bộ Điều 5, nên không cần tách riêng làm một mục trong danh sách norms của Điều này mà sẽ được xử lý ở cấp độ cao hơn hoặc bỏ qua nếu chỉ xét nội dung khoản.")
  , ("Điều 19", "Tiêu đề điều chỉ định phạm vi (ai được cấp), không chứa mệnh lệnh cụ thể; các mệnh lệnh nằm ở các khoản. Không có quy tắc nào cho phép mã hóa tiêu đề làm một norm riêng biệt nếu nó không chứa hành động hay điều kiện.")
  , ("Điều 29 khoản 1", "Khoản này liệt kê các trường hợp thu hồi thẻ (a, b, c) nhưng không nêu nghĩa vụ cụ thể của ai thực hiện hành vi thu hồi trong chính khoản này. Hành vi thu hồi được mã hóa ở Điều 29 khoản 5 dựa trên thẩm quyền quy định tại đây. Do đó, khoản 1 chỉ đóng vai trò định nghĩa điều kiện áp dụng cho các hành động ở khoản 5 và không tạo ra một norm riêng biệt với modality là obligation/prohibition trực tiếp trong văn bản này.")
  , ("Điều 29 khoản 2", "Khoản này liệt kê các trường hợp giữ thẻ (a, b) nhưng không nêu nghĩa vụ cụ thể của ai thực hiện hành vi giữ thẻ trong chính khoản này. Hành vi giữ thẻ được mã hóa ở Điều 29 khoản 5 dựa trên thẩm quyền quy định tại đây. Do đó, khoản 2 chỉ đóng vai trò định nghĩa điều kiện áp dụng cho các hành động ở khoản 5 và không tạo ra một norm riêng biệt với modality là obligation/prohibition trực tiếp trong văn bản này.") ]

def acts : List Act := ["cap_thu_hoi_the_can_cuoc", "cho_phep_su_dung_the_bi_giu", "cung_cap_thong_tin_cua_minh", "gay_can_tro_ha_tang_co_so_du_lieu", "giu_the_can_cuoc", "khai_thac_mua_ban_thong_tin_csdl", "khai_thac_thong_tin_cua_minh", "lam_gia_chiem_doat_thue_cam_co_the_can_cuoc", "lam_sai_lech_ho_so_cung_cap_sai_thong_tin", "lam_thu_tuc_cap_the_can_cuoc", "nhung_nhieu_phan_biet_doi_xu_khi_giai_quyet_thu_tuc", "nop_the_can_cuoc", "su_dung_the_can_cuoc", "tra_lai_the_can_cuoc", "xu_ly_du_lieu_ca_nhan_trong_csdl", "xuat_trinh_the_can_cuoc", "yeu_cau_cap_nhat_dieu_chinh_thong_tin"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
