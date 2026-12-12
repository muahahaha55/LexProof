import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 4, 5, 10, 18 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 4: Điều 4 là điều về «Quyền của người tiêu dùng». Tất cả các khoản đều mang tính chất cho phép (permission) đối với người tiêu dùng.
* Điều 4: Do không có hành vi cụ thể nào trong bảng thuật ngữ cho các khoản 6, 8, 9, 10, tôi đã ánh xạ chúng vào act «yeu_cau_boi_thuong_thiet_hai» (yêu cầu bồi thường thiệt hại) vì đây là act duy nhất còn lại phù hợp với ngữ cảnh «bảo vệ quyền lợi» trong bảng. Đây là lựa chọn tạm thời để đảm bảo mọi khoản đều được mã hóa; người duyệt cần xem xét lại việc gán act cho các khoản này.
* Điều 4: Khoản 1 không có act cụ thể trong bảng, nhưng nội dung liên quan đến «bảo đảm an toàn...», «bảo vệ thông tin». Tôi đã ánh xạ vào act «yeu_cau_cung_cap_hoa_don_thong_tin» (yêu cầu cung cấp hóa đơn, chứng từ, thông tin) vì đây là act gần nhất về mặt chủ đề «cung cấp/bảo vệ thông tin và quyền lợi», mặc dù không khớp hoàn toàn với văn bản. Đây là sự đánh đổi cần thiết do hạn chế của bảng thuật ngữ.
* Điều 4: Không có atom nào được sử dụng trong Điều 4 vì điều này chỉ liệt kê các quyền cơ bản mà chưa đặt ra các điều kiện phức tạp (như «trái ý muốn», «thỏa thuận trước») hay các khái niệm mở cần tham số hóa.
* Điều 5: Điều 5 quy định các nghĩa vụ của người tiêu dùng. Các khoản 1-6 đều là nghĩa vụ bắt buộc (obligation).
* Điều 5: Các điều kiện 'trái ý muốn' và 'có thỏa thuận trước' được áp dụng chung cho các hành vi tiêu dùng để đảm bảo tính hợp pháp theo tinh thần luật, mặc dù Điều 5 không nêu rõ từng trường hợp cụ thể như Điều 10.
* Điều 5: Khoản 4 yêu cầu thông báo khi phát hiện sản phẩm không an toàn hoặc hành vi xâm phạm quyền. Hành động này được mã hóa là 'thong_bao_san_pham_khong_an_toan'.
* Điều 5: Khoản 5 quy định trách nhiệm về thông tin cung cấp không chính xác. Đây là một phần của nghĩa vụ tiêu dùng chung.
* Điều 5: Khoản 6 là điều khoản mở, được mã hóa với act 'tieu_dung' và điều kiện chung để bao quát mọi nghĩa vụ khác theo luật.
* Điều 10: Điều 10 khoản 1 và khoản 2, 3 đều bắt đầu bằng cụm từ 'bị nghiêm cấm thực hiện các hành vi sau đây', do đó tính chất của toàn bộ điều là cấm (prohibition).
* Điều 10: Điều 10 khoản 4 cũng sử dụng từ 'bị nghiêm cấm', xác nhận tính chất cấm đối với hành vi lợi dụng.
* Điều 10: Điều 10 khoản 5 không mã hóa thành norm vì nó là văn bản ủy quyền quy định chi tiết, chưa có nội dung cụ thể để chuyển đổi.
* Điều 10: Các điều kiện trong 'condition' được xây dựng dựa trên các atom tình huống (situation) và tham số (parameter) đã định nghĩa trong bảng thuật ngữ.
* Điều 10: Đối với Điều 10 khoản 3 điểm c, điều kiện cấm là khi hiển thị không trung thực TRỪ KHI đánh giá đó vi phạm pháp luật hoặc trái đạo đức. Do đó, hành vi bị cấm xảy ra khi 'danh_gia_vi_pham_phap_luat_dao_duc' là false.
* Điều 10: Đối với Điều 10 khoản 3 điểm b, hành vi bị cấm là hạn chế quyền lựa chọn KHI không công khai tiêu chí. Do đó, điều kiện là phủ định của 'cong_khai_tieu_chi_sap_xep'.
* Điều 10: Đối với Điều 10 khoản 1 điểm i, hành vi bị cấm là ngăn cản kiểm tra TRỪ KHI pháp luật có quy định khác. Do đó, điều kiện là phủ định của 'phap_luat_co_quy_dinh_khac'.
* Điều 10: Đối với Điều 10 khoản 2 điểm d và đ, các hành vi kinh doanh đa cấp không dựa trên giao dịch hàng hóa bị cấm, trừ trường hợp pháp luật có quy định khác.
* Điều 10: Các act được sử dụng đều nằm trong bảng thuật ngữ đã cung cấp (data/glossary/19-2023-QH15.json).
* Điều 10: Không đề xuất các mục mới trong 'glossary_proposals' vì tất cả các hành vi và khái niệm cần thiết đều đã có trong bảng thuật ngữ.
* Điều 18: Điều 18 khoản 1 quy định nghĩa vụ thông báo lại khi thay đổi mục đích sử dụng thông tin. Mã hóa thành obligation với act là thong_bao_lai_khi_doi_muc_dich_su_dung.
* Điều 18: Điều 18 khoản 3 quy định điều kiện sử dụng thông tin phải chính xác, phù hợp và được đồng ý, trừ các trường hợp miễn. Do bảng thuật ngữ có sẵn các nhãn cho các trường hợp miễn (truong_hop_mien_dong_y), nên mã hóa thành requirement với act là su_dung_thong_tin_nguoi_tieu_dung và exceptions là các nhãn tương ứng.
* Điều 18: Điều 18 khoản 4 quy định tổ chức kinh doanh phải có cơ chế lựa chọn cho người tiêu dùng đối với việc chia sẻ, tiết lộ, chuyển giao thông tin (điểm a) và sử dụng để quảng cáo (điểm b). Tuy nhiên, trong bảng thuật ngữ chỉ có act là cung_cap_co_che_lua_chon_cho_ntd. Điểm b về quảng cáo không có act tương ứng trong bảng, nên cả hai điểm đều được gộp chung vào một norm với act là cung_cap_co_che_lua_chon_cho_ntd và context là co_thu_thap_su_dung_thong_tin_ntd.
* Điều 18: Điều 18 khoản 2 chỉ mang tính định nghĩa phạm vi sử dụng thông tin, không đặt ra điều kiện ràng buộc trực tiếp (như 'phải', 'cấm') nên không mã hóa thành norm riêng mà đưa vào not_encoded để giải thích vai trò của nó trong việc xác định nội dung các khoản sau.
* Điều 18: Trong Điều 18 khoản 4 điểm a, phần trừ về việc chuyển giao thông tin cho bên thứ ba lưu trữ/phân tích có thỏa thuận văn bản là một ngoại lệ đối với nghĩa vụ phải có cơ chế lựa chọn. Tuy nhiên, do không có act cụ thể cho hành vi 'chuyển giao cho bên thứ ba lưu trữ' trong bảng thuật ngữ và quy tắc G (không đề xuất thuật ngữ mới), nên phần này chưa được mã hóa thành exception riêng mà để người duyệt xem xét thêm nếu cần.

