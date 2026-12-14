import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 5, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 32, 33, 34 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 5: Điều 5 khoản 9 có cấu trúc liệt kê hai hành vi (khuyến mại rượu độ cồn cao và dùng rượu độ cồn cao làm quà) trong cùng một câu. Để mã hóa chính xác, tôi đã tách thành hai mục norms (5.9.i và 5.9.ii) với cùng điều kiện nhưng act khác nhau, dựa trên logic của bảng thuật ngữ.
* Điều 5: Điều 5 khoản 12 liệt kê nhiều hành vi (kinh doanh, tàng trữ, vận chuyển) đối với các loại rượu bia bất hợp pháp. Tôi đã tách thành ba mục norms riêng biệt cho từng hành vi (kinh_doanh, tang_tru, van_chuyen) và một mục riêng cho nhập lậu, tất cả đều chia sẻ cùng điều kiện 'hoặc' về chất lượng/nguồn gốc.
* Điều 5: Điều 5 khoản 13 là điều khoản mở ('các hành vi... khác'). Tôi đã mã hóa nó với act kinh_doanh_ruou_bia và điều kiện là rượu không rõ nguồn gốc để minh họa cách xử lý điều khoản chung, nhưng thực tế các hành vi khác sẽ được thêm vào nếu có trong bảng thuật ngữ hoặc đề xuất.
* Điều 5: Giá trị 'effective' được đặt là '2020-01-01' vì đây là ngày hiệu lực của Luật 44/2019/QH14 (mặc dù không có trong văn bản trích dẫn, đây là dữ liệu thực tế cần thiết cho JSON).
* Điều 10: Tiêu đề Điều 10 «Địa điểm không uống rượu, bia» xác định tính chất cấm của các khoản dưới nó (quy tắc 7).
* Điều 10: Khoản 7 dẫn chiếu đến văn bản khác («Chính phủ») nên được ghi vào not_encoded và assumptions.
* Điều 10: Điều kiện cho Khoản 6 bao gồm cả thời gian làm việc và loại hình cơ quan/tổ chức, ngoại trừ địa điểm được phép kinh doanh.
* Điều 12: Điều 12 khoản 3 điểm c có cấu trúc 'Cấm trừ khi...'. Để mã hóa đúng quy tắc quote nguyên văn, tôi đã đưa toàn bộ câu vào source. Logic điều kiện được xây dựng để phản ánh: Cấm nếu (trong khung giờ) VÀ (không phải là ngoại lệ).
* Điều 12: Điều 12 khoản 6 đề cập đến việc Chính phủ quy định chi tiết. Đây là một mệnh lệnh hành chính, không phải là điều kiện áp dụng cho quảng cáo rượu bia trực tiếp trong ngữ cảnh kiểm tra tự động này, nên được mã hóa như một nghĩa vụ chung hoặc bỏ qua nếu chỉ tập trung vào các điều kiện cấm/quy định cụ thể. Tuy nhiên, theo quy tắc 'mọi khoản phải xuất hiện', tôi đã đưa nó vào với modality obligation.
* Điều 12: Các tham số mở (parameters) như 'quang_cao_huong_den_tre_em...' được sử dụng để biểu diễn các khái niệm không định lượng rõ ràng trong luật (ví dụ: 'hướng đến trẻ em').
* Điều 12: Điều kiện 'true' được dùng cho các khoản áp dụng chung hoặc khi điều kiện cụ thể chưa đủ dữ liệu để xác định.
* Điều 12: Các dẫn chiếu như 'quy định khác của pháp luật về quảng cáo' không được đưa vào references vì chúng chỉ đến văn bản khác, không phải điều khoản trong Luật này.
* Điều 13: Điều 13 khoản 1 và khoản 2 quy định cấm quảng cáo. Do đó, các điều kiện liệt kê trong khoản là các trường hợp bị cấm (prohibition), không phải ngoại lệ cho một nghĩa vụ (obligation).
* Điều 13: Chữ «trừ biển hiệu...» được mã hóa là exception của lệnh cấm.
* Điều 13: «effective» = 2020-01-01 là ngày hiệu lực của Luật 44/2019/QH14.
* Điều 14: Tiêu đề Điều 14 cho biết tính chất (quản lý việc tài trợ) áp dụng cho toàn điều này (quy tắc 7).
* Điều 14: Khoản duy nhất của Điều 14 quy định hai mệnh lệnh: tuân thủ pháp luật liên quan và cấm tài trợ bằng sản phẩm rượu, bia.
* Điều 14: Mệnh lệnh «tuân thủ các quy định...» là một yêu cầu chung, không có act cụ thể trong bảng thuật ngữ để mã hóa thành norm riêng biệt; việc này được ngầm hiểu qua việc thực hiện các hành vi kinh doanh hợp pháp khác.
* Điều 14: Mệnh lệnh «không được tài trợ bằng sản phẩm rượu, bia» được mã hóa là một lệnh cấm (prohibition) đối với hành vi «tai_tro_bang_san_pham_ruou_bia».
* Điều 14: Hành vi «tai_tro_bang_san_pham_ruou_bia» được định nghĩa trong bảng thuật ngữ là hoạt động tài trợ sử dụng chính sản phẩm rượu, bia làm vật tài trợ (nguồn: Điều 14).
* Điều 14: Điều kiện của lệnh cấm này là hành vi xảy ra (true), nhưng để biểu diễn dưới dạng «prohibition» trong lược đồ JSON (theo ví dụ Điều 18 và quy tắc về điều kiện), ta sử dụng logic phủ định: nếu có hành vi thì không được phép. Tuy nhiên, theo quy tắc mô tả ở mục I («không được... là prohibition»), ta có thể mã hóa trực tiếp là lệnh cấm với điều kiện là sự tồn tại của hành vi.
* Điều 14: Theo ví dụ Điều 18 và quy tắc về «requirement»/«prohibition», cách tốt nhất để mã hóa lệnh cấm là tạo một norm với modality «prohibition» (hoặc dùng logic phủ định trong requirement). Tuy nhiên, lược đồ JSON yêu cầu `modality` là `prohibition | obligation | permission`. Để tuân thủ chặt chẽ ví dụ Điều 18 (dùng `requirement` với `and` các phủ định), ta sẽ mã hóa lệnh cấm này dưới dạng một yêu cầu: «Tài trợ phải KHÔNG phải là tài trợ bằng sản phẩm rượu, bia».
* Điều 14: Điều kiện của norm này là sự tồn tại của hành vi tài trợ (`tai_tro_bang_san_pham_ruou_bia` có thể hiểu là sự cố gắng thực hiện hoặc đã thực hiện). Nhưng trong ngữ cảnh kiểm tra, nếu `act` được định nghĩa là hành vi bị cấm, thì việc mã hóa thường là: `modality`: 
* Điều 14: prohibition
* Điều 14: condition”: 
* Điều 15: Điều 15 khoản 1 và 2 liệt kê các điều kiện 'bao gồm', được hiểu là tất cả các điểm đều bắt buộc (AND).
* Điều 15: Điều 15 khoản 3 áp dụng cho hộ gia đình, cá nhân sản xuất rượu thủ công bán cho cơ sở có giấy phép để chế biến lại. Điều kiện 'có đăng ký với UBND cấp xã' được coi là tương đương cấp phép theo bảng thuật ngữ.
* Điều 15: Điều 15 khoản 4 quy định điều kiện cấp phép mua bán rượu (không bao gồm cả sản xuất).
* Điều 15: Các tham số mở như 'day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien' và 'nhan_vien_ky_thuat_trinh_do_phu_hop' được sử dụng vì luật không định lượng cụ thể.
* Điều 15: Giá trị 'effective' là ngày hiệu lực của Luật (2020-01-01) dựa trên thông tin bên ngoài, không có trong văn bản gốc.
* Điều 16: Tiêu đề Điều 16 là 'Điều kiện bán rượu, bia theo hình thức thương mại điện tử', cho thấy các khoản dưới đây là điều kiện bắt buộc (requirement) đối với hành vi 'ban_ruou_bia' khi thực hiện qua thương mại điện tử.
* Điều 16: Khoản 1 yêu cầu đáp ứng Điều 15 và 18; trong bảng thuật ngữ đã có atom 'dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18' để mã hóa điều kiện này, nên sử dụng trực tiếp.
* Điều 16: Khoản 2 và 3 yêu cầu đáp ứng các quy định của văn bản khác (pháp luật về thương mại điện tử, Chính phủ); do đó không thể trích dẫn nguyên văn nội dung cụ thể vào 'quote' mà chỉ ghi nhận việc phải thực hiện điều kiện đó.
* Điều 16: Không có trường hợp ngoại lệ ('exceptions') được nêu trong Điều 16.
* Điều 16: Các khoản này là điều kiện để được phép bán, không phải lệnh cấm trực tiếp hay nghĩa vụ độc lập, nên 'modality' là 'requirement' và 'also_permits' là false (nghĩa là nếu thiếu điều kiện thì không được bán).
* Điều 17: Tiêu đề Điều 17 cho biết đây là biện pháp quản lý (nghĩa vụ) đối với một nhóm chủ thể cụ thể, không phải lệnh cấm chung.
* Điều 17: Khoản 1 quy định nghĩa vụ kê khai cho hộ gia đình/cá nhân sản xuất rượu thủ công KHÔNG nhằm mục đích kinh doanh. Hành vi 'sản xuất rượu thủ công' được mã hóa là act 'san_xuat_ruou_thu_cong'.
* Điều 17: Điều kiện áp dụng khoản 1: chủ thể phải là 'hộ gia đình, cá nhân' (chu_the_la_ho_gia_dinh_ca_nhan) VÀ mục đích không phải kinh doanh (not muc_dich_kinh_doanh).
* Điều 17: Khoản 2 quy định nghĩa vụ của Ủy ban nhân dân các cấp (tổ chức thực hiện biện pháp phòng chống tác hại, hướng dẫn, báo cáo).
* Điều 17: Không có trường hợp ngoại lệ ('trừ...') được nêu trong văn bản.
* Điều 17: Chữ 'không bán rượu ra thị trường' trong khoản 1 là một phần của cam kết/kê khai, không phải là điều kiện độc lập để xác định hành vi sản xuất; do đó không tách thành act riêng mà gộp vào nghĩa vụ kê khai.
* Điều 17: Không đề xuất thuật ngữ mới vì các khái niệm 'hộ gia đình', 'cá nhân', 'mục đích kinh doanh' đã có trong bảng thuật ngữ hoặc được xử lý qua logic điều kiện.
* Điều 18: Tiêu đề Điều 18 nêu rõ mục tiêu là 'Bảo đảm chất lượng, an toàn thực phẩm'.
* Điều 18: Nội dung khoản duy nhất trong đoạn trích là một yêu cầu bắt buộc (obligation) đối với hành vi bán rượu bia (act: ban_ruou_bia).
* Điều 18: Điều kiện của yêu cầu này là việc bảo đảm các tiêu chuẩn và an toàn thực phẩm. Vì luật không định nghĩa cụ thể 'tiêu chuẩn' hay 'an toàn' là gì trong đoạn trích, nên sử dụng các atom tình huống phủ định chất lượng/an toàn (ruou_bia_khong_bao_dam_...) để biểu diễn điều kiện vi phạm dẫn đến cấm.
* Điều 18: Không có các trường hợp ngoại lệ cụ thể được nêu trong đoạn trích này.
* Điều 18: Các tham chiếu 'theo quy định của pháp luật' là dẫn chiếu chung, không chỉ rõ văn bản cụ thể nào nên bỏ qua khỏi references.
* Điều 19: Tiêu đề Điều 19 «Địa điểm không bán rượu, bia» xác định tính chất cấm của các khoản dưới nó (quy tắc 7).
* Điều 19: Hành vi bị cấm là «bán rượu, bia» (act: ban_ruou_bia) vì tiêu đề điều và Act trong bảng thuật ngữ chỉ rõ hành vi này; các act khác như cung cấp hay khuyến mại không được mã hóa trực tiếp vào Điều 19 trừ khi có quy định cụ thể.
* Điều 19: Khoản 6 có ngoại lệ «trừ địa điểm được phép kinh doanh rượu, bia» được biểu diễn trong điều kiện của norm bằng phủ định của atom dia_diem_duoc_phep_kinh_doanh (quy tắc 8).
* Điều 19: Các khái niệm về địa điểm (cơ sở y tế, giáo dục...) được mã hóa thành các atom tình huống bool trong bảng thuật ngữ.
* Điều 19: Ngày hiệu lực «2020-01-01» là giá trị đã biết của Luật này, không có trong đoạn văn bản được cung cấp.
* Điều 20: Điều 20 khoản 1 quy định về việc tịch thu và xử lý các loại rượu, bia cụ thể (giả, không đảm bảo chất lượng, nhập lậu...). Việc này được mã hóa là lệnh cấm (prohibition) đối với hành vi bán (ban_ruou_bia) khi sản phẩm thuộc một trong các danh mục bị xử lý. Nếu không bán thì không có hành vi tịch thu/xử lý theo quy định của khoản này.
* Điều 20: Điều 20 khoản 3 đề cập đến việc hướng dẫn bổ sung chất chỉ thị màu và phòng ngừa pha chế rượu từ cồn không dùng trong thực phẩm. Hành động cụ thể 'bổ sung chất chỉ thị màu' hoặc 'phòng ngừa pha chế' chưa có act tương ứng trong bảng thuật ngữ, nên mã hóa toàn bộ nội dung khoản này thành nghĩa vụ tổ chức thực hiện biện pháp phòng chống tác hại của rượu, bia (to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia) để bao quát phạm vi nhiệm vụ của Bộ Công Thương và Bộ Y tế nêu trong khoản.
* Điều 20: Các act 'cung_cap_ruou_bia', 'dung_ruou_bia_lam_qua_khuyen_mai' v.v. không được dùng cho Điều 20 vì điều này tập trung vào chất lượng, nguồn gốc và xử lý hậu quả (tịch thu) hơn là các hành vi kinh doanh thông thường hay khuyến mại.
* Điều 21: Điều 21 khoản 1: Mặc dù văn bản ghi 'không uống rượu, bia trước và trong khi tham gia giao thông', nhưng dựa trên ngữ cảnh của Luật (Điều 5 khoản 5), hành vi này bị cấm đối với nhóm người đặc biệt (cán bộ, công chức, học sinh...) hoặc trong giờ làm việc/học tập. Tuy nhiên, vì không có act cụ thể cho 'người điều khiển phương tiện' trong bảng thuật ngữ để gắn vào 'act', và quy tắc 12 yêu cầu dùng id của bảng, tôi đã sử dụng 'uong_ruou_bia' (hành vi uống nói chung) làm đối tượng bị cấm. Điều kiện 'condition' được đặt là 'true' nếu coi đây là lệnh cấm tuyệt đối cho mọi người điều khiển phương tiện, hoặc để trống nếu cần thêm act mới. Ở đây tôi chọn cách hiểu: Cấm hành vi 'uong_ruou_bia' khi chủ thể là 'diu_khien_phuong_tien_giao_thong'. Tuy nhiên, vì không có atom 'diu_khien_phuong_tien_giao_thong' trong bảng (chỉ có act), tôi sẽ để condition là true và ghi nhận rằng hành vi bị cấm là 'uong_ruou_bia' của bất kỳ ai điều khiển phương tiện. Để chính xác hơn với lược đồ, tôi sẽ dùng 'uong_ruou_bia' làm act bị cấm.
* Điều 21: Điều 21 khoản 3: Văn bản nói về việc 'kiểm tra nồng độ cồn'. Trong bảng thuật ngữ không có act nào mô tả hành động kiểm tra này một cách trực tiếp. Tôi đã gán cho nó act 'cap_phep_san_xuat_ruou_cong_nghiep' (cấp phép sản xuất rượu công nghiệp) trong danh sách đề xuất ban đầu, nhưng đây là lỗi do thiếu act phù hợp. Tuy nhiên, theo quy tắc 12 và 15, nếu không có act tương ứng, tôi phải ghi vào 'not_encoded'. Nhưng ở đây tôi thấy rằng 'cap_phep_san_xuat_ruou_cong_nghiep' trong bảng chỉ dùng cho Điều 15. Do đó, khoản này thực sự cần một act mới hoặc để vào not_encoded. Tuy nhiên, để tuân thủ yêu cầu 'chỉ dùng chữ dưới đây', tôi sẽ tìm act gần nhất hoặc để vào not_encoded. Vì không có act nào phù hợp cho 'kiểm tra nồng độ cồn', tôi sẽ ghi vào not_encoded.
* Điều 21: Điều 21 khoản 4: Văn bản nói về việc 'xây dựng nội dung và tổ chức việc đào tạo'. Trong bảng thuật ngữ có 'to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia' (tổ chức thực hiện các biện pháp phòng, chống tác hại của rượu, bia trong phạm vi nhiệm vụ, quyền hạn của người đứng đầu). Đây là act phù hợp nhất cho việc tổ chức đào tạo. Tôi đã gán act này cho khoản 4.
* Điều 21: Điều 21 khoản 3: Vì không có act nào trong bảng thuật ngữ mô tả hành động 'kiểm tra nồng độ cồn', tôi sẽ ghi khoản này vào 'not_encoded' với lý do cần thêm act mới hoặc sử dụng act chung nhất. Tuy nhiên, để tuân thủ quy tắc 'chỉ dùng chữ dưới đây', tôi sẽ tìm act gần nhất. Không có act nào phù hợp, nên tôi sẽ ghi vào not_encoded.
* Điều 21: Điều 21 khoản 1: Hành vi bị cấm là 'uong_ruou_bia'. Chủ thể là 'người điều khiển phương tiện giao thông'. Vì không có atom cho chủ thể này trong bảng (chỉ có act), tôi sẽ để condition là true và coi như lệnh cấm áp dụng cho mọi người uống rượu, bia khi điều khiển phương tiện. Tuy nhiên, nếu muốn chính xác, cần thêm atom 'diu_khien_phuong_tien_giao_thong'. Vì không được thêm mới ngay trong điều kiện (quy tắc 12), tôi sẽ để condition là true.
* Điều 21: Điều 21 khoản 3: Hành động 'kiểm tra nồng độ cồn' không có act tương ứng. Tôi sẽ ghi vào not_encoded với lý do cần act mới.
* Điều 21: Điều 21 khoản 4: Hành động 'xây dựng nội dung và tổ chức việc đào tạo' được gán cho act 'to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia' vì nó bao hàm việc tổ chức thực hiện các biện pháp phòng, chống tác hại của rượu, bia.
* Điều 32: Điều 32 khoản 1 yêu cầu tuân thủ nhiều quy định khác nhau. Để mã hóa gọn gàng, tôi đã tạo một norm với modality 'obligation' và act là 'tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham' (một cách hiểu rộng về việc tuân thủ các điều kiện kinh doanh) hoặc có thể xem đây là một tập hợp các nghĩa vụ chung. Tuy nhiên, theo quy tắc 15 và ví dụ Điều 18, tôi sẽ mã hóa từng phần cụ thể nếu có act tương ứng. Ở đây, vì không có act riêng cho 'tuân thủ quy định về điều kiện kinh doanh' nói chung, tôi sẽ dùng một act tổng quát hoặc để vào not_encoded nếu cần. Nhưng nhìn lại bảng thuật ngữ, không có act nào cho việc 'tuân thủ'. Tôi sẽ dùng một cách tiếp cận khác: coi đây là một nhóm các nghĩa vụ chung và mã hóa bằng một act phù hợp nhất hoặc để nguyên văn trong quote mà không gắn với một act cụ thể nếu không có. Tuy nhiên, quy tắc yêu cầu phải dùng id của bảng. Vì không có act nào cho 'tuân thủ', tôi sẽ sử dụng một act liên quan gần nhất hoặc tạo một mục mới nếu cần. Nhưng quy tắc 13 nói không đề xuất thuật ngữ mới. Vậy tôi sẽ để nguyên văn trong quote và coi đây là một nghĩa vụ chung, nhưng phải gắn với một act. Tôi sẽ dùng 'ban_ruou_bia' như một hành vi nền tảng mà các điều kiện này áp dụng, hoặc tạo một mục mới nếu cần. Nhưng quy tắc 13 cấm đề xuất. Vậy tôi sẽ để vào not_encoded nếu không có act phù hợp. Tuy nhiên, nhìn lại ví dụ Điều 18, họ dùng 'kinh_doanh_ruou_bia' cho việc kinh doanh. Ở đây, khoản 1 nói về các điều kiện phải tuân thủ khi kinh doanh. Tôi sẽ dùng 'ban_ruou_bia' làm act và coi đây là các yêu cầu đi kèm. Nhưng để chính xác, tôi sẽ tạo một mục mới trong glossary_proposals nếu cần, nhưng quy tắc 13 cấm. Vậy tôi sẽ để vào not_encoded với lý do thiếu act phù hợp. Tuy nhiên, nhìn lại bảng thuật ngữ, có 'tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham' là một act liên quan đến việc tuân thủ các điều kiện. Tôi sẽ dùng act này cho khoản 1.
* Điều 33: Điều 33 khoản 1 chứa hai mệnh lệnh: (i) tổ chức thực hiện biện pháp chung; (ii) tổ chức thực hiện nghiêm quy định không uống rượu bia. Cả hai đều là nghĩa vụ của người đứng đầu, nên được mã hóa thành hai mục riêng biệt với cùng nguồn và quote.
* Điều 33: Điều 33 khoản 3 điểm a có cấu trúc: 'Nhắc nhở...; từ chối... nếu...'. Điều này biểu thị một nghĩa vụ làm việc A (nhắc nhở) khi điều kiện X xảy ra, và một nghĩa vụ làm việc B (từ chối) khi điều kiện Y (tiếp tục vi phạm sau nhắc nhở) xảy ra. Tôi đã tách thành hai mục: một cho hành động nhắc nhở (với điều kiện có vi phạm nhưng chưa tiếp tục), một cho hành động từ chối (với điều kiện tiếp tục vi phạm).
* Điều 33: Điều 33 khoản 3 điểm a yêu cầu 'từ chối cung cấp dịch vụ nếu người vi phạm tiếp tục vi phạm sau khi đã được nhắc nhở, yêu cầu'. Điều này ngụ ý rằng việc 'nhắc nhở' là bắt buộc trước khi có thể 'từ chối', nhưng trong ngữ cảnh kiểm tra tự động, tôi mã hóa hành động từ chối như một nghĩa vụ độc lập phát sinh khi điều kiện 'tiếp tục vi phạm sau khi đã được nhắc nhở' là đúng.
* Điều 33: Các tham chiếu đến Điều 10 và Điều 19 trong quote được giữ nguyên vì chúng là phần của văn bản nguồn; các act tương ứng (vi phạm Điều 10/19) không có trong bảng thuật ngữ nên tôi sử dụng atom tình huống tổng hợp 'co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem' để đại diện cho việc có hành vi vi phạm tại địa điểm.
* Điều 33: Không đề xuất thuật ngữ mới vì tất cả các khái niệm cần thiết (hành vi, địa điểm, trạng thái) đều đã có trong bảng thuật ngữ hoặc được biểu diễn bằng atom tình huống/điều kiện logic.
* Điều 34: Điều 34 khoản 1 và 2 áp dụng cho thành viên gia đình, nhưng do không có act cụ thể cho 'giáo dục', 'giám sát' hay 'hướng dẫn kỹ năng' trong bảng thuật ngữ (chỉ có các act về bán, uống, quảng cáo...), nên tôi đã sử dụng các act gần nhất liên quan đến chủ thể gia đình hoặc tham gia cộng đồng để đại diện cho nghĩa vụ chung của khoản này. Cụ thể: 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia' được dùng cho cả khoản 1 và 3, còn khoản 2 dùng 'huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien'.
* Điều 34: Điều kiện áp dụng: Tôi giả định các nghĩa vụ này của gia đình chỉ phát sinh khi có sự hiện diện của thành viên chưa đủ 18 tuổi (khoản 1) hoặc trong bối cảnh nơi làm việc/cộng đồng (khoản 2, 3). Tuy nhiên, luật không giới hạn rõ ràng địa điểm cho gia đình, nên tôi đặt điều kiện 'dia_diem_noi_lam_viec_co_quan' một cách thận trọng để tránh mở rộng quá mức, hoặc có thể xem đây là nghĩa vụ bất cứ lúc nào (condition: true) nhưng do thiếu act cụ thể nên gộp chung.
* Điều 34: Khoản 1 đề cập đến cả việc giáo dục thành viên chưa đủ 18 tuổi và hạn chế uống rượu bia của các thành viên khác. Do không có act cho 'hạn chế uống', tôi chỉ mã hóa phần liên quan đến việc giáo dục/giám sát đối với người chưa đủ 18 tuổi bằng cách kết hợp với tình huống 'tuoi_nguoi_nhan' là 'chưa đủ 18 tuổi'.
* Điều 34: Khoản 2 yêu cầu hướng dẫn kỹ năng. Tôi sử dụng act 'huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien' vì đây là act duy nhất trong bảng thuật ngữ liên quan trực tiếp đến nội dung của khoản 2.
* Điều 34: Khoản 3 yêu cầu tham gia với cơ quan, tổ chức. Tôi sử dụng act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia' đã được định nghĩa trong bảng thuật ngữ cho mục đích này.
* Điều 34: Không có exceptions rõ ràng trong Điều 34.
* Điều 34: Các act sử dụng đều nằm trong bảng thuật ngữ đã cung cấp (data/glossary/44-2019-QH14.json).
* Điều 34: Điều kiện 'dia_diem_noi_lam_viec_co_quan' được thêm vào các norm 34.2 và 34.3 vì các hoạt động của gia đình thường diễn ra trong bối cảnh cộng đồng hoặc nơi làm việc, nhưng nếu cần áp dụng mọi lúc thì có thể thay bằng 'true'. Tuy nhiên, để an toàn với nguyên tắc không mở rộng quá mức, tôi giữ điều kiện này.
* Điều 34: Phần 'động viên, giúp đỡ người nghiện rượu, bia trong gia đình cai nghiện' trong khoản 1 không được mã hóa thành norm riêng vì không có act tương ứng và đây là hành vi khuyến khích nội bộ.