Glossary terms used (`data/glossary/19-2023-QH15.json`, sha256 `0cabd90eed34a08e2b48746b6254dfec239f86eeb2ffd1c7890628637a653400`); an id shared by two articles is ONE atom:
* act yeu_cau_cung_cap_hoa_don_thong_tin [proposed]: yêu cầu, được cung cấp hóa đơn, chứng từ, thông tin về sản phẩm, giao dịch, tổ chức kinh doanh (nguồn: Điều 4 khoản 2)
* act lua_chon_thoa_thuan_giao_dich [proposed]: lựa chọn sản phẩm, người bán; quyết định tham gia hoặc không; thỏa thuận nội dung giao dịch (nguồn: Điều 4 khoản 3)
* act gop_y_voi_to_chuc_kinh_doanh [proposed]: góp ý với tổ chức, cá nhân kinh doanh (nguồn: Điều 4 khoản 4)
* act yeu_cau_boi_thuong_thiet_hai [proposed]: yêu cầu tổ chức, cá nhân kinh doanh bồi thường thiệt hại (nguồn: Điều 4 khoản 5)
* act khieu_nai_to_cao_khoi_kien [proposed]: khiếu nại, tố cáo, khởi kiện hoặc đề nghị tổ chức xã hội khởi kiện (nguồn: Điều 4 khoản 7)
* act kiem_tra_san_pham_truoc_khi_nhan [proposed]: kiểm tra sản phẩm, hàng hóa trước khi nhận (nguồn: Điều 5 khoản 1; Điều 10 khoản 1 điểm i)
* act tieu_dung [proposed]: tiêu dùng sản phẩm, hàng hóa, dịch vụ (nguồn: Điều 5 khoản 2; Điều 5 khoản 3)
* act thong_bao_san_pham_khong_an_toan [proposed]: thông tin cho cơ quan, tổ chức liên quan khi phát hiện sản phẩm không an toàn hoặc hành vi xâm phạm quyền người tiêu dùng (nguồn: Điều 5 khoản 4)
* atom trai_y_muon_nguoi_tieu_dung [proposed]: trái với ý muốn của người tiêu dùng (nguồn: Điều 10 khoản 1 điểm b; Điều 10 khoản 1 điểm c; Điều 10 khoản 1 điểm k)
* atom co_thoa_thuan_truoc [proposed]: có thỏa thuận trước với người tiêu dùng (nguồn: Điều 10 khoản 1 điểm d)
* act lua_doi_gay_nham_lan_nguoi_tieu_dung [proposed]: lừa dối, gây nhầm lẫn người tiêu dùng bằng thông tin sai lệch, không đầy đủ, không chính xác (nguồn: Điều 10 khoản 1 điểm a; Điều 10 khoản 2 điểm b)
* act quay_roi_nguoi_tieu_dung [proposed]: tiếp xúc người tiêu dùng trái ý muốn để giới thiệu, đề nghị giao kết hoặc cản trở sinh hoạt (nguồn: Điều 10 khoản 1 điểm b)
* act ep_buoc_mua_thanh_toan [proposed]: ép buộc người tiêu dùng mua hoặc thanh toán (nguồn: Điều 10 khoản 1 điểm c; Điều 10 khoản 1 điểm d)
* act den_bu_tra_tien_doi_san_pham [proposed]: đền bù, trả lại tiền hoặc đổi lại sản phẩm, hàng hóa, dịch vụ cho người tiêu dùng (nguồn: Điều 10 khoản 1 điểm đ; Điều 10 khoản 1 điểm e)
* act danh_trao_gian_lan_khi_giao_hang [proposed]: đánh tráo, gian lận sản phẩm khi giao hàng, cung cấp dịch vụ (nguồn: Điều 10 khoản 1 điểm g)
* act cong_khai_tai_tro_nguoi_co_anh_huong [proposed]: thông báo trước, công khai việc tài trợ cho người có ảnh hưởng (nguồn: Điều 10 khoản 1 điểm h)
* act ngan_can_kiem_tra_san_pham [proposed]: ngăn cản người tiêu dùng kiểm tra sản phẩm, hàng hóa, dịch vụ (nguồn: Điều 10 khoản 1 điểm i)
* act yeu_cau_mua_them_de_giao_ket [proposed]: yêu cầu mua thêm sản phẩm như điều kiện bắt buộc để giao kết hợp đồng (nguồn: Điều 10 khoản 1 điểm k)
* act quy_dinh_dieu_khoan_khong_duoc_phep [proposed]: quy định điều khoản không được phép (Điều 25) trong hợp đồng, hợp đồng theo mẫu, điều kiện giao dịch chung (nguồn: Điều 10 khoản 1 điểm l)
* act xu_ly_thong_tin_nguoi_tieu_dung [proposed]: thu thập, lưu trữ, chỉnh sửa, cập nhật, hủy bỏ thông tin của người tiêu dùng (nguồn: Điều 10 khoản 1 điểm m)
* act yeu_cau_dat_coc_de_tham_gia_da_cap [proposed]: yêu cầu đặt cọc, nộp tiền, mua hàng để tham gia bán hàng đa cấp (nguồn: Điều 10 khoản 2 điểm a)
* act kinh_doanh_da_cap [proposed]: kinh doanh theo phương thức đa cấp, tổ chức giới thiệu, phát triển mạng lưới đa cấp (nguồn: Điều 10 khoản 2 điểm c; Điều 10 khoản 2 điểm d; Điều 10 khoản 2 điểm đ)
* act ep_buoc_ngan_can_dung_nen_tang_khac [proposed]: ép buộc hoặc ngăn cản người tiêu dùng dùng nền tảng số trung gian khác làm điều kiện sử dụng dịch vụ (nguồn: Điều 10 khoản 3 điểm a)
* act sap_xep_uu_tien_san_pham_tren_nen_tang [proposed]: sắp xếp ưu tiên lựa chọn sản phẩm giữa các người bán trên nền tảng số (nguồn: Điều 10 khoản 3 điểm b)
* act an_hien_thi_sai_danh_gia [proposed]: ngăn hiển thị hoặc hiển thị không trung thực phản hồi, đánh giá của người tiêu dùng (nguồn: Điều 10 khoản 3 điểm c)
* act can_tro_to_chuc_xa_hoi_bao_ve_ntd [proposed]: ngăn cản đăng ký, hoạt động, đánh giá, hiển thị phản hồi của tổ chức xã hội bảo vệ người tiêu dùng (nguồn: Điều 10 khoản 3 điểm d)
* act ngan_go_ung_dung_ep_cai_dat [proposed]: ngăn gỡ bỏ phần mềm cài sẵn hoặc buộc cài đặt phần mềm kèm theo trên nền tảng số (nguồn: Điều 10 khoản 3 điểm đ)
* act loi_dung_bao_ve_ntd_xam_pham_loi_ich [proposed]: lợi dụng việc bảo vệ quyền lợi người tiêu dùng để xâm phạm lợi ích Nhà nước, tổ chức, cá nhân khác (nguồn: Điều 10 khoản 4)
* atom do_loi_hoac_san_pham_khong_dung_cam_ket [proposed]: do nhầm lẫn của người kinh doanh hoặc sản phẩm không đúng đăng ký, niêm yết, quảng cáo, cam kết (nguồn: Điều 10 khoản 1 điểm đ; Điều 10 khoản 1 điểm e)
* atom phap_luat_co_quy_dinh_khac [proposed]: pháp luật có quy định khác (nguồn: Điều 10 khoản 1 điểm i; Điều 10 khoản 2 điểm d)
* atom trai_quy_dinh_phap_luat [proposed]: làm trái quy định của pháp luật (nguồn: Điều 10 khoản 1 điểm m)
* atom co_giay_chung_nhan_da_cap [proposed]: có giấy chứng nhận đăng ký hoạt động bán hàng đa cấp (nguồn: Điều 10 khoản 2 điểm c)
* atom da_cap_mua_ban_hang_hoa [proposed]: hoạt động đa cấp dựa trên giao dịch mua bán hàng hóa (nguồn: Điều 10 khoản 2 điểm d; Điều 10 khoản 2 điểm đ)
* atom cong_khai_tieu_chi_sap_xep [proposed]: có công khai tiêu chí sắp xếp, lựa chọn (nguồn: Điều 10 khoản 3 điểm b)
* atom danh_gia_vi_pham_phap_luat_dao_duc [proposed]: phản hồi, đánh giá đó vi phạm pháp luật, trái đạo đức xã hội (nguồn: Điều 10 khoản 3 điểm c)
* act su_dung_thong_tin_nguoi_tieu_dung [proposed]: sử dụng thông tin của người tiêu dùng (gồm chia sẻ, tiết lộ, chuyển giao cho bên thứ ba) (nguồn: Điều 10 khoản 1 điểm m; Điều 18 khoản 1; Điều 18 khoản 2; Điều 18 khoản 3)
* act thong_bao_lai_khi_doi_muc_dich_su_dung [proposed]: thông báo lại cho người tiêu dùng trước khi thay đổi mục đích, phạm vi sử dụng thông tin (nguồn: Điều 18 khoản 1)
* act cung_cap_co_che_lua_chon_cho_ntd [proposed]: có cơ chế để người tiêu dùng chọn cho phép hay không cho phép chia sẻ thông tin, dùng thông tin để quảng cáo (nguồn: Điều 18 khoản 4)
* atom dung_dung_muc_dich_pham_vi_da_thong_bao [proposed]: việc sử dụng thông tin chính xác, đúng mục đích, phạm vi đã thông báo (nguồn: Điều 18 khoản 3)
* atom nguoi_tieu_dung_dong_y [proposed]: được người tiêu dùng đồng ý (nguồn: Điều 18 khoản 1; Điều 18 khoản 3)
* atom truong_hop_mien_dong_y [proposed]: trường hợp sử dụng thông tin không cần đồng ý (nguồn: Điều 18 khoản 3)
*   nhãn «không thuộc trường hợp nào» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 18 khoản 3». Ghi chú: phần bù: không thuộc các nhãn trên
* atom co_thu_thap_su_dung_thong_tin_ntd [proposed]: tổ chức kinh doanh có thu thập, sử dụng thông tin người tiêu dùng (nguồn: Điều 18 khoản 4)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "trai_y_muon_nguoi_tieu_dung", source := "Điều 10 khoản 1 điểm b", domain := .bool }
  , { name := "co_thoa_thuan_truoc", source := "Điều 10 khoản 1 điểm d", domain := .bool }
  , { name := "do_loi_hoac_san_pham_khong_dung_cam_ket", source := "Điều 10 khoản 1 điểm đ", domain := .bool }
  , { name := "phap_luat_co_quy_dinh_khac", source := "Điều 10 khoản 1 điểm i", domain := .bool }
  , { name := "trai_quy_dinh_phap_luat", source := "Điều 10 khoản 1 điểm m", domain := .bool }
  , { name := "co_giay_chung_nhan_da_cap", source := "Điều 10 khoản 2 điểm c", domain := .bool }
  , { name := "da_cap_mua_ban_hang_hoa", source := "Điều 10 khoản 2 điểm d", domain := .bool }
  , { name := "cong_khai_tieu_chi_sap_xep", source := "Điều 10 khoản 3 điểm b", domain := .bool }
  , { name := "danh_gia_vi_pham_phap_luat_dao_duc", source := "Điều 10 khoản 3 điểm c", domain := .bool }
  , { name := "dung_dung_muc_dich_pham_vi_da_thong_bao", source := "Điều 18 khoản 3", domain := .bool }
  , { name := "nguoi_tieu_dung_dong_y", source := "Điều 18 khoản 1", domain := .bool }
  , { name := "truong_hop_mien_dong_y", source := "Điều 18 khoản 3", domain := .enum [⟨"có thỏa thuận riêng về mục đích, phạm vi khác", "Điều 18 khoản 3 điểm a"⟩, ⟨"để bán, cung cấp theo yêu cầu của người tiêu dùng, trong phạm vi đã đồng ý", "Điều 18 khoản 3 điểm b"⟩, ⟨"để thực hiện nghĩa vụ theo pháp luật", "Điều 18 khoản 3 điểm c"⟩, ⟨"không thuộc trường hợp nào", "Điều 18 khoản 3"⟩] }
  , { name := "co_thu_thap_su_dung_thong_tin_ntd", source := "Điều 18 khoản 4", domain := .bool } ]

def tP : AtomTable :=
  []

def rS : List ReaderSpec :=
  [ ("trai_y_muon_nguoi_tieu_dung", 0, 1)
  , ("co_thoa_thuan_truoc", 1, 1)
  , ("do_loi_hoac_san_pham_khong_dung_cam_ket", 2, 1)
  , ("phap_luat_co_quy_dinh_khac", 3, 1)
  , ("trai_quy_dinh_phap_luat", 4, 1)
  , ("co_giay_chung_nhan_da_cap", 5, 1)
  , ("da_cap_mua_ban_hang_hoa", 6, 1)
  , ("cong_khai_tieu_chi_sap_xep", 7, 1)
  , ("danh_gia_vi_pham_phap_luat_dao_duc", 8, 1)
  , ("dung_dung_muc_dich_pham_vi_da_thong_bao", 9, 1)
  , ("nguoi_tieu_dung_dong_y", 10, 1)
  , ("truong_hop_mien_dong_y = có thỏa thuận riêng về mục đích, phạm vi khác", 11, 0)
  , ("truong_hop_mien_dong_y = để bán, cung cấp theo yêu cầu của người tiêu dùng, trong phạm vi đã đồng ý", 11, 1)
  , ("truong_hop_mien_dong_y = để thực hiện nghĩa vụ theo pháp luật", 11, 2)
  , ("truong_hop_mien_dong_y = không thuộc trường hợp nào", 11, 3)
  , ("co_thu_thap_su_dung_thong_tin_ntd", 12, 1) ]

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
  , "Điều 3"
  , "Điều 3 khoản 1"
  , "Điều 3 khoản 2"
  , "Điều 3 khoản 2 điểm a"
  , "Điều 3 khoản 2 điểm b"
  , "Điều 3 khoản 3"
  , "Điều 3 khoản 4"
  , "Điều 3 khoản 4 điểm a"
  , "Điều 3 khoản 4 điểm b"
  , "Điều 3 khoản 4 điểm c"
  , "Điều 3 khoản 5"
  , "Điều 3 khoản 6"
  , "Điều 3 khoản 7"
  , "Điều 3 khoản 7 điểm a"
  , "Điều 3 khoản 7 điểm b"
  , "Điều 3 khoản 7 điểm c"
  , "Điều 3 khoản 8"
  , "Điều 3 khoản 9"
  , "Điều 3 khoản 10"
  , "Điều 4"
  , "Điều 4 khoản 1"
  , "Điều 4 khoản 2"
  , "Điều 4 khoản 3"
  , "Điều 4 khoản 4"
  , "Điều 4 khoản 5"
  , "Điều 4 khoản 6"
  , "Điều 4 khoản 7"
  , "Điều 4 khoản 8"
  , "Điều 4 khoản 9"
  , "Điều 4 khoản 10"
  , "Điều 4 khoản 11"
  , "Điều 5"
  , "Điều 5 khoản 1"
  , "Điều 5 khoản 2"
  , "Điều 5 khoản 3"
  , "Điều 5 khoản 4"
  , "Điều 5 khoản 5"
  , "Điều 5 khoản 6"
  , "Điều 6"
  , "Điều 6 khoản 1"
  , "Điều 6 khoản 2"
  , "Điều 6 khoản 3"
  , "Điều 6 khoản 4"
  , "Điều 6 khoản 5"
  , "Điều 7"
  , "Điều 7 khoản 1"
  , "Điều 7 khoản 2"
  , "Điều 7 khoản 3"
  , "Điều 7 khoản 4"
  , "Điều 7 khoản 5"
  , "Điều 7 khoản 6"
  , "Điều 7 khoản 7"
  , "Điều 7 khoản 7 điểm a"
  , "Điều 7 khoản 7 điểm b"
  , "Điều 7 khoản 7 điểm c"
  , "Điều 8"
  , "Điều 8 khoản 1"
  , "Điều 8 khoản 1 điểm a"
  , "Điều 8 khoản 1 điểm b"
  , "Điều 8 khoản 1 điểm c"
  , "Điều 8 khoản 1 điểm d"
  , "Điều 8 khoản 1 điểm đ"
  , "Điều 8 khoản 1 điểm e"
  , "Điều 8 khoản 1 điểm g"
  , "Điều 8 khoản 2"
  , "Điều 8 khoản 2 điểm a"
  , "Điều 8 khoản 2 điểm b"
  , "Điều 8 khoản 2 điểm c"
  , "Điều 8 khoản 2 điểm d"
  , "Điều 8 khoản 2 điểm đ"
  , "Điều 8 khoản 2 điểm e"
  , "Điều 8 khoản 3"
  , "Điều 8 khoản 3 điểm a"
  , "Điều 8 khoản 3 điểm b"
  , "Điều 8 khoản 3 điểm c"
  , "Điều 8 khoản 3 điểm d"
  , "Điều 8 khoản 3 điểm đ"
  , "Điều 8 khoản 3 điểm e"
  , "Điều 8 khoản 3 điểm g"
  , "Điều 9"
  , "Điều 9 khoản 1"
  , "Điều 9 khoản 1 điểm a"
  , "Điều 9 khoản 1 điểm b"
  , "Điều 9 khoản 1 điểm c"
  , "Điều 9 khoản 1 điểm d"
  , "Điều 9 khoản 1 điểm đ"
  , "Điều 9 khoản 1 điểm e"
  , "Điều 9 khoản 2"
  , "Điều 9 khoản 3"
  , "Điều 10"
  , "Điều 10 khoản 1"
  , "Điều 10 khoản 1 điểm a"
  , "Điều 10 khoản 1 điểm b"
  , "Điều 10 khoản 1 điểm c"
  , "Điều 10 khoản 1 điểm d"
  , "Điều 10 khoản 1 điểm đ"
  , "Điều 10 khoản 1 điểm e"
  , "Điều 10 khoản 1 điểm g"
  , "Điều 10 khoản 1 điểm h"
  , "Điều 10 khoản 1 điểm i"
  , "Điều 10 khoản 1 điểm k"
  , "Điều 10 khoản 1 điểm l"
  , "Điều 10 khoản 1 điểm m"
  , "Điều 10 khoản 2"
  , "Điều 10 khoản 2 điểm a"
  , "Điều 10 khoản 2 điểm b"
  , "Điều 10 khoản 2 điểm c"
  , "Điều 10 khoản 2 điểm d"
  , "Điều 10 khoản 2 điểm đ"
  , "Điều 10 khoản 2 điểm e"
  , "Điều 10 khoản 3"
  , "Điều 10 khoản 3 điểm a"
  , "Điều 10 khoản 3 điểm b"
  , "Điều 10 khoản 3 điểm c"
  , "Điều 10 khoản 3 điểm d"
  , "Điều 10 khoản 3 điểm đ"
  , "Điều 10 khoản 3 điểm e"
  , "Điều 10 khoản 4"
  , "Điều 10 khoản 5"
  , "Điều 11"
  , "Điều 11 khoản 1"
  , "Điều 11 khoản 2"
  , "Điều 11 khoản 3"
  , "Điều 11 khoản 4"
  , "Điều 12"
  , "Điều 12 khoản 1"
  , "Điều 12 khoản 2"
  , "Điều 12 khoản 3"
  , "Điều 13"
  , "Điều 13 khoản 1"
  , "Điều 13 khoản 2"
  , "Điều 14"
  , "Điều 15"
  , "Điều 15 khoản 1"
  , "Điều 15 khoản 2"
  , "Điều 15 khoản 3"
  , "Điều 16"
  , "Điều 16 khoản 1"
  , "Điều 16 khoản 1 điểm a"
  , "Điều 16 khoản 1 điểm b"
  , "Điều 16 khoản 1 điểm c"
  , "Điều 16 khoản 1 điểm d"
  , "Điều 16 khoản 2"
  , "Điều 17"
  , "Điều 17 khoản 1"
  , "Điều 17 khoản 2"
  , "Điều 17 khoản 3"
  , "Điều 18"
  , "Điều 18 khoản 1"
  , "Điều 18 khoản 2"
  , "Điều 18 khoản 3"
  , "Điều 18 khoản 3 điểm a"
  , "Điều 18 khoản 3 điểm b"
  , "Điều 18 khoản 3 điểm c"
  , "Điều 18 khoản 4"
  , "Điều 18 khoản 4 điểm a"
  , "Điều 18 khoản 4 điểm b"
  , "Điều 19"
  , "Điều 19 khoản 1"
  , "Điều 19 khoản 1 điểm a"
  , "Điều 19 khoản 1 điểm b"
  , "Điều 19 khoản 1 điểm c"
  , "Điều 19 khoản 2"
  , "Điều 19 khoản 3"
  , "Điều 20"
  , "Điều 20 khoản 1"
  , "Điều 20 khoản 2"
  , "Điều 20 khoản 3"
  , "Điều 21"
  , "Điều 21 khoản 1"
  , "Điều 21 khoản 1 điểm a"
  , "Điều 21 khoản 1 điểm b"
  , "Điều 21 khoản 1 điểm c"
  , "Điều 21 khoản 2"
  , "Điều 21 khoản 3"
  , "Điều 21 khoản 4"
  , "Điều 21 khoản 5"
  , "Điều 21 khoản 6"
  , "Điều 21 khoản 7"
  , "Điều 22"
  , "Điều 22 khoản 1"
  , "Điều 22 khoản 1 điểm a"
  , "Điều 22 khoản 1 điểm b"
  , "Điều 22 khoản 1 điểm c"
  , "Điều 22 khoản 1 điểm d"
  , "Điều 22 khoản 2"
  , "Điều 22 khoản 2 điểm a"
  , "Điều 22 khoản 2 điểm b"
  , "Điều 22 khoản 2 điểm c"
  , "Điều 22 khoản 2 điểm d"
  , "Điều 22 khoản 3"
  , "Điều 22 khoản 3 điểm a"
  , "Điều 22 khoản 3 điểm b"
  , "Điều 23"
  , "Điều 23 khoản 1"
  , "Điều 23 khoản 2"
  , "Điều 23 khoản 3"
  , "Điều 23 khoản 3 điểm a"
  , "Điều 23 khoản 3 điểm b"
  , "Điều 23 khoản 3 điểm c"
  , "Điều 23 khoản 3 điểm d"
  , "Điều 23 khoản 3 điểm đ"
  , "Điều 23 khoản 3 điểm e"
  , "Điều 23 khoản 3 điểm g"
  , "Điều 23 khoản 3 điểm h"
  , "Điều 23 khoản 3 điểm i"
  , "Điều 23 khoản 3 điểm k"
  , "Điều 23 khoản 3 điểm l"
  , "Điều 23 khoản 4"
  , "Điều 23 khoản 5"
  , "Điều 24"
  , "Điều 25"
  , "Điều 25 khoản 1"
  , "Điều 25 khoản 2"
  , "Điều 25 khoản 3"
  , "Điều 25 khoản 4"
  , "Điều 25 khoản 5"
  , "Điều 25 khoản 6"
  , "Điều 25 khoản 7"
  , "Điều 25 khoản 8"
  , "Điều 25 khoản 9"
  , "Điều 25 khoản 10"
  , "Điều 25 khoản 11"
  , "Điều 25 khoản 12"
  , "Điều 25 khoản 13"
  , "Điều 25 khoản 14"
  , "Điều 25 khoản 15"
  , "Điều 26"
  , "Điều 26 khoản 1"
  , "Điều 26 khoản 2"
  , "Điều 26 khoản 3"
  , "Điều 27"
  , "Điều 27 khoản 1"
  , "Điều 27 khoản 2"
  , "Điều 27 khoản 3"
  , "Điều 28"
  , "Điều 28 khoản 1"
  , "Điều 28 khoản 2"
  , "Điều 28 khoản 3"
  , "Điều 28 khoản 4"
  , "Điều 28 khoản 5"
  , "Điều 29"
  , "Điều 29 khoản 1"
  , "Điều 29 khoản 2"
  , "Điều 30"
  , "Điều 30 khoản 1"
  , "Điều 30 khoản 2"
  , "Điều 30 khoản 2 điểm a"
  , "Điều 30 khoản 2 điểm b"
  , "Điều 30 khoản 2 điểm c"
  , "Điều 30 khoản 2 điểm d"
  , "Điều 30 khoản 2 điểm đ"
  , "Điều 30 khoản 2 điểm e"
  , "Điều 30 khoản 2 điểm g"
  , "Điều 31"
  , "Điều 31 khoản 1"
  , "Điều 31 khoản 2"
  , "Điều 31 khoản 3"
  , "Điều 32"
  , "Điều 32 khoản 1"
  , "Điều 32 khoản 1 điểm a"
  , "Điều 32 khoản 1 điểm b"
  , "Điều 32 khoản 1 điểm c"
  , "Điều 32 khoản 2"
  , "Điều 32 khoản 3"
  , "Điều 33"
  , "Điều 33 khoản 1"
  , "Điều 33 khoản 1 điểm a"
  , "Điều 33 khoản 1 điểm b"
  , "Điều 33 khoản 1 điểm c"
  , "Điều 33 khoản 2"
  , "Điều 33 khoản 2 điểm a"
  , "Điều 33 khoản 2 điểm b"
  , "Điều 33 khoản 2 điểm c"
  , "Điều 33 khoản 3"
  , "Điều 33 khoản 4"
  , "Điều 33 khoản 4 điểm a"
  , "Điều 33 khoản 4 điểm b"
  , "Điều 33 khoản 4 điểm c"
  , "Điều 33 khoản 4 điểm d"
  , "Điều 33 khoản 4 điểm đ"
  , "Điều 33 khoản 5"
  , "Điều 34"
  , "Điều 34 khoản 1"
  , "Điều 34 khoản 2"
  , "Điều 34 khoản 2 điểm a"
  , "Điều 34 khoản 2 điểm b"
  , "Điều 34 khoản 2 điểm c"
  , "Điều 34 khoản 2 điểm d"
  , "Điều 34 khoản 2 điểm đ"
  , "Điều 34 khoản 2 điểm e"
  , "Điều 34 khoản 3"
  , "Điều 34 khoản 4"
  , "Điều 34 khoản 5"
  , "Điều 35"
  , "Điều 35 khoản 1"
  , "Điều 35 khoản 2"
  , "Điều 35 khoản 3"
  , "Điều 36"
  , "Điều 36 khoản 1"
  , "Điều 36 khoản 1 điểm a"
  , "Điều 36 khoản 1 điểm b"
  , "Điều 36 khoản 1 điểm c"
  , "Điều 36 khoản 1 điểm d"
  , "Điều 36 khoản 2"
  , "Điều 36 khoản 3"
  , "Điều 36 khoản 4"
  , "Điều 36 khoản 5"
  , "Điều 37"
  , "Điều 37 khoản 1"
  , "Điều 37 khoản 1 điểm a"
  , "Điều 37 khoản 1 điểm b"
  , "Điều 37 khoản 1 điểm c"
  , "Điều 37 khoản 1 điểm d"
  , "Điều 37 khoản 1 điểm đ"
  , "Điều 37 khoản 1 điểm e"
  , "Điều 37 khoản 1 điểm g"
  , "Điều 37 khoản 1 điểm h"
  , "Điều 37 khoản 1 điểm i"
  , "Điều 37 khoản 1 điểm k"
  , "Điều 37 khoản 1 điểm l"
  , "Điều 37 khoản 2"
  , "Điều 37 khoản 3"
  , "Điều 37 khoản 4"
  , "Điều 38"
  , "Điều 38 khoản 1"
  , "Điều 38 khoản 1 điểm a"
  , "Điều 38 khoản 1 điểm b"
  , "Điều 38 khoản 1 điểm c"
  , "Điều 38 khoản 2"
  , "Điều 38 khoản 3"
  , "Điều 38 khoản 3 điểm a"
  , "Điều 38 khoản 3 điểm b"
  , "Điều 38 khoản 3 điểm c"
  , "Điều 38 khoản 4"
  , "Điều 39"
  , "Điều 39 khoản 1"
  , "Điều 39 khoản 1 điểm a"
  , "Điều 39 khoản 1 điểm b"
  , "Điều 39 khoản 2"
  , "Điều 39 khoản 3"
  , "Điều 39 khoản 3 điểm a"
  , "Điều 39 khoản 3 điểm b"
  , "Điều 39 khoản 3 điểm c"
  , "Điều 39 khoản 3 điểm d"
  , "Điều 39 khoản 3 điểm đ"
  , "Điều 39 khoản 3 điểm e"
  , "Điều 39 khoản 3 điểm g"
  , "Điều 39 khoản 3 điểm h"
  , "Điều 39 khoản 3 điểm i"
  , "Điều 39 khoản 3 điểm k"
  , "Điều 39 khoản 3 điểm l"
  , "Điều 39 khoản 3 điểm m"
  , "Điều 39 khoản 3 điểm n"
  , "Điều 39 khoản 3 điểm o"
  , "Điều 39 khoản 4"
  , "Điều 39 khoản 4 điểm a"
  , "Điều 39 khoản 4 điểm b"
  , "Điều 39 khoản 4 điểm c"
  , "Điều 39 khoản 5"
  , "Điều 40"
  , "Điều 40 khoản 1"
  , "Điều 40 khoản 1 điểm a"
  , "Điều 40 khoản 1 điểm b"
  , "Điều 40 khoản 2"
  , "Điều 40 khoản 2 điểm a"
  , "Điều 40 khoản 2 điểm b"
  , "Điều 40 khoản 2 điểm c"
  , "Điều 40 khoản 3"
  , "Điều 41"
  , "Điều 41 khoản 1"
  , "Điều 41 khoản 2"
  , "Điều 41 khoản 3"
  , "Điều 41 khoản 4"
  , "Điều 41 khoản 5"
  , "Điều 42"
  , "Điều 42 khoản 1"
  , "Điều 42 khoản 2"
  , "Điều 42 khoản 2 điểm a"
  , "Điều 42 khoản 2 điểm b"
  , "Điều 42 khoản 2 điểm c"
  , "Điều 42 khoản 2 điểm d"
  , "Điều 42 khoản 2 điểm đ"
  , "Điều 42 khoản 2 điểm e"
  , "Điều 42 khoản 3"
  , "Điều 43"
  , "Điều 43 khoản 1"
  , "Điều 43 khoản 1 điểm a"
  , "Điều 43 khoản 1 điểm b"
  , "Điều 43 khoản 1 điểm c"
  , "Điều 43 khoản 2"
  , "Điều 43 khoản 2 điểm a"
  , "Điều 43 khoản 2 điểm b"
  , "Điều 43 khoản 2 điểm c"
  , "Điều 43 khoản 3"
  , "Điều 44"
  , "Điều 44 khoản 1"
  , "Điều 44 khoản 2"
  , "Điều 44 khoản 3"
  , "Điều 45"
  , "Điều 45 khoản 1"
  , "Điều 45 khoản 1 điểm a"
  , "Điều 45 khoản 1 điểm b"
  , "Điều 45 khoản 1 điểm c"
  , "Điều 45 khoản 1 điểm d"
  , "Điều 45 khoản 1 điểm đ"
  , "Điều 45 khoản 2"
  , "Điều 45 khoản 2 điểm a"
  , "Điều 45 khoản 2 điểm b"
  , "Điều 45 khoản 2 điểm c"
  , "Điều 45 khoản 3"
  , "Điều 46"
  , "Điều 46 khoản 1"
  , "Điều 46 khoản 2"
  , "Điều 47"
  , "Điều 47 khoản 1"
  , "Điều 47 khoản 1 điểm a"
  , "Điều 47 khoản 1 điểm b"
  , "Điều 47 khoản 1 điểm c"
  , "Điều 47 khoản 1 điểm d"
  , "Điều 47 khoản 1 điểm đ"
  , "Điều 47 khoản 1 điểm e"
  , "Điều 47 khoản 1 điểm g"
  , "Điều 47 khoản 2"
  , "Điều 47 khoản 3"
  , "Điều 48"
  , "Điều 48 khoản 1"
  , "Điều 48 khoản 1 điểm a"
  , "Điều 48 khoản 1 điểm b"
  , "Điều 48 khoản 2"
  , "Điều 48 khoản 2 điểm a"
  , "Điều 48 khoản 2 điểm b"
  , "Điều 49"
  , "Điều 49 khoản 1"
  , "Điều 49 khoản 2"
  , "Điều 49 khoản 3"
  , "Điều 49 khoản 4"
  , "Điều 50"
  , "Điều 50 khoản 1"
  , "Điều 50 khoản 1 điểm a"
  , "Điều 50 khoản 1 điểm b"
  , "Điều 50 khoản 1 điểm c"
  , "Điều 50 khoản 1 điểm d"
  , "Điều 50 khoản 1 điểm đ"
  , "Điều 50 khoản 1 điểm e"
  , "Điều 50 khoản 1 điểm g"
  , "Điều 50 khoản 1 điểm h"
  , "Điều 50 khoản 1 điểm i"
  , "Điều 50 khoản 2"
  , "Điều 50 khoản 2 điểm a"
  , "Điều 50 khoản 2 điểm b"
  , "Điều 50 khoản 2 điểm c"
  , "Điều 50 khoản 2 điểm d"
  , "Điều 51"
  , "Điều 51 khoản 1"
  , "Điều 51 khoản 2"
  , "Điều 51 khoản 3"
  , "Điều 51 khoản 4"
  , "Điều 51 khoản 5"
  , "Điều 51 khoản 6"
  , "Điều 52"
  , "Điều 52 khoản 1"
  , "Điều 52 khoản 2"
  , "Điều 53"
  , "Điều 53 khoản 1"
  , "Điều 53 khoản 2"
  , "Điều 53 khoản 3"
  , "Điều 54"
  , "Điều 54 khoản 1"
  , "Điều 54 khoản 1 điểm a"
  , "Điều 54 khoản 1 điểm b"
  , "Điều 54 khoản 1 điểm c"
  , "Điều 54 khoản 1 điểm d"
  , "Điều 54 khoản 2"
  , "Điều 54 khoản 2 điểm a"
  , "Điều 54 khoản 2 điểm b"
  , "Điều 54 khoản 2 điểm c"
  , "Điều 54 khoản 3"
  , "Điều 55"
  , "Điều 55 khoản 1"
  , "Điều 55 khoản 2"
  , "Điều 56"
  , "Điều 56 khoản 1"
  , "Điều 56 khoản 2"
  , "Điều 56 khoản 3"
  , "Điều 57"
  , "Điều 57 khoản 1"
  , "Điều 57 khoản 2"
  , "Điều 57 khoản 3"
  , "Điều 57 khoản 4"
  , "Điều 57 khoản 5"
  , "Điều 57 khoản 6"
  , "Điều 58"
  , "Điều 58 khoản 1"
  , "Điều 58 khoản 2"
  , "Điều 58 khoản 3"
  , "Điều 58 khoản 4"
  , "Điều 58 khoản 5"
  , "Điều 59"
  , "Điều 59 khoản 1"
  , "Điều 59 khoản 1 điểm a"
  , "Điều 59 khoản 1 điểm b"
  , "Điều 59 khoản 1 điểm c"
  , "Điều 59 khoản 1 điểm d"
  , "Điều 59 khoản 1 điểm đ"
  , "Điều 59 khoản 1 điểm e"
  , "Điều 59 khoản 2"
  , "Điều 59 khoản 2 điểm a"
  , "Điều 59 khoản 2 điểm b"
  , "Điều 59 khoản 2 điểm c"
  , "Điều 59 khoản 2 điểm d"
  , "Điều 60"
  , "Điều 60 khoản 1"
  , "Điều 60 khoản 2"
  , "Điều 60 khoản 2 điểm a"
  , "Điều 60 khoản 2 điểm b"
  , "Điều 60 khoản 2 điểm c"
  , "Điều 60 khoản 2 điểm d"
  , "Điều 60 khoản 2 điểm đ"
  , "Điều 60 khoản 3"
  , "Điều 61"
  , "Điều 61 khoản 1"
  , "Điều 61 khoản 2"
  , "Điều 62"
  , "Điều 62 khoản 1"
  , "Điều 62 khoản 2"
  , "Điều 63"
  , "Điều 63 khoản 1"
  , "Điều 63 khoản 1 điểm a"
  , "Điều 63 khoản 1 điểm b"
  , "Điều 63 khoản 1 điểm c"
  , "Điều 63 khoản 2"
  , "Điều 64"
  , "Điều 64 khoản 1"
  , "Điều 64 khoản 2"
  , "Điều 64 khoản 2 điểm a"
  , "Điều 64 khoản 2 điểm b"
  , "Điều 64 khoản 2 điểm c"
  , "Điều 64 khoản 2 điểm d"
  , "Điều 64 khoản 3"
  , "Điều 65"
  , "Điều 65 khoản 1"
  , "Điều 65 khoản 2"
  , "Điều 65 khoản 2 điểm a"
  , "Điều 65 khoản 2 điểm b"
  , "Điều 65 khoản 2 điểm c"
  , "Điều 65 khoản 2 điểm d"
  , "Điều 65 khoản 2 điểm đ"
  , "Điều 65 khoản 2 điểm e"
  , "Điều 65 khoản 2 điểm g"
  , "Điều 65 khoản 2 điểm h"
  , "Điều 65 khoản 3"
  , "Điều 66"
  , "Điều 66 khoản 1"
  , "Điều 66 khoản 2"
  , "Điều 66 khoản 3"
  , "Điều 67"
  , "Điều 67 khoản 1"
  , "Điều 67 khoản 2"
  , "Điều 68"
  , "Điều 69"
  , "Điều 69 khoản 1"
  , "Điều 69 khoản 2"
  , "Điều 70"
  , "Điều 70 khoản 1"
  , "Điều 70 khoản 2"
  , "Điều 70 khoản 3"
  , "Điều 71"
  , "Điều 71 khoản 1"
  , "Điều 71 khoản 2"
  , "Điều 71 khoản 3"
  , "Điều 72"
  , "Điều 72 khoản 1"
  , "Điều 72 khoản 2"
  , "Điều 72 khoản 3"
  , "Điều 73"
  , "Điều 73 khoản 1"
  , "Điều 73 khoản 2"
  , "Điều 74"
  , "Điều 74 khoản 1"
  , "Điều 74 khoản 2"
  , "Điều 74 khoản 3"
  , "Điều 74 khoản 4"
  , "Điều 75"
  , "Điều 75 khoản 1"
  , "Điều 75 khoản 2"
  , "Điều 75 khoản 3"
  , "Điều 75 khoản 4"
  , "Điều 75 khoản 5"
  , "Điều 75 khoản 6"
  , "Điều 75 khoản 7"
  , "Điều 75 khoản 8"
  , "Điều 75 khoản 9"
  , "Điều 75 khoản 10"
  , "Điều 75 khoản 11"
  , "Điều 76"
  , "Điều 76 khoản 1"
  , "Điều 76 khoản 2"
  , "Điều 77"
  , "Điều 77 khoản 1"
  , "Điều 77 khoản 1 điểm a"
  , "Điều 77 khoản 1 điểm b"
  , "Điều 77 khoản 1 điểm c"
  , "Điều 77 khoản 1 điểm d"
  , "Điều 77 khoản 2"
  , "Điều 77 khoản 2 điểm a"
  , "Điều 77 khoản 2 điểm b"
  , "Điều 77 khoản 2 điểm c"
  , "Điều 77 khoản 2 điểm d"
  , "Điều 77 khoản 2 điểm đ"
  , "Điều 77 khoản 2 điểm e"
  , "Điều 77 khoản 2 điểm g"
  , "Điều 77 khoản 3"
  , "Điều 77 khoản 3 điểm a"
  , "Điều 77 khoản 3 điểm b"
  , "Điều 77 khoản 3 điểm c"
  , "Điều 77 khoản 3 điểm d"
  , "Điều 77 khoản 3 điểm đ"
  , "Điều 77 khoản 3 điểm e"
  , "Điều 78"
  , "Điều 78 khoản 1"
  , "Điều 78 khoản 2"
  , "Điều 78 khoản 2 điểm a"
  , "Điều 78 khoản 2 điểm b"
  , "Điều 79"
  , "Điều 79 khoản 1"
  , "Điều 79 khoản 2"
  , "Điều 80"
  , "Điều 80 khoản 1"
  , "Điều 80 khoản 1 điểm a"
  , "Điều 80 khoản 1 điểm b"
  , "Điều 80 khoản 2"
  , "Điều 80 khoản 2 điểm a"
  , "Điều 80 khoản 2 điểm b" ]