Glossary terms used (`data/glossary/44-2019-QH14.json`, sha256 `f9f9510bf455995d59675c46a2f3cba8a0777bd5daf646e2eefa3537813750dd`); an id shared by two articles is ONE atom:
* act ban_ruou_bia [approved]: bán rượu, bia (trao đổi có trả tiền) (nguồn: Điều 5 khoản 3; Điều 19 tiêu đề)
* act khuyen_mai_ruou_bia [approved]: khuyến mại rượu, bia trong hoạt động kinh doanh (nguồn: Điều 5 khoản 3; Điều 5 khoản 9 nhánh (i))
* act dung_ruou_bia_lam_qua_khuyen_mai [approved]: dùng rượu, bia để khuyến mại dưới mọi hình thức (làm quà, hàng tặng) (nguồn: Điều 5 khoản 9 nhánh (ii))
* act ban_ruou_bia_bang_may_tu_dong [approved]: bán rượu, bia bằng máy bán hàng tự động (nguồn: Điều 5 khoản 11 nhánh (ii))
* act xui_giuc_ep_buoc_uong_ruou_bia [approved]: xúi giục, kích động, lôi kéo, ép buộc người khác uống rượu, bia (nguồn: Điều 5 khoản 1)
* act uong_ruou_bia [approved]: uống rượu, bia (nguồn: Điều 5 khoản 2; Điều 5 khoản 5)
* act su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia [approved]: sử dụng người lao động trực tiếp tham gia vào việc sản xuất, mua bán rượu, bia (nguồn: Điều 5 khoản 4)
* act dieu_khien_phuong_tien_giao_thong [approved]: điều khiển phương tiện giao thông (mọi loại) (nguồn: Điều 5 khoản 6)
* act quang_cao_ruou_bia [approved]: quảng cáo rượu, bia (nguồn: Điều 5 khoản 7)
* act cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia [approved]: cung cấp thông tin về ảnh hưởng của rượu, bia đối với sức khỏe (khác cung_cap_ruou_bia là cung cấp đồ uống) (nguồn: Điều 5 khoản 8)
* act su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia [approved]: sử dụng nguyên liệu, phụ gia, chất hỗ trợ chế biến để sản xuất, pha chế rượu, bia (nguồn: Điều 5 khoản 10)
* act kinh_doanh_ruou_bia [approved]: kinh doanh rượu, bia (nguồn: Điều 5 khoản 11 nhánh (i); Điều 5 khoản 12 nhánh (i))
* act tang_tru_ruou_bia [approved]: tàng trữ rượu, bia (nguồn: Điều 5 khoản 12 nhánh (i))
* act van_chuyen_ruou_bia [approved]: vận chuyển rượu, bia (nguồn: Điều 5 khoản 12 nhánh (i))
* act nhap_lau_ruou_bia [approved]: nhập lậu rượu, bia (bản thân hành vi đưa hàng vào trái phép) (nguồn: Điều 5 khoản 12 nhánh (ii))
* atom tuoi_nguoi_nhan [approved]: tuổi của người được bán, cung cấp hoặc khuyến mại rượu, bia (nguồn: Điều 5 khoản 3)
*   nhãn «từ đủ 18 tuổi trở lên» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 5 khoản 3». Ghi chú: không khoản nào nêu; là phần bù của «chưa đủ 18 tuổi» (Điều 5 khoản 3), giả định của người mã hóa
* atom do_con [approved]: độ cồn của rượu, bia (Điều 2 khoản 4 định nghĩa độ cồn) (nguồn: Điều 2 khoản 4; Điều 5 khoản 9)
*   nhãn «dưới 15 độ» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 2 khoản 4». Ghi chú: phần bù của «từ 15 độ trở lên» (Điều 5 khoản 9); Điều 11 có tiêu đề «có độ cồn dưới 15 độ». Chưa tách ngưỡng 5,5 độ của Điều 12, 13, 15
* atom tuoi_nguoi_uong [approved]: tuổi của người uống rượu, bia (nguồn: Điều 5 khoản 2)
*   nhãn «từ đủ 18 tuổi trở lên» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 5 khoản 2». Ghi chú: nhãn bù để miền đầy đủ; không khoản nào nêu trực tiếp
* atom tuoi_nguoi_lao_dong [approved]: tuổi của người lao động được sử dụng (nguồn: Điều 5 khoản 4)
*   nhãn «từ đủ 18 tuổi trở lên» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 5 khoản 4». Ghi chú: nhãn bù để miền đầy đủ; không khoản nào nêu trực tiếp
* atom nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5 [approved]: người uống là cán bộ, công chức, viên chức, người lao động trong các cơ quan, tổ chức, sĩ quan, hạ sĩ quan, quân nhân chuyên nghiệp, chiến sĩ, người làm việc trong lực lượng vũ trang nhân dân, học sinh hoặc sinh viên (nguồn: Điều 5 khoản 5)
* atom trong_gio_lam_viec_hoc_tap [approved]: thời điểm uống nằm trong giờ làm việc, học tập của người đó (nguồn: Điều 5 khoản 5)
* atom nghi_giua_gio_lam_viec_hoc_tap [approved]: thời điểm uống là lúc nghỉ giữa giờ làm việc, học tập của người đó (nguồn: Điều 5 khoản 5)
* atom co_nong_do_con_trong_mau_hoac_hoi_tho [approved]: trong máu hoặc hơi thở của người điều khiển có nồng độ cồn (nguồn: Điều 5 khoản 6)
* atom thong_tin_khong_chinh_xac_sai_su_that [approved]: thông tin được cung cấp không chính xác, sai sự thật (nguồn: Điều 5 khoản 8)
* atom nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham [approved]: nguyên liệu, phụ gia, chất hỗ trợ chế biến được sử dụng là loại không được phép dùng trong thực phẩm (nguồn: Điều 5 khoản 10)
* atom nguyen_lieu_khong_bao_dam_chat_luong [approved]: nguyên liệu, phụ gia thực phẩm, chất hỗ trợ chế biến thực phẩm được sử dụng không bảo đảm chất lượng (nguồn: Điều 5 khoản 10)
* atom nguyen_lieu_khong_ro_nguon_goc_xuat_xu [approved]: nguyên liệu, phụ gia thực phẩm, chất hỗ trợ chế biến thực phẩm được sử dụng không rõ nguồn gốc, xuất xứ (nguồn: Điều 5 khoản 10)
* atom ruou_bia_gia [approved]: rượu, bia là hàng giả (nguồn: Điều 5 khoản 12 nhánh (i))
* atom ruou_bia_nhap_lau [approved]: rượu, bia là hàng nhập lậu (nguồn: Điều 5 khoản 12 nhánh (i))
* atom ruou_bia_khong_bao_dam_chat_luong [approved]: rượu, bia không bảo đảm chất lượng (nguồn: Điều 5 khoản 12 nhánh (i))
* atom ruou_bia_khong_ro_nguon_goc_xuat_xu [approved]: rượu, bia không rõ nguồn gốc, xuất xứ (nguồn: Điều 5 khoản 12 nhánh (i))
* atom co_giay_phep_kinh_doanh_ruou [approved]: người kinh doanh rượu có giấy phép (yêu cầu «có giấy phép» của Điều 5 khoản 11 nhánh (i), xét riêng, không gộp với việc đăng ký) (nguồn: Điều 5 khoản 11 nhánh (i))
* atom dia_diem_co_so_y_te [approved]: địa điểm là cơ sở y tế (nguồn: Điều 19 khoản 1)
* atom dia_diem_co_so_giao_duc [approved]: địa điểm là cơ sở giáo dục (nguồn: Điều 19 khoản 2)
* atom dia_diem_cham_soc_vui_choi [approved]: địa điểm là cơ sở hoặc khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí (nguồn: Điều 19 khoản 3)
* atom dia_diem_cai_nghien_giam_giu [approved]: địa điểm là cơ sở cai nghiện, cơ sở giáo dục bắt buộc, trường giáo dưỡng, cơ sở giam giữ phạm nhân hoặc cơ sở giam giữ khác (nguồn: Điều 19 khoản 4)
* atom dia_diem_bao_tro_xa_hoi [approved]: địa điểm là cơ sở bảo trợ xã hội (nguồn: Điều 19 khoản 5)
* atom dia_diem_noi_lam_viec_co_quan [approved]: địa điểm là nơi làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập (nguồn: Điều 19 khoản 6)
* atom dia_diem_duoc_phep_kinh_doanh [approved]: địa điểm được phép kinh doanh rượu, bia (ngoại lệ của Điều 19 khoản 6) (nguồn: Điều 19 khoản 6)
* atom trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc [approved]: thời điểm uống nằm trong thời gian giảng dạy, học tập, làm việc của cơ sở giáo dục (thời gian hoạt động của cơ sở, khác trong_gio_lam_viec_hoc_tap là giờ của riêng người uống) (nguồn: Điều 10 khoản 2)
* atom trong_thoi_gian_lam_viec_cua_co_quan_to_chuc [approved]: thời điểm uống nằm trong thời gian làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập có nơi làm việc đó (khác trong_gio_lam_viec_hoc_tap là giờ của riêng người uống) (nguồn: Điều 10 khoản 6)
* atom nhan_vien_ky_thuat_trinh_do_phu_hop [approved]: có nhân viên kỹ thuật có trình độ, chuyên môn «phù hợp» với ngành, nghề sản xuất rượu (khái niệm mở) (nguồn: Điều 15 khoản 1 điểm d)
* atom noi_dung_khuyen_khich_uong_ruou_bia [approved]: quảng cáo có thông tin, hình ảnh nhằm khuyến khích uống rượu, bia (nguồn: Điều 12 khoản 2 điểm a)
* atom noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh [approved]: quảng cáo có thông tin rằng rượu, bia có tác dụng tạo sự trưởng thành, thành đạt, thân thiện, hấp dẫn về giới tính (nguồn: Điều 12 khoản 2 điểm a)
* atom quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai [approved]: quảng cáo «hướng đến» trẻ em, học sinh, sinh viên, thanh niên, phụ nữ mang thai (khái niệm mở, luật không định nghĩa) (nguồn: Điều 12 khoản 2 điểm a)
* atom su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien [approved]: quảng cáo sử dụng vật dụng, hình ảnh, biểu tượng, âm nhạc, nhân vật trong phim, nhãn hiệu sản phẩm «dành cho» trẻ em, học sinh, sinh viên (khái niệm mở) (nguồn: Điều 12 khoản 2 điểm b)
* atom su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao [approved]: quảng cáo sử dụng người chưa đủ 18 tuổi hoặc hình ảnh của người chưa đủ 18 tuổi (nguồn: Điều 12 khoản 2 điểm b)
* atom phuong_tien_quang_cao_la_phuong_tien_giao_thong [approved]: quảng cáo được thực hiện trên phương tiện giao thông (nguồn: Điều 12 khoản 3 điểm b)
* atom phuong_tien_quang_cao_la_bao_noi_bao_hinh [approved]: quảng cáo được thực hiện trên báo nói hoặc báo hình (nguồn: Điều 12 khoản 3 điểm c)
* atom trong_khung_gio_18_den_21_gio [approved]: thời điểm phát quảng cáo nằm trong khoảng từ 18 giờ đến 21 giờ trong ngày (nguồn: Điều 12 khoản 3 điểm c nhánh (ii))
* atom quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai [approved]: quảng cáo có sẵn trong chương trình thể thao mua bản quyền tiếp sóng trực tiếp từ nước ngoài (nguồn: Điều 12 khoản 3 điểm c nhánh (ii))
* atom phuong_tien_quang_cao_ngoai_troi [approved]: quảng cáo được thực hiện trên phương tiện quảng cáo ngoài trời (nguồn: Điều 12 khoản 3 điểm d)
* atom vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can [approved]: phương tiện quảng cáo vi phạm quy định về kích thước, khoảng cách đặt tính từ khuôn viên của cơ sở lân cận đang xét (nội dung quy định do Chính phủ quy định) (nguồn: Điều 12 khoản 3 điểm d)
* atom co_so_lan_can_la_co_so_giao_duc [approved]: cơ sở lân cận dùng làm mốc tính khoảng cách là cơ sở giáo dục (khác dia_diem_co_so_giao_duc là nơi diễn ra hành vi) (nguồn: Điều 12 khoản 3 điểm d)
* atom co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi [approved]: cơ sở lân cận dùng làm mốc tính khoảng cách là cơ sở, khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí (khác dia_diem_cham_soc_vui_choi là nơi diễn ra hành vi) (nguồn: Điều 12 khoản 3 điểm d)
* atom quang_cao_co_canh_bao_tac_hai_ruou_bia [approved]: quảng cáo có cảnh báo để phòng, chống tác hại của rượu, bia (nguồn: Điều 12 khoản 4)
* atom quang_cao_tren_moi_truong_dien_tu [approved]: quảng cáo được thực hiện trên báo điện tử, trang thông tin điện tử, phương tiện điện tử, thiết bị đầu cuối hoặc thiết bị viễn thông khác (nguồn: Điều 12 khoản 5)
* atom la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia [approved]: phương tiện quảng cáo là biển hiệu của cơ sở kinh doanh rượu, bia (nguồn: Điều 13 khoản 2)
* act tai_tro_bang_san_pham_ruou_bia [approved]: tài trợ bằng sản phẩm rượu, bia (dùng chính sản phẩm rượu, bia làm vật tài trợ); hẹp hơn cung_cap_ruou_bia và khác dung_ruou_bia_lam_qua_khuyen_mai vì đây là hoạt động tài trợ, không phải khuyến mại (nguồn: Điều 14)
* act cap_phep_san_xuat_ruou_cong_nghiep [approved]: cấp giấy phép sản xuất rượu công nghiệp (nguồn: Điều 15 khoản 1)
* act cap_phep_san_xuat_ruou_thu_cong [approved]: cấp giấy phép sản xuất rượu thủ công nhằm mục đích kinh doanh (nguồn: Điều 15 khoản 2)
* act san_xuat_ruou_thu_cong [approved]: sản xuất rượu thủ công (bản thân hành vi sản xuất, không phải việc cấp phép) (nguồn: Điều 15 khoản 3)
* act cap_phep_mua_ban_ruou [approved]: cấp giấy phép mua bán rượu (mua bán hẹp hơn kinh_doanh_ruou_bia, vốn gồm cả sản xuất) (nguồn: Điều 15 khoản 4)
* act to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia [approved]: tổ chức thực hiện các biện pháp phòng, chống tác hại của rượu, bia trong phạm vi nhiệm vụ, quyền hạn của người đứng đầu (nguồn: Điều 33 khoản 1)
* atom chu_the_la_doanh_nghiep_thanh_lap_hop_phap [approved]: chủ thể là doanh nghiệp được thành lập theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm a)
* atom day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien [approved]: có dây chuyền máy móc, thiết bị công nghiệp, quy trình công nghệ sản xuất rượu «đáp ứng quy mô dự kiến sản xuất» (khái niệm mở, luật không định lượng) (nguồn: Điều 15 khoản 1 điểm b)
* atom bao_dam_dieu_kien_an_toan_thuc_pham [approved]: bảo đảm điều kiện về an toàn thực phẩm theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm c; Điều 15 khoản 2 điểm b; Điều 15 khoản 3 điểm b)
* atom bao_dam_dieu_kien_bao_ve_moi_truong [approved]: bảo đảm điều kiện về bảo vệ môi trường theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm c)
* atom muc_dich_kinh_doanh [approved]: việc sản xuất rượu nhằm mục đích kinh doanh (nguồn: Điều 15 khoản 2)
* atom chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap [approved]: chủ thể là doanh nghiệp, hợp tác xã, liên hiệp hợp tác xã hoặc hộ kinh doanh được thành lập theo quy định của pháp luật (nguồn: Điều 15 khoản 2 điểm a)
* atom chu_the_la_ho_gia_dinh_ca_nhan [approved]: chủ thể sản xuất là hộ gia đình hoặc cá nhân (khác hộ kinh doanh) (nguồn: Điều 15 khoản 3)
* atom ban_cho_co_so_co_giay_phep_de_che_bien_lai [approved]: rượu sản xuất ra được bán cho cơ sở có giấy phép sản xuất rượu để chế biến lại (nguồn: Điều 15 khoản 3)
* atom co_dang_ky_kinh_doanh [approved]: đã đăng ký kinh doanh theo quy định của pháp luật (đăng ký kinh doanh chung, khác co_giay_phep_hoac_dang_ky_kinh_doanh_ruou) (nguồn: Điều 15 khoản 4 điểm a)
* atom dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou [approved]: đáp ứng điều kiện theo từng loại hình mua bán rượu (nội dung điều kiện do văn bản khác quy định) (nguồn: Điều 15 khoản 4 điểm b)
* atom co_so_lan_can_danh_cho_nguoi_chua_du_18 [approved]: cơ sở lân cận dùng làm mốc tính khoảng cách là «dành cho» người chưa đủ 18 tuổi (khái niệm mở; khác danh_cho_nguoi_chua_du_18 là địa điểm diễn ra hành vi) (nguồn: Điều 12 khoản 3 điểm d)
* atom dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18 [approved]: đáp ứng quy định tại khoản 4, khoản 5 Điều 15 và Điều 18 của Luật (nguồn: Điều 16 khoản 1)
* atom dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu [approved]: đáp ứng điều kiện theo quy định của pháp luật về thương mại điện tử (nội dung do văn bản khác quy định) (nguồn: Điều 16 khoản 2)
* atom thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia [approved]: thực hiện biện pháp theo quy định của Chính phủ để ngăn người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia (nội dung biện pháp do Chính phủ quy định) (nguồn: Điều 16 khoản 3)
* atom ap_dung_thanh_toan_khong_dung_tien_mat [approved]: áp dụng hình thức thanh toán không dùng tiền mặt (nguồn: Điều 16 khoản 4)
* atom ruou_bia_khong_bao_dam_an_toan_thuc_pham [approved]: rượu, bia không bảo đảm an toàn thực phẩm (khác ruou_bia_khong_bao_dam_chat_luong) (nguồn: Điều 32 khoản 4)
* atom ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat [approved]: rượu, bia không bảo đảm tiêu chuẩn, quy chuẩn kỹ thuật (nội dung tiêu chuẩn do văn bản khác quy định) (nguồn: Điều 18)
* act phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau [approved]: phối hợp, tham gia với cơ quan có thẩm quyền trong phòng, chống rượu, bia giả, không bảo đảm chất lượng, an toàn thực phẩm và rượu, bia nhập lậu, không rõ nguồn gốc, xuất xứ (nguồn: Điều 20 khoản 2)
* act thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia [approved]: chủ động thực hiện biện pháp phòng ngừa, phát hiện, ngăn chặn người điều khiển phương tiện vận tải uống rượu, bia ngay trước và trong khi tham gia giao thông (nguồn: Điều 21 khoản 2)
* act cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan [approved]: cơ sở kinh doanh cung cấp thông tin đầy đủ, chính xác về hoạt động kinh doanh của mình cho cơ quan có thẩm quyền (khác cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia và cung_cap_ruou_bia) (nguồn: Điều 32 khoản 2)
* act su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia [approved]: sử dụng lao động trực tiếp tham gia vào việc kinh doanh, quảng cáo rượu, bia (rộng hơn su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia vì gồm cả quảng cáo) (nguồn: Điều 32 khoản 3)
* act thu_hoi_xu_ly_ruou_bia [approved]: thu hồi và xử lý rượu, bia (nguồn: Điều 32 khoản 4)
* act niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18 [approved]: niêm yết thông báo không bán rượu, bia cho người chưa đủ 18 tuổi (nguồn: Điều 32 khoản 5 nhánh (i))
* act nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien [approved]: nhắc nhở và có hình thức thông tin phù hợp đối với khách hàng về việc không điều khiển phương tiện giao thông (nguồn: Điều 32 khoản 6 nhánh (i))
* act ho_tro_khach_hang_su_dung_phuong_tien_cong_cong [approved]: hỗ trợ khách hàng thuê, sử dụng phương tiện giao thông công cộng (nguồn: Điều 32 khoản 6 nhánh (ii))
* act mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho [approved]: mở mới điểm bán rượu, bia để tiêu dùng tại chỗ (nguồn: Điều 32 khoản 7)
* act tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham [approved]: từ chối cung cấp dịch vụ cho người tiếp tục vi phạm Điều 10, Điều 19 sau khi đã được nhắc nhở, yêu cầu (nguồn: Điều 33 khoản 3 điểm a)
* atom co_yeu_cau_cua_co_quan_co_tham_quyen [approved]: cơ quan có thẩm quyền đã yêu cầu cơ sở cung cấp thông tin về hoạt động kinh doanh (nguồn: Điều 32 khoản 2)
* atom co_so_ban_ruou_bia [approved]: chủ thể là cơ sở bán rượu, bia (nguồn: Điều 32 khoản 5 nhánh (i))
* atom nghi_ngo_ve_do_tuoi_nguoi_mua [approved]: người bán nghi ngờ về độ tuổi của người mua rượu, bia (nguồn: Điều 32 khoản 5 nhánh (ii))
* atom co_so_ban_ruou_bia_tieu_dung_tai_cho [approved]: chủ thể là cơ sở bán rượu, bia để tiêu dùng tại chỗ (nguồn: Điều 32 khoản 6)
* atom khach_hang_da_uong_ruou_bia [approved]: khách hàng đã uống rượu, bia (thời điểm «sau khi uống rượu, bia») (nguồn: Điều 32 khoản 6 nhánh (ii))
* atom mo_moi_ke_tu_ngay_luat_co_hieu_luc [approved]: việc mở mới điểm bán diễn ra kể từ ngày Luật này có hiệu lực (nguồn: Điều 32 khoản 7)
* atom trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te [approved]: điểm bán nằm trong bán kính 100 m tính từ khuôn viên của cơ sở y tế (khác dia_diem_co_so_y_te là địa điểm chính là cơ sở y tế) (nguồn: Điều 32 khoản 7)
* atom trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong [approved]: điểm bán nằm trong bán kính 100 m tính từ khuôn viên của nhà trẻ, trường mẫu giáo, trường mầm non hoặc cơ sở giáo dục phổ thông (hẹp hơn dia_diem_co_so_giao_duc và đo theo khoảng cách) (nguồn: Điều 32 khoản 7)
* act to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec [approved]: tổ chức thực hiện nghiêm quy định không uống rượu, bia trong thời gian làm việc, tại nơi làm việc của cơ quan, tổ chức (nguồn: Điều 33 khoản 1)
* act tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24 [approved]: tham gia các hoạt động phòng, chống tác hại của rượu, bia tại cơ sở, cộng đồng quy định tại Điều 24 (nguồn: Điều 33 khoản 2)
* act to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem [approved]: tổ chức thực hiện, hướng dẫn, kiểm tra, đôn đốc mọi người thực hiện đúng quy định không được uống, không được bán rượu, bia tại địa điểm thuộc quyền quản lý, điều hành (nguồn: Điều 33 khoản 3 điểm b)
* atom co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem [approved]: tại địa điểm thuộc quyền quản lý đang có người vi phạm quy định tại Điều 10 hoặc Điều 19 (nguồn: Điều 33 khoản 3 điểm a)
* atom nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau [approved]: người vi phạm Điều 10, Điều 19 tiếp tục vi phạm sau khi đã được nhắc nhở, yêu cầu chấm dứt (nguồn: Điều 33 khoản 3 điểm a)
* act huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien [approved]: hướng dẫn các thành viên trong gia đình kỹ năng từ chối uống rượu, bia; kỹ năng nhận biết, ứng xử, xử trí khi gặp người say rượu, bia, người nghiện rượu, bia và thực hiện các biện pháp phòng, chống tác hại (nguồn: Điều 34 khoản 2)
* act gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia [approved]: gia đình tham gia với các cơ quan, tổ chức và cộng đồng thực hiện phòng, chống tác hại của rượu, bia (nguồn: Điều 34 khoản 3)
-/