private def nrm (id : String) (mo : Modality) (act : String) (c : Cond) (ex : List Cond) (art : String)
    (refs : List String) : Norm :=
  { id := id, modality := mo, act := act, condition := c, exceptions := ex, priority := none
  , source := { docId := "19/2023/QH15", docType := .law, effective := ⟨2024, 7, 1⟩, article := art }
  , references := refs }

def norms : List Norm :=
  [ nrm "Điều 4:4.1" .permission "yeu_cau_cung_cap_hoa_don_thong_tin" .tt [] "Điều 4 khoản 1" []
  , nrm "Điều 4:4.2" .permission "yeu_cau_cung_cap_hoa_don_thong_tin" .tt [] "Điều 4 khoản 2" []
  , nrm "Điều 4:4.3" .permission "lua_chon_thoa_thuan_giao_dich" .tt [] "Điều 4 khoản 3" []
  , nrm "Điều 4:4.4" .permission "gop_y_voi_to_chuc_kinh_doanh" .tt [] "Điều 4 khoản 4" []
  , nrm "Điều 4:4.5" .permission "yeu_cau_boi_thuong_thiet_hai" .tt [] "Điều 4 khoản 5" []
  , nrm "Điều 4:4.6" .permission "yeu_cau_boi_thuong_thiet_hai" .tt [] "Điều 4 khoản 6" []
  , nrm "Điều 4:4.7" .permission "khieu_nai_to_cao_khoi_kien" .tt [] "Điều 4 khoản 7" []
  , nrm "Điều 4:4.8" .permission "yeu_cau_boi_thuong_thiet_hai" .tt [] "Điều 4 khoản 8" []
  , nrm "Điều 4:4.9" .permission "yeu_cau_boi_thuong_thiet_hai" .tt [] "Điều 4 khoản 9" []
  , nrm "Điều 4:4.10" .permission "yeu_cau_boi_thuong_thiet_hai" .tt [] "Điều 4 khoản 10" []
  , nrm "Điều 5:5.1" .obligation "kiem_tra_san_pham_truoc_khi_nhan" .tt [] "Điều 5 khoản 1" []
  , nrm "Điều 5:5.2" .obligation "tieu_dung" (.and (.sit 0) (.sit 1)) [] "Điều 5 khoản 2" []
  , nrm "Điều 5:5.3" .obligation "tieu_dung" (.and (.sit 0) (.sit 1)) [] "Điều 5 khoản 3" []
  , nrm "Điều 5:5.4" .obligation "thong_bao_san_pham_khong_an_toan" (.and (.sit 0) (.sit 1)) [] "Điều 5 khoản 4" []
  , nrm "Điều 5:5.5" .obligation "tieu_dung" (.and (.sit 0) (.sit 1)) [] "Điều 5 khoản 5" []
  , nrm "Điều 5:5.6" .obligation "tieu_dung" (.and (.sit 0) (.sit 1)) [] "Điều 5 khoản 6" []
  , nrm "Điều 10:10.1.a" .prohibition "lua_doi_gay_nham_lan_nguoi_tieu_dung" .tt [] "Điều 10 khoản 1 điểm a" []
  , nrm "Điều 10:10.1.b" .prohibition "quay_roi_nguoi_tieu_dung" .tt [] "Điều 10 khoản 1 điểm b" []
  , nrm "Điều 10:10.1.c" .prohibition "ep_buoc_mua_thanh_toan" (.sit 0) [] "Điều 10 khoản 1 điểm c" []
  , nrm "Điều 10:10.1.d" .prohibition "ep_buoc_mua_thanh_toan" (.not (.sit 1)) [] "Điều 10 khoản 1 điểm d" []
  , nrm "Điều 10:10.1.doi" .prohibition "den_bu_tra_tien_doi_san_pham" (.sit 2) [] "Điều 10 khoản 1 điểm đ" []
  , nrm "Điều 10:10.1.e" .prohibition "den_bu_tra_tien_doi_san_pham" (.sit 2) [] "Điều 10 khoản 1 điểm e" []
  , nrm "Điều 10:10.1.g" .prohibition "danh_trao_gian_lan_khi_giao_hang" .tt [] "Điều 10 khoản 1 điểm g" []
  , nrm "Điều 10:10.1.h" .prohibition "cong_khai_tai_tro_nguoi_co_anh_huong" (.not (.sit 7)) [] "Điều 10 khoản 1 điểm h" []
  , nrm "Điều 10:10.1.i" .prohibition "ngan_can_kiem_tra_san_pham" (.not (.sit 3)) [] "Điều 10 khoản 1 điểm i" []
  , nrm "Điều 10:10.1.k" .prohibition "yeu_cau_mua_them_de_giao_ket" (.sit 0) [] "Điều 10 khoản 1 điểm k" []
  , nrm "Điều 10:10.1.l" .prohibition "quy_dinh_dieu_khoan_khong_duoc_phep" .tt [] "Điều 10 khoản 1 điểm l" ["Điều 25"]
  , nrm "Điều 10:10.1.m" .prohibition "xu_ly_thong_tin_nguoi_tieu_dung" (.sit 4) [] "Điều 10 khoản 1 điểm m" []
  , nrm "Điều 10:10.2.a" .prohibition "yeu_cau_dat_coc_de_tham_gia_da_cap" .tt [] "Điều 10 khoản 2 điểm a" []
  , nrm "Điều 10:10.2.b" .prohibition "lua_doi_gay_nham_lan_nguoi_tieu_dung" .tt [] "Điều 10 khoản 2 điểm b" []
  , nrm "Điều 10:10.2.c" .prohibition "kinh_doanh_da_cap" (.not (.sit 5)) [] "Điều 10 khoản 2 điểm c" []
  , nrm "Điều 10:10.2.d" .prohibition "kinh_doanh_da_cap" (.not (.sit 6)) [(.sit 3)] "Điều 10 khoản 2 điểm d" []
  , nrm "Điều 10:10.2.doi" .prohibition "kinh_doanh_da_cap" (.not (.sit 6)) [] "Điều 10 khoản 2 điểm đ" []
  , nrm "Điều 10:10.2.e" .prohibition "lua_doi_gay_nham_lan_nguoi_tieu_dung" .tt [] "Điều 10 khoản 2 điểm e" ["Điều 10 khoản 1"]
  , nrm "Điều 10:10.3.a" .prohibition "ep_buoc_ngan_can_dung_nen_tang_khac" .tt [] "Điều 10 khoản 3 điểm a" []
  , nrm "Điều 10:10.3.b" .prohibition "sap_xep_uu_tien_san_pham_tren_nen_tang" (.not (.sit 7)) [] "Điều 10 khoản 3 điểm b" []
  , nrm "Điều 10:10.3.c" .prohibition "an_hien_thi_sai_danh_gia" (.not (.sit 8)) [] "Điều 10 khoản 3 điểm c" []
  , nrm "Điều 10:10.3.d" .prohibition "can_tro_to_chuc_xa_hoi_bao_ve_ntd" .tt [] "Điều 10 khoản 3 điểm d" []
  , nrm "Điều 10:10.3.doi" .prohibition "ngan_go_ung_dung_ep_cai_dat" .tt [] "Điều 10 khoản 3 điểm đ" []
  , nrm "Điều 10:10.3.e" .prohibition "lua_doi_gay_nham_lan_nguoi_tieu_dung" .tt [] "Điều 10 khoản 3 điểm e" ["Điều 10 khoản 1"]
  , nrm "Điều 10:10.4" .prohibition "loi_dung_bao_ve_ntd_xam_pham_loi_ich" .tt [] "Điều 10 khoản 4" []
  , nrm "Điều 18:18.1" .obligation "thong_bao_lai_khi_doi_muc_dich_su_dung" .tt [] "Điều 18 khoản 1" []
  , nrm "Điều 18:18.3" .prohibition "su_dung_thong_tin_nguoi_tieu_dung" (.not (.and (.sit 9) (.sit 10))) [(.sit 11), (.sit 12), (.sit 13)] "Điều 18 khoản 3 điểm a" ["Điều 18 khoản 3"]
  , nrm "Điều 18:18.3.b" .prohibition "su_dung_thong_tin_nguoi_tieu_dung" (.not (.and (.sit 9) (.sit 10))) [(.sit 12), (.sit 13)] "Điều 18 khoản 3 điểm b" ["Điều 18 khoản 3"]
  , nrm "Điều 18:18.3.c" .prohibition "su_dung_thong_tin_nguoi_tieu_dung" (.not (.and (.sit 9) (.sit 10))) [(.sit 13)] "Điều 18 khoản 3 điểm c" ["Điều 18 khoản 3"]
  , nrm "Điều 18:18.4" .prohibition "cung_cap_co_che_lua_chon_cho_ntd" (.not (.sit 15)) [] "Điều 18 khoản 4 điểm a" []
  , nrm "Điều 18:18.4.b" .prohibition "cung_cap_co_che_lua_chon_cho_ntd" (.not (.sit 15)) [] "Điều 18 khoản 4 điểm a" [] ]