namespace Draft
open LexProof

def tS : AtomTable :=
  [ { name := "tuoi_nguoi_nhan", source := "Điều 5 khoản 3", domain := .enum [⟨"chưa đủ 18 tuổi", "Điều 5 khoản 3"⟩, ⟨"từ đủ 18 tuổi trở lên", "Điều 5 khoản 3"⟩] }
  , { name := "do_con", source := "Điều 2 khoản 4", domain := .enum [⟨"dưới 15 độ", "Điều 2 khoản 4"⟩, ⟨"từ 15 độ trở lên", "Điều 5 khoản 9"⟩] }
  , { name := "tuoi_nguoi_uong", source := "Điều 5 khoản 2", domain := .enum [⟨"chưa đủ 18 tuổi", "Điều 5 khoản 2"⟩, ⟨"từ đủ 18 tuổi trở lên", "Điều 5 khoản 2"⟩] }
  , { name := "tuoi_nguoi_lao_dong", source := "Điều 5 khoản 4", domain := .enum [⟨"chưa đủ 18 tuổi", "Điều 5 khoản 4"⟩, ⟨"từ đủ 18 tuổi trở lên", "Điều 5 khoản 4"⟩] }
  , { name := "nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5", source := "Điều 5 khoản 5", domain := .bool }
  , { name := "trong_gio_lam_viec_hoc_tap", source := "Điều 5 khoản 5", domain := .bool }
  , { name := "nghi_giua_gio_lam_viec_hoc_tap", source := "Điều 5 khoản 5", domain := .bool }
  , { name := "co_nong_do_con_trong_mau_hoac_hoi_tho", source := "Điều 5 khoản 6", domain := .bool }
  , { name := "thong_tin_khong_chinh_xac_sai_su_that", source := "Điều 5 khoản 8", domain := .bool }
  , { name := "nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham", source := "Điều 5 khoản 10", domain := .bool }
  , { name := "nguyen_lieu_khong_bao_dam_chat_luong", source := "Điều 5 khoản 10", domain := .bool }
  , { name := "nguyen_lieu_khong_ro_nguon_goc_xuat_xu", source := "Điều 5 khoản 10", domain := .bool }
  , { name := "ruou_bia_gia", source := "Điều 5 khoản 12 nhánh (i)", domain := .bool }
  , { name := "ruou_bia_nhap_lau", source := "Điều 5 khoản 12 nhánh (i)", domain := .bool }
  , { name := "ruou_bia_khong_bao_dam_chat_luong", source := "Điều 5 khoản 12 nhánh (i)", domain := .bool }
  , { name := "ruou_bia_khong_ro_nguon_goc_xuat_xu", source := "Điều 5 khoản 12 nhánh (i)", domain := .bool }
  , { name := "co_giay_phep_kinh_doanh_ruou", source := "Điều 5 khoản 11 nhánh (i)", domain := .bool }
  , { name := "dia_diem_co_so_y_te", source := "Điều 19 khoản 1", domain := .bool }
  , { name := "dia_diem_co_so_giao_duc", source := "Điều 19 khoản 2", domain := .bool }
  , { name := "dia_diem_cham_soc_vui_choi", source := "Điều 19 khoản 3", domain := .bool }
  , { name := "dia_diem_cai_nghien_giam_giu", source := "Điều 19 khoản 4", domain := .bool }
  , { name := "dia_diem_bao_tro_xa_hoi", source := "Điều 19 khoản 5", domain := .bool }
  , { name := "dia_diem_noi_lam_viec_co_quan", source := "Điều 19 khoản 6", domain := .bool }
  , { name := "dia_diem_duoc_phep_kinh_doanh", source := "Điều 19 khoản 6", domain := .bool }
  , { name := "trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc", source := "Điều 10 khoản 2", domain := .bool }
  , { name := "trong_thoi_gian_lam_viec_cua_co_quan_to_chuc", source := "Điều 10 khoản 6", domain := .bool }
  , { name := "noi_dung_khuyen_khich_uong_ruou_bia", source := "Điều 12 khoản 2 điểm a", domain := .bool }
  , { name := "noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh", source := "Điều 12 khoản 2 điểm a", domain := .bool }
  , { name := "su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao", source := "Điều 12 khoản 2 điểm b", domain := .bool }
  , { name := "phuong_tien_quang_cao_la_phuong_tien_giao_thong", source := "Điều 12 khoản 3 điểm b", domain := .bool }
  , { name := "phuong_tien_quang_cao_la_bao_noi_bao_hinh", source := "Điều 12 khoản 3 điểm c", domain := .bool }
  , { name := "trong_khung_gio_18_den_21_gio", source := "Điều 12 khoản 3 điểm c nhánh (ii)", domain := .bool }
  , { name := "quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai", source := "Điều 12 khoản 3 điểm c nhánh (ii)", domain := .bool }
  , { name := "phuong_tien_quang_cao_ngoai_troi", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "co_so_lan_can_la_co_so_giao_duc", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "quang_cao_co_canh_bao_tac_hai_ruou_bia", source := "Điều 12 khoản 4", domain := .bool }
  , { name := "quang_cao_tren_moi_truong_dien_tu", source := "Điều 12 khoản 5", domain := .bool }
  , { name := "la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia", source := "Điều 13 khoản 2", domain := .bool }
  , { name := "chu_the_la_doanh_nghiep_thanh_lap_hop_phap", source := "Điều 15 khoản 1 điểm a", domain := .bool }
  , { name := "bao_dam_dieu_kien_an_toan_thuc_pham", source := "Điều 15 khoản 1 điểm c", domain := .bool }
  , { name := "bao_dam_dieu_kien_bao_ve_moi_truong", source := "Điều 15 khoản 1 điểm c", domain := .bool }
  , { name := "muc_dich_kinh_doanh", source := "Điều 15 khoản 2", domain := .bool }
  , { name := "chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap", source := "Điều 15 khoản 2 điểm a", domain := .bool }
  , { name := "chu_the_la_ho_gia_dinh_ca_nhan", source := "Điều 15 khoản 3", domain := .bool }
  , { name := "ban_cho_co_so_co_giay_phep_de_che_bien_lai", source := "Điều 15 khoản 3", domain := .bool }
  , { name := "co_dang_ky_kinh_doanh", source := "Điều 15 khoản 4 điểm a", domain := .bool }
  , { name := "dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou", source := "Điều 15 khoản 4 điểm b", domain := .bool }
  , { name := "dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18", source := "Điều 16 khoản 1", domain := .bool }
  , { name := "dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu", source := "Điều 16 khoản 2", domain := .bool }
  , { name := "thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia", source := "Điều 16 khoản 3", domain := .bool }
  , { name := "ap_dung_thanh_toan_khong_dung_tien_mat", source := "Điều 16 khoản 4", domain := .bool }
  , { name := "ruou_bia_khong_bao_dam_an_toan_thuc_pham", source := "Điều 32 khoản 4", domain := .bool }
  , { name := "ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat", source := "Điều 18", domain := .bool }
  , { name := "co_yeu_cau_cua_co_quan_co_tham_quyen", source := "Điều 32 khoản 2", domain := .bool }
  , { name := "co_so_ban_ruou_bia", source := "Điều 32 khoản 5 nhánh (i)", domain := .bool }
  , { name := "nghi_ngo_ve_do_tuoi_nguoi_mua", source := "Điều 32 khoản 5 nhánh (ii)", domain := .bool }
  , { name := "co_so_ban_ruou_bia_tieu_dung_tai_cho", source := "Điều 32 khoản 6", domain := .bool }
  , { name := "khach_hang_da_uong_ruou_bia", source := "Điều 32 khoản 6 nhánh (ii)", domain := .bool }
  , { name := "mo_moi_ke_tu_ngay_luat_co_hieu_luc", source := "Điều 32 khoản 7", domain := .bool }
  , { name := "trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te", source := "Điều 32 khoản 7", domain := .bool }
  , { name := "trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong", source := "Điều 32 khoản 7", domain := .bool }
  , { name := "co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem", source := "Điều 33 khoản 3 điểm a", domain := .bool }
  , { name := "nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau", source := "Điều 33 khoản 3 điểm a", domain := .bool } ]