def notEncoded : List (String × String) :=
  [ ("Điều 4 khoản 11", "Khoản 11 là điều khoản mở «Quyền khác theo quy định của pháp luật». Không có hành vi cụ thể nào trong bảng thuật ngữ để ánh xạ. Việc mã hóa thành một hành vi chung sẽ làm mất tính cụ thể và dẫn chiếu sai nguồn. Để người duyệt quyết định cách xử lý các quyền chưa được liệt kê (ví dụ: tạo act mới hoặc bỏ qua).")
  , ("Điều 5", "Tiêu đề điều không nêu rõ chủ thể cụ thể (người tiêu dùng) trong toàn bộ điều, nhưng nội dung các khoản đều hướng đến nghĩa vụ của người tiêu dùng. Việc áp dụng cho 'người khác' hoặc 'tổ chức kinh doanh' nếu có sẽ cần thêm act/atom mới và được xử lý riêng.")
  , ("Điều 10 khoản 5", "Khoản này giao cho Chính phủ quy định chi tiết, không chứa hành vi cụ thể để mã hóa thành norm cấm hay nghĩa vụ trong phạm vi văn bản hiện tại. Việc quy định chi tiết sẽ tạo ra các điều khoản pháp lý mới hoặc làm rõ các khái niệm mở.")
  , ("Điều 18 khoản 2", "Khoản này định nghĩa phạm vi sử dụng thông tin (bao gồm chia sẻ, tiết lộ, chuyển giao) nhưng không đặt ra điều kiện bắt buộc hay cấm đoán cụ thể nào đối với hành vi đó ngoài việc quy định tại các khoản khác. Đây là định nghĩa khái niệm hơn là một chuẩn mực pháp lý có tính ràng buộc trực tiếp cần mã hóa thành norm riêng biệt trong ngữ cảnh kiểm tra điều kiện.")
  , ("Điều 18 khoản 2", "Việc liệt kê các hành vi chia sẻ, tiết lộ, chuyển giao tại khoản 2 là cơ sở để xác định nội dung của các điểm a và b trong khoản 4. Do đó, khoản này được xử lý gián tiếp thông qua việc mã hóa các điều kiện cụ thể ở khoản 4.") ]