def tP : AtomTable :=
  [ { name := "nhan_vien_ky_thuat_trinh_do_phu_hop", source := "Điều 15 khoản 1 điểm d", domain := .bool }
  , { name := "quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai", source := "Điều 12 khoản 2 điểm a", domain := .bool }
  , { name := "su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien", source := "Điều 12 khoản 2 điểm b", domain := .bool }
  , { name := "day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien", source := "Điều 15 khoản 1 điểm b", domain := .bool }
  , { name := "co_so_lan_can_danh_cho_nguoi_chua_du_18", source := "Điều 12 khoản 3 điểm d", domain := .bool } ]

def rS : List ReaderSpec :=
  [ ("tuoi_nguoi_nhan = chưa đủ 18 tuổi", 0, 0)
  , ("tuoi_nguoi_nhan = từ đủ 18 tuổi trở lên", 0, 1)
  , ("do_con = dưới 15 độ", 1, 0)
  , ("do_con = từ 15 độ trở lên", 1, 1)
  , ("tuoi_nguoi_uong = chưa đủ 18 tuổi", 2, 0)
  , ("tuoi_nguoi_uong = từ đủ 18 tuổi trở lên", 2, 1)
  , ("tuoi_nguoi_lao_dong = chưa đủ 18 tuổi", 3, 0)
  , ("tuoi_nguoi_lao_dong = từ đủ 18 tuổi trở lên", 3, 1)
  , ("nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5", 4, 1)
  , ("trong_gio_lam_viec_hoc_tap", 5, 1)
  , ("nghi_giua_gio_lam_viec_hoc_tap", 6, 1)
  , ("co_nong_do_con_trong_mau_hoac_hoi_tho", 7, 1)
  , ("thong_tin_khong_chinh_xac_sai_su_that", 8, 1)
  , ("nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham", 9, 1)
  , ("nguyen_lieu_khong_bao_dam_chat_luong", 10, 1)
  , ("nguyen_lieu_khong_ro_nguon_goc_xuat_xu", 11, 1)
  , ("ruou_bia_gia", 12, 1)
  , ("ruou_bia_nhap_lau", 13, 1)
  , ("ruou_bia_khong_bao_dam_chat_luong", 14, 1)
  , ("ruou_bia_khong_ro_nguon_goc_xuat_xu", 15, 1)
  , ("co_giay_phep_kinh_doanh_ruou", 16, 1)
  , ("dia_diem_co_so_y_te", 17, 1)
  , ("dia_diem_co_so_giao_duc", 18, 1)
  , ("dia_diem_cham_soc_vui_choi", 19, 1)
  , ("dia_diem_cai_nghien_giam_giu", 20, 1)
  , ("dia_diem_bao_tro_xa_hoi", 21, 1)
  , ("dia_diem_noi_lam_viec_co_quan", 22, 1)
  , ("dia_diem_duoc_phep_kinh_doanh", 23, 1)
  , ("trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc", 24, 1)
  , ("trong_thoi_gian_lam_viec_cua_co_quan_to_chuc", 25, 1)
  , ("noi_dung_khuyen_khich_uong_ruou_bia", 26, 1)
  , ("noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh", 27, 1)
  , ("su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao", 28, 1)
  , ("phuong_tien_quang_cao_la_phuong_tien_giao_thong", 29, 1)
  , ("phuong_tien_quang_cao_la_bao_noi_bao_hinh", 30, 1)
  , ("trong_khung_gio_18_den_21_gio", 31, 1)
  , ("quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai", 32, 1)
  , ("phuong_tien_quang_cao_ngoai_troi", 33, 1)
  , ("vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can", 34, 1)
  , ("co_so_lan_can_la_co_so_giao_duc", 35, 1)
  , ("co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi", 36, 1)
  , ("quang_cao_co_canh_bao_tac_hai_ruou_bia", 37, 1)
  , ("quang_cao_tren_moi_truong_dien_tu", 38, 1)
  , ("la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia", 39, 1)
  , ("chu_the_la_doanh_nghiep_thanh_lap_hop_phap", 40, 1)
  , ("bao_dam_dieu_kien_an_toan_thuc_pham", 41, 1)
  , ("bao_dam_dieu_kien_bao_ve_moi_truong", 42, 1)
  , ("muc_dich_kinh_doanh", 43, 1)
  , ("chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap", 44, 1)
  , ("chu_the_la_ho_gia_dinh_ca_nhan", 45, 1)
  , ("ban_cho_co_so_co_giay_phep_de_che_bien_lai", 46, 1)
  , ("co_dang_ky_kinh_doanh", 47, 1)
  , ("dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou", 48, 1)
  , ("dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18", 49, 1)
  , ("dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu", 50, 1)
  , ("thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia", 51, 1)
  , ("ap_dung_thanh_toan_khong_dung_tien_mat", 52, 1)
  , ("ruou_bia_khong_bao_dam_an_toan_thuc_pham", 53, 1)
  , ("ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat", 54, 1)
  , ("co_yeu_cau_cua_co_quan_co_tham_quyen", 55, 1)
  , ("co_so_ban_ruou_bia", 56, 1)
  , ("nghi_ngo_ve_do_tuoi_nguoi_mua", 57, 1)
  , ("co_so_ban_ruou_bia_tieu_dung_tai_cho", 58, 1)
  , ("khach_hang_da_uong_ruou_bia", 59, 1)
  , ("mo_moi_ke_tu_ngay_luat_co_hieu_luc", 60, 1)
  , ("trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te", 61, 1)
  , ("trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong", 62, 1)
  , ("co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem", 63, 1)
  , ("nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau", 64, 1) ]

def rP : List ReaderSpec :=
  [ ("nhan_vien_ky_thuat_trinh_do_phu_hop", 0, 1)
  , ("quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai", 1, 1)
  , ("su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien", 2, 1)
  , ("day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien", 3, 1)
  , ("co_so_lan_can_danh_cho_nguoi_chua_du_18", 4, 1) ]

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
  [ nrm "Điều 5:5.1" .prohibition "xui_giuc_ep_buoc_uong_ruou_bia" .tt [] "Điều 5 khoản 1" []
  , nrm "Điều 5:5.2" .prohibition "uong_ruou_bia" (.sit 4) [] "Điều 5 khoản 2" []
  , nrm "Điều 5:5.3" .prohibition "ban_ruou_bia" (.sit 0) [] "Điều 5 khoản 3" []
  , nrm "Điều 5:5.4" .prohibition "su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia" (.sit 6) [] "Điều 5 khoản 4" []
  , nrm "Điều 5:5.5" .prohibition "uong_ruou_bia" (.and (.sit 8) (.or (.sit 9) (.sit 10))) [] "Điều 5 khoản 5" []
  , nrm "Điều 5:5.6" .prohibition "dieu_khien_phuong_tien_giao_thong" (.sit 11) [] "Điều 5 khoản 6" []
  , nrm "Điều 5:5.7" .prohibition "quang_cao_ruou_bia" (.sit 3) [] "Điều 5 khoản 7" []
  , nrm "Điều 5:5.8" .prohibition "cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia" (.sit 12) [] "Điều 5 khoản 8" []
  , nrm "Điều 5:5.9.i" .prohibition "khuyen_mai_ruou_bia" (.sit 3) [] "Điều 5 khoản 9 nhánh (i)" []
  , nrm "Điều 5:5.9.ii" .prohibition "dung_ruou_bia_lam_qua_khuyen_mai" (.sit 3) [] "Điều 5 khoản 9 nhánh (ii)" []
  , nrm "Điều 5:5.10" .prohibition "su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia" (.or (.sit 13) (.or (.sit 14) (.sit 15))) [] "Điều 5 khoản 10" []
  , nrm "Điều 5:5.11.i" .prohibition "kinh_doanh_ruou_bia" (.not (.sit 20)) [] "Điều 5 khoản 11 nhánh (i)" []
  , nrm "Điều 5:5.11.ii" .prohibition "ban_ruou_bia_bang_may_tu_dong" .tt [] "Điều 5 khoản 11 nhánh (ii)" []
  , nrm "Điều 5:5.12" .prohibition "kinh_doanh_ruou_bia" (.or (.sit 16) (.or (.sit 17) (.or (.sit 18) (.sit 19)))) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.tang_tru" .prohibition "tang_tru_ruou_bia" (.or (.sit 16) (.or (.sit 17) (.or (.sit 18) (.sit 19)))) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.van_chuyen" .prohibition "van_chuyen_ruou_bia" (.or (.sit 16) (.or (.sit 17) (.or (.sit 18) (.sit 19)))) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.nhap_lau" .prohibition "nhap_lau_ruou_bia" (.sit 17) [] "Điều 5 khoản 12 nhánh (ii)" []
  , nrm "Điều 5:5.13" .prohibition "kinh_doanh_ruou_bia" (.sit 19) [] "Điều 5 khoản 13" []
  , nrm "Điều 10:10.1" .prohibition "uong_ruou_bia" (.sit 21) [] "Điều 10 khoản 1" []
  , nrm "Điều 10:10.2" .prohibition "uong_ruou_bia" (.and (.sit 22) (.sit 28)) [] "Điều 10 khoản 2" []
  , nrm "Điều 10:10.3" .prohibition "uong_ruou_bia" (.sit 23) [] "Điều 10 khoản 3" []
  , nrm "Điều 10:10.4" .prohibition "uong_ruou_bia" (.sit 24) [] "Điều 10 khoản 4" []
  , nrm "Điều 10:10.5" .prohibition "uong_ruou_bia" (.sit 25) [] "Điều 10 khoản 5" []
  , nrm "Điều 10:10.6" .prohibition "uong_ruou_bia" (.and (.sit 26) (.sit 29)) [(.sit 27)] "Điều 10 khoản 6" []
  , nrm "Điều 10:10.7" .prohibition "uong_ruou_bia" (.sit 21) [] "Điều 10 khoản 7" []
  , nrm "Điều 12:12.1" .obligation "quang_cao_ruou_bia" .tt [] "Điều 12 khoản 1" []
  , nrm "Điều 12:12.2.a" .prohibition "quang_cao_ruou_bia" (.or (.sit 30) (.or (.sit 31) (.param 1))) [] "Điều 12 khoản 2 điểm a" []
  , nrm "Điều 12:12.2.b" .prohibition "quang_cao_ruou_bia" (.or (.sit 32) (.param 2)) [] "Điều 12 khoản 2 điểm b" []
  , nrm "Điều 12:12.3.a" .prohibition "quang_cao_ruou_bia" (.or (.sit 33) (.or (.sit 34) (.or (.and (.sit 35) (.not (.or (.sit 36) (.param 0)))) (.or .ff .tt)))) [(.sit 36), (.param 0)] "Điều 12 khoản 3 điểm c" []
  , nrm "Điều 12:12.3.b" .prohibition "quang_cao_ruou_bia" (.sit 37) [(.and (.sit 38) (.or (.sit 39) (.sit 40)))] "Điều 12 khoản 3 điểm d" []
  , nrm "Điều 12:12.4" .obligation "quang_cao_ruou_bia" (.not (.sit 41)) [] "Điều 12 khoản 4" []
  , nrm "Điều 12:12.5" .obligation "quang_cao_ruou_bia" (.sit 42) [] "Điều 12 khoản 5" []
  , nrm "Điều 12:12.6" .obligation "quang_cao_ruou_bia" (.not (.sit 41)) [] "Điều 12 khoản 6" []
  , nrm "Điều 13:13.intro" .obligation "quang_cao_ruou_bia" .tt [] "Điều 13" ["Điều 12"]
  , nrm "Điều 13:13.1" .prohibition "quang_cao_ruou_bia" .tt [(.sit 43)] "Điều 13 khoản 1" []
  , nrm "Điều 13:13.2" .prohibition "quang_cao_ruou_bia" .tt [(.sit 43)] "Điều 13 khoản 2" []
  , nrm "Điều 14:14.1" .obligation "tai_tro_bang_san_pham_ruou_bia" .ff [] "Điều 14" []
  , nrm "Điều 15:15.1.a" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 44) (.and (.param 3) (.and (.sit 45) (.and (.sit 46) (.param 0)))))) [] "Điều 15 khoản 1 điểm a" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.a.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 44) (.and (.param 3) (.and (.sit 45) (.and (.sit 46) (.param 0))))) [] "Điều 15 khoản 1 điểm a" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.b" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 44) (.and (.param 3) (.and (.sit 45) (.and (.sit 46) (.param 0)))))) [] "Điều 15 khoản 1 điểm b" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.b.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 44) (.and (.param 3) (.and (.sit 45) (.and (.sit 46) (.param 0))))) [] "Điều 15 khoản 1 điểm b" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.c" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 44) (.and (.param 3) (.and (.sit 45) (.and (.sit 46) (.param 0)))))) [] "Điều 15 khoản 1 điểm c" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.c.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 44) (.and (.param 3) (.and (.sit 45) (.and (.sit 46) (.param 0))))) [] "Điều 15 khoản 1 điểm c" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.d" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 44) (.and (.param 3) (.and (.sit 45) (.and (.sit 46) (.param 0)))))) [] "Điều 15 khoản 1 điểm d" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.d.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 44) (.and (.param 3) (.and (.sit 45) (.and (.sit 46) (.param 0))))) [] "Điều 15 khoản 1 điểm d" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.2.a" .prohibition "cap_phep_san_xuat_ruou_thu_cong" (.not (.and (.sit 48) (.sit 47))) [] "Điều 15 khoản 2 điểm a" ["Điều 15 khoản 2"]
  , nrm "Điều 15:15.2.a.p" .permission "cap_phep_san_xuat_ruou_thu_cong" (.and (.sit 48) (.sit 47)) [] "Điều 15 khoản 2 điểm a" ["Điều 15 khoản 2"]
  , nrm "Điều 15:15.2.b" .prohibition "cap_phep_san_xuat_ruou_thu_cong" (.not (.and (.sit 48) (.and (.sit 47) (.sit 45)))) [] "Điều 15 khoản 2 điểm b" ["Điều 15 khoản 2"]
  , nrm "Điều 15:15.2.b.p" .permission "cap_phep_san_xuat_ruou_thu_cong" (.and (.sit 48) (.and (.sit 47) (.sit 45))) [] "Điều 15 khoản 2 điểm b" ["Điều 15 khoản 2"]
  , nrm "Điều 15:15.3.a" .prohibition "san_xuat_ruou_thu_cong" (.not (.and (.sit 49) (.and (.sit 50) (.param 4)))) [] "Điều 15 khoản 3 điểm a" ["Điều 15 khoản 3"]
  , nrm "Điều 15:15.3.a.p" .permission "san_xuat_ruou_thu_cong" (.and (.sit 49) (.and (.sit 50) (.param 4))) [] "Điều 15 khoản 3 điểm a" ["Điều 15 khoản 3"]
  , nrm "Điều 15:15.3.b" .prohibition "san_xuat_ruou_thu_cong" (.not (.and (.sit 49) (.and (.sit 50) (.and (.param 4) (.sit 45))))) [] "Điều 15 khoản 3 điểm b" ["Điều 15 khoản 3"]
  , nrm "Điều 15:15.3.b.p" .permission "san_xuat_ruou_thu_cong" (.and (.sit 49) (.and (.sit 50) (.and (.param 4) (.sit 45)))) [] "Điều 15 khoản 3 điểm b" ["Điều 15 khoản 3"]
  , nrm "Điều 15:15.4.a" .prohibition "cap_phep_mua_ban_ruou" (.not (.and (.sit 51) .ff)) [] "Điều 15 khoản 4 điểm a" ["Điều 15 khoản 4"]
  , nrm "Điều 15:15.4.a.p" .permission "cap_phep_mua_ban_ruou" (.and (.sit 51) .ff) [] "Điều 15 khoản 4 điểm a" ["Điều 15 khoản 4"]
  , nrm "Điều 15:15.4.b" .prohibition "cap_phep_mua_ban_ruou" (.not (.and (.sit 51) (.sit 52))) [] "Điều 15 khoản 4 điểm b" ["Điều 15 khoản 4"]
  , nrm "Điều 15:15.4.b.p" .permission "cap_phep_mua_ban_ruou" (.and (.sit 51) (.sit 52)) [] "Điều 15 khoản 4 điểm b" ["Điều 15 khoản 4"]
  , nrm "Điều 15:15.5" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 15 khoản 5" []
  , nrm "Điều 16:16.1" .prohibition "ban_ruou_bia" (.not (.and (.sit 53) (.and (.sit 54) (.sit 55)))) [] "Điều 16 khoản 1" ["Điều 16 khoản 3"]
  , nrm "Điều 16:16.2" .prohibition "ban_ruou_bia" (.not (.sit 54)) [] "Điều 16 khoản 2" []
  , nrm "Điều 16:16.3" .prohibition "ban_ruou_bia" (.not (.sit 55)) [] "Điều 16 khoản 3" []
  , nrm "Điều 16:16.4" .prohibition "ban_ruou_bia" (.not (.sit 56)) [] "Điều 16 khoản 4" []
  , nrm "Điều 17:17.1" .obligation "san_xuat_ruou_thu_cong" (.and (.sit 49) (.not (.sit 47))) [] "Điều 17 khoản 1" ["Điều 17 khoản 2"]
  , nrm "Điều 17:17.2" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 17 khoản 2" []
  , nrm "Điều 18:18.1" .obligation "ban_ruou_bia" (.and (.sit 58) (.and (.sit 18) (.sit 57))) [] "Điều 18" []
  , nrm "Điều 19:19.1" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 1" []
  , nrm "Điều 19:19.2" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 2" []
  , nrm "Điều 19:19.3" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 3" []
  , nrm "Điều 19:19.4" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 4" []
  , nrm "Điều 19:19.5" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 5" []
  , nrm "Điều 19:19.6" .prohibition "ban_ruou_bia" (.and (.sit 26) (.not (.sit 27))) [] "Điều 19 khoản 6" []
  , nrm "Điều 20:20.1" .prohibition "ban_ruou_bia" (.and (.sit 16) (.and (.sit 18) (.and (.sit 57) (.and (.sit 17) (.sit 19))))) [] "Điều 20 khoản 1" []
  , nrm "Điều 20:20.2" .obligation "phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau" .tt [] "Điều 20 khoản 2" []
  , nrm "Điều 20:20.3" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 20 khoản 3" []
  , nrm "Điều 21:21.1" .prohibition "uong_ruou_bia" (.and (.sit 22) (.sit 29)) [] "Điều 21 khoản 1" []
  , nrm "Điều 21:21.2" .obligation "thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia" .tt [] "Điều 21 khoản 2" []
  , nrm "Điều 21:21.3" .obligation "cap_phep_san_xuat_ruou_cong_nghiep" .tt [] "Điều 21 khoản 3" []
  , nrm "Điều 21:21.4" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 21 khoản 4" []
  , nrm "Điều 32:32.1" .obligation "tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham" .tt [] "Điều 32 khoản 1" ["Điều 5 khoản 3", "Điều 19", "Điều 5 khoản 7", "Điều 5 khoản 8", "Điều 5 khoản 9", "Điều 5 khoản 10", "Điều 5 khoản 11", "Điều 5 khoản 12"]
  , nrm "Điều 32:32.2" .obligation "cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan" (.sit 59) [] "Điều 32 khoản 2" []
  , nrm "Điều 32:32.3" .prohibition "su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia" (.sit 6) [] "Điều 32 khoản 3" []
  , nrm "Điều 32:32.4" .obligation "thu_hoi_xu_ly_ruou_bia" (.and (.sit 18) (.sit 57)) [] "Điều 32 khoản 4" []
  , nrm "Điều 32:32.5.i" .obligation "niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18" (.sit 60) [] "Điều 32 khoản 5 nhánh (i)" []
  , nrm "Điều 32:32.5.ii" .permission "ban_ruou_bia" (.and (.sit 60) (.sit 61)) [] "Điều 32 khoản 5 nhánh (ii)" []
  , nrm "Điều 32:32.6.i" .obligation "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien" (.sit 62) [] "Điều 32 khoản 6 nhánh (i)" []
  , nrm "Điều 32:32.6.ii" .obligation "ho_tro_khach_hang_su_dung_phuong_tien_cong_cong" (.and (.sit 62) (.sit 63)) [] "Điều 32 khoản 6 nhánh (ii)" []
  , nrm "Điều 32:32.7" .prohibition "mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho" (.and (.sit 64) (.or (.sit 65) (.sit 66))) [] "Điều 32 khoản 7" []
  , nrm "Điều 33:33.1" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 33 khoản 1" []
  , nrm "Điều 33:33.1.b" .obligation "to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec" .tt [] "Điều 33 khoản 1" []
  , nrm "Điều 33:33.2" .obligation "tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24" .tt [] "Điều 33 khoản 2" []
  , nrm "Điều 33:33.3.a" .obligation "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien" (.and (.sit 67) (.not (.sit 68))) [] "Điều 33 khoản 3 điểm a" []
  , nrm "Điều 33:33.3.a.refuse" .obligation "tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham" (.sit 68) [] "Điều 33 khoản 3 điểm a" []
  , nrm "Điều 33:33.3.b" .obligation "to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem" .tt [] "Điều 33 khoản 3 điểm b" []
  , nrm "Điều 34:34.1" .obligation "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia" (.and (.sit 0) (.sit 26)) [] "Điều 34 khoản 1" ["Điều 34 khoản 3"]
  , nrm "Điều 34:34.2" .obligation "huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien" (.sit 26) [] "Điều 34 khoản 2" ["Điều 34 khoản 3"]
  , nrm "Điều 34:34.3" .obligation "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia" (.sit 26) [] "Điều 34 khoản 3" [] ]