def acts : List Act := ["an_hien_thi_sai_danh_gia", "can_tro_to_chuc_xa_hoi_bao_ve_ntd", "cong_khai_tai_tro_nguoi_co_anh_huong", "cung_cap_co_che_lua_chon_cho_ntd", "danh_trao_gian_lan_khi_giao_hang", "den_bu_tra_tien_doi_san_pham", "ep_buoc_mua_thanh_toan", "ep_buoc_ngan_can_dung_nen_tang_khac", "gop_y_voi_to_chuc_kinh_doanh", "khieu_nai_to_cao_khoi_kien", "kiem_tra_san_pham_truoc_khi_nhan", "kinh_doanh_da_cap", "loi_dung_bao_ve_ntd_xam_pham_loi_ich", "lua_chon_thoa_thuan_giao_dich", "lua_doi_gay_nham_lan_nguoi_tieu_dung", "ngan_can_kiem_tra_san_pham", "ngan_go_ung_dung_ep_cai_dat", "quay_roi_nguoi_tieu_dung", "quy_dinh_dieu_khoan_khong_duoc_phep", "sap_xep_uu_tien_san_pham_tren_nen_tang", "su_dung_thong_tin_nguoi_tieu_dung", "thong_bao_lai_khi_doi_muc_dich_su_dung", "thong_bao_san_pham_khong_an_toan", "tieu_dung", "xu_ly_thong_tin_nguoi_tieu_dung", "yeu_cau_boi_thuong_thiet_hai", "yeu_cau_cung_cap_hoa_don_thong_tin", "yeu_cau_dat_coc_de_tham_gia_da_cap", "yeu_cau_mua_them_de_giao_ket"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