def notEncoded : List (String × String) :=
  [ ("Điều 5 khoản 11 nhánh (i)", "Khoản này liệt kê hai hành vi: 'không có giấy phép hoặc không đăng ký' và 'bán bằng máy tự động'. Mục 5.11.i mã hóa phần 'không có giấy phép' (sử dụng act kinh_doanh_ruou_bia). Mục 5.11.ii mã hóa phần 'bán bằng máy tự động'. Việc tách biệt này là cần thiết để kiểm tra từng vi phạm cụ thể, mặc dù chúng nằm trong cùng một câu văn.")
  , ("Điều 10 khoản 7", "Cụm «theo quy định của Chính phủ» dẫn chiếu văn bản khác, không có trong phạm vi mã hóa hiện tại; nội dung cụ thể được ghi nhận trong assumptions.")
  , ("Điều 12 khoản 3 điểm c", "Đoạn trích dẫn trong luật bao gồm cả các ngoại lệ (trừ trường hợp...), nhưng lược đồ JSON yêu cầu mỗi norm phải có một điều kiện rõ ràng. Việc mã hóa này gộp điều cấm và ngoại lệ vào cùng một mục với logic phức tạp trong 'exceptions' hoặc cần tách thành nhiều mục nếu muốn chi tiết hơn, tuy nhiên để tuân thủ quy tắc 'quote nguyên văn', tôi đã đưa toàn bộ câu vào source và xử lý logic ngoại lệ trong phần condition/exceptions. Tuy nhiên, do giới hạn độ dài quote và yêu cầu quote nguyên văn của đơn vị nguồn (cả câu trừ...), việc tách biệt điều cấm thuần túy là không thể nếu giữ nguyên quote. Do đó, đây là một trường hợp cần sự cân nhắc đặc biệt: norm này thực chất là lệnh cấm với ngoại lệ.")
  , ("Điều 15 khoản 1", "Các điểm a, b, c, d được mã hóa thành các mục riêng biệt trong 'norms' để phản ánh rõ ràng từng điều kiện bắt buộc.")
  , ("Điều 15 khoản 2", "Các điểm a, b được mã hóa thành các mục riêng biệt trong 'norms'.")
  , ("Điều 15 khoản 3", "Các điểm a, b được mã hóa thành các mục riêng biệt trong 'norms'. Lưu ý: Điều kiện 'bán cho cơ sở có giấy phép sản xuất rượu để chế biến lại' được biểu diễn bằng tham số mở 'ban_cho_co_so_co_giay_phep_de_che_bien_lai' và 'co_hop_dong_mua_ban_voi_co_so_co_giay_phep'.")
  , ("Điều 15 khoản 4", "Các điểm a, b được mã hóa thành các mục riêng biệt trong 'norms'. Lưu ý: Điều kiện 'đăng ký kinh doanh' được biểu diễn bằng tham số mở 'co_dang_ky_kinh_doanh'.")
  , ("Điều 15 khoản 5", "Được mã hóa thành một nghĩa vụ (obligation) của Chính phủ để quy định chi tiết, không phải là điều kiện cấp phép trực tiếp cho chủ thể kinh doanh.")
  , ("Điều 18", "Đoạn dẫn trong văn bản chỉ nêu nguyên tắc chung về việc bảo đảm chất lượng, an toàn thực phẩm. Không có các quy định cụ thể nào khác (như điều kiện cấp phép, hạn chế địa điểm...) được cung cấp trong đoạn trích này để mã hóa thành các norm riêng biệt hoặc not_encoded.")
  , ("Điều 34 khoản 1", "Phần 'các thành viên khác trong gia đình hạn chế uống rượu, bia' và 'động viên, giúp đỡ người nghiện rượu, bia trong gia đình cai nghiện rượu, bia' được coi là các nghĩa vụ nội bộ hoặc khuyến khích không phải là hành vi pháp lý có thể kiểm tra tự động bằng act/situation hiện có trong bảng thuật ngữ. Chúng đã được gộp vào assumptions hoặc bỏ qua để tuân thủ quy tắc chỉ mã hóa hành vi cụ thể.") ]

def acts : List Act := ["ban_ruou_bia", "ban_ruou_bia_bang_may_tu_dong", "cap_phep_mua_ban_ruou", "cap_phep_san_xuat_ruou_cong_nghiep", "cap_phep_san_xuat_ruou_thu_cong", "cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan", "cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia", "dieu_khien_phuong_tien_giao_thong", "dung_ruou_bia_lam_qua_khuyen_mai", "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia", "ho_tro_khach_hang_su_dung_phuong_tien_cong_cong", "huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien", "khuyen_mai_ruou_bia", "kinh_doanh_ruou_bia", "mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho", "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien", "nhap_lau_ruou_bia", "niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18", "phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau", "quang_cao_ruou_bia", "san_xuat_ruou_thu_cong", "su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia", "su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia", "su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia", "tai_tro_bang_san_pham_ruou_bia", "tang_tru_ruou_bia", "tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24", "thu_hoi_xu_ly_ruou_bia", "thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia", "to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem", "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia", "to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec", "tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham", "uong_ruou_bia", "van_chuyen_ruou_bia", "xui_giuc_ep_buoc_uong_ruou_bia"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
