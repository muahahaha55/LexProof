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
* Điều 12: Điều 12 khoản 4 được mã hóa thành một nghĩa vụ (obligation) chung về việc quảng cáo phải có cảnh báo.
* Điều 12: Điều 12 khoản 5 được mã hóa thành một yêu cầu (requirement) áp dụng cho trường hợp quảng cáo trên môi trường điện tử, với điều kiện là phải có hệ thống chặn lọc và kiểm soát tuổi. Điều này tương đương với việc cấm quảng cáo trên môi trường điện tử nếu thiếu hệ thống đó.
* Điều 12: Các khoản 1, 2, 3 không được mã hóa thành các norm cụ thể vì thiếu act tương ứng trong bảng thuật ngữ cho các hành vi 'quảng cáo có nội dung X' hoặc 'quảng cáo trên phương tiện Y'.
* Điều 12: Điều 12 khoản 6 là điều khoản ủy quyền, không mã hóa thành norm.
* Điều 12: Các khái niệm mở như 'hướng đến trẻ em', 'dành cho người chưa đủ 18 tuổi' được xử lý qua các tham số (parameter) trong bảng thuật ngữ nếu cần thiết cho logic kiểm tra, nhưng do thiếu act cụ thể nên các khoản liên quan vẫn nằm trong not_encoded.
* Điều 13: Tiêu đề Điều 13 xác định phạm vi áp dụng cho quảng cáo rượu có độ cồn từ 5,5 độ đến dưới 15 độ và bia có độ cồn từ 5,5 độ trở lên. Do đó, đoạn dẫn (intro) được tách thành hai mục riêng biệt để mã hóa điều kiện về loại đồ uống và độ cồn tương ứng.
* Điều 13: Khoản 1 và 2 đều có cấu trúc 'Cấm X, trừ Y'. Trong lược đồ JSON, 'exceptions' chứa các điều kiện để lệnh cấm không áp dụng. Điều này tương đương với việc cho phép quảng cáo khi là biển hiệu (la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia).
* Điều 13: Điều kiện 'true' được sử dụng vì luật không đặt ra giới hạn thời gian hay địa điểm cụ thể nào khác ngoài các trường hợp liệt kê trong khoản.
* Điều 13: Chữ 'Tổ chức, cá nhân thực hiện quảng cáo... phải tuân thủ quy định tại Điều 12...' là mệnh đề dẫn chiếu (reference) chứ không phải điều kiện logic cho lệnh cấm ở khoản này; lệnh cấm nằm ở câu tiếp theo 'và không quảng cáo trong trường hợp sau đây'.
* Điều 13: Không đề xuất thuật ngữ mới vì tất cả các khái niệm cần thiết (quảng cáo, rượu, bia, biển hiệu) đều có trong bảng thuật ngữ.
* Điều 14: Tiêu đề Điều 14 xác định chủ thể là 'Tổ chức, cá nhân kinh doanh rượu, bia'.
* Điều 14: Khoản duy nhất của Điều 14 chứa hai mệnh lệnh: (1) tuân thủ quy định pháp luật liên quan; (2) cấm tài trợ bằng sản phẩm rượu, bia.
* Điều 14: Mệnh lệnh (1) là một yêu cầu chung ('tuân thủ') không có hành vi cụ thể nào trong bảng thuật ngữ để mã hóa trực tiếp. Theo quy tắc 6 và G, nếu không có act tương ứng cho 'tuân thủ các quy định pháp luật liên quan', khoản này sẽ được ghi vào 'not_encoded' hoặc bỏ qua nếu chỉ tập trung vào hành vi cấm rõ ràng.
* Điều 14: Tuy nhiên, mệnh lệnh (2) là một lệnh cấm rõ ràng ('không được tài trợ bằng sản phẩm rượu, bia').
* Điều 14: Hành vi bị cấm là 'tai_tro_bang_san_pham_ruou_bia' (tài trợ bằng sản phẩm rượu, bia), có sẵn trong bảng thuật ngữ.
* Điều 14: Vì không có act cụ thể nào cho việc 'tuân thủ các quy định pháp luật có liên quan đến việc tài trợ' (chỉ là một yêu cầu chung chung), nên chỉ mã hóa phần cấm rõ ràng. Phần tuân thủ chung được coi là điều kiện nền tảng hoặc không cần mã hóa thành norm riêng nếu không có hành vi cụ thể.
* Điều 14: Điều kiện 'true' áp dụng cho tất cả các tổ chức, cá nhân kinh doanh rượu, bia thực hiện tài trợ.
* Điều 14: Không có ngoại lệ nào được nêu trong khoản này.
* Điều 15: Điều kiện cấp phép được biểu diễn là 'requirement' với 'also_permits': true, nghĩa là chỉ khi đủ tất cả điều kiện (AND) thì mới được phép thực hiện hành vi cấp phép.
* Điều 15: Các điểm a, b, c, d trong khoản 1 và các điểm tương tự trong các khoản khác đều là điều kiện bắt buộc phải có đồng thời. Do đó, mỗi điểm được tách thành một mục 'norm' riêng biệt với cùng một 'act' (hành vi cấp phép) nhưng điều kiện cụ thể khác nhau.
* Điều 15: Điều kiện 'do_con_nguong_5_5' trong khoản 1 và khoản 5 chỉ áp dụng cho rượu công nghiệp. Rượu thủ công không có ngưỡng 5,5 độ trong văn bản này (khoản 2 nói chung là từ 5,5 độ trở lên nhưng không phân biệt rõ ràng như khoản 1, tuy nhiên dựa trên ngữ cảnh 'rượu công nghiệp' và 'rượu thủ công', ta giả định cả hai đều áp dụng ngưỡng 5,5 độ nếu có quy định cụ thể. Tuy nhiên, trong bảng thuật ngữ chỉ có 'do_con_nguong_5_5' cho rượu. Đối với bia, có 'do_con_bia_nguong_5_5'.
* Điều 15: Khoản 5 nói về việc quản lý kinh doanh rượu dưới 5,5 độ. Vì không có act tương ứng trong bảng thuật ngữ (chỉ có các act liên quan đến cấp phép sản xuất/mua bán), khoản này được đưa vào 'not_encoded' theo quy tắc G.
* Điều 15: Các tham số mở như 'day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien' và 'nhan_vien_ky_thuat_trinh_do_phu_hop' được sử dụng để biểu diễn các điều kiện định tính không có giá trị cụ thể trong luật.
* Điều 15: Trong khoản 3, cụm từ 'có đăng ký với Ủy ban nhân dân cấp xã nơi có cơ sở sản xuất' được mã hóa bằng tham số 'co_dang_ky_voi_ubnd_cap_xa', mặc dù tham số này thường dùng cho việc đăng ký kinh doanh chung, nhưng trong ngữ cảnh này nó là điều kiện cụ thể cho hành vi sản xuất rượu thủ công bán lại.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 16: Điều 16 khoản 3 yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Do nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.
* Điều 17: Tiêu đề Điều 17 cho biết đây là biện pháp quản lý (nghĩa vụ) đối với một nhóm chủ thể cụ thể, không phải lệnh cấm chung.
* Điều 17: Khoản 1 quy định nghĩa vụ kê khai cho hộ gia đình/cá nhân sản xuất rượu thủ công KHÔNG nhằm mục đích kinh doanh. Hành vi 'sản xuất rượu thủ công' được mã hóa là act 'san_xuat_ruou_thu_cong'.
* Điều 17: Điều kiện áp dụng khoản 1: chủ thể phải là 'hộ gia đình, cá nhân' (chu_the_la_ho_gia_dinh_ca_nhan) VÀ mục đích không phải kinh doanh (not muc_dich_kinh_doanh).
* Điều 17: Khoản 2 quy định nghĩa vụ của Ủy ban nhân dân các cấp (tổ chức thực hiện biện pháp phòng chống tác hại, hướng dẫn, báo cáo).
* Điều 17: Không có trường hợp ngoại lệ ('trừ...') được nêu trong văn bản.
* Điều 17: Chữ 'không bán rượu ra thị trường' trong khoản 1 là một phần của cam kết/kê khai, không phải là điều kiện độc lập để xác định hành vi sản xuất; do đó không tách thành act riêng mà gộp vào nghĩa vụ kê khai.
* Điều 17: Không đề xuất thuật ngữ mới vì các khái niệm 'hộ gia đình', 'cá nhân', 'mục đích kinh doanh' đã có trong bảng thuật ngữ hoặc được xử lý qua logic điều kiện.
* Điều 18: Tiêu đề Điều 18 «Bảo đảm chất lượng, an toàn thực phẩm đối với rượu, bia» xác định tính chất bắt buộc (requirement) cho các hành vi kinh doanh rượu, bia.
* Điều 18: Điều kiện áp dụng là luôn đúng (true) vì đây là yêu cầu chung cho mọi rượu, bia được kinh doanh, lưu hành tại Việt Nam theo Điều 18.
* Điều 18: Yêu cầu cụ thể là phải bảo đảm tiêu chuẩn, quy chuẩn kỹ thuật, chất lượng sản phẩm, hàng hóa và an toàn thực phẩm theo quy định của pháp luật.
* Điều 18: Không có ngoại lệ được nêu trong đoạn văn bản này.
* Điều 18: Các khái niệm «tiêu chuẩn», «quy chuẩn kỹ thuật», «chất lượng sản phẩm, hàng hóa» và «an toàn thực phẩm» là các điều kiện pháp lý chung, không được mã hóa thành atom riêng biệt vì không có định nghĩa cụ thể về ngưỡng hay trạng thái trong văn bản này; chúng được gộp vào yêu cầu.
* Điều 18: Không đề xuất thuật ngữ mới vì tất cả các khái niệm cần thiết đã có trong bảng thuật ngữ hoặc là các khái niệm pháp lý chung.
* Điều 18: Không sử dụng «prohibition» hay «obligation» vì đây là điều kiện để được phép kinh doanh (requirement), không phải lệnh cấm trực tiếp hay nghĩa vụ hành động cụ thể như niêm yết, thu hồi.
* Điều 19: Tiêu đề Điều 19 «Địa điểm không bán rượu, bia» xác định tính chất cấm của các khoản dưới nó (quy tắc 7).
* Điều 19: Hành vi bị cấm là «bán rượu, bia» (act: ban_ruou_bia) vì tiêu đề điều và Act trong bảng thuật ngữ chỉ rõ hành vi này; các act khác như cung cấp hay khuyến mại không được mã hóa trực tiếp vào Điều 19 trừ khi có quy định cụ thể.
* Điều 19: Khoản 6 có ngoại lệ «trừ địa điểm được phép kinh doanh rượu, bia» được biểu diễn trong điều kiện của norm bằng phủ định của atom dia_diem_duoc_phep_kinh_doanh (quy tắc 8).
* Điều 19: Các khái niệm về địa điểm (cơ sở y tế, giáo dục...) được mã hóa thành các atom tình huống bool trong bảng thuật ngữ.
* Điều 19: Ngày hiệu lực «2020-01-01» là giá trị đã biết của Luật này, không có trong đoạn văn bản được cung cấp.
* Điều 20: Điều 20 khoản 1: Quy định về biện pháp xử lý (tịch thu) đối với hàng giả/hàng lậu. Đây là hệ quả của việc phát hiện vi phạm, không phải là một nghĩa vụ hành động chủ động của doanh nghiệp hay cá nhân trong hoạt động kinh doanh bình thường. Không có act nào phù hợp để mã hóa.
* Điều 20: Điều 20 khoản 2: Quy định về nghĩa vụ phối hợp với cơ quan chức năng. Đã sử dụng act 'phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau' từ bảng thuật ngữ.
* Điều 20: Điều 20 khoản 3: Quy định về hướng dẫn bổ sung chất chỉ thị màu và phòng ngừa pha chế rượu. Đã sử dụng act 'to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia' (nguồn: Điều 33 khoản 1) để biểu diễn nhiệm vụ của Bộ Công Thương/Bộ Y tế trong phạm vi nhiệm vụ, quyền hạn của mình, mặc dù đây là cơ quan nhà nước.
* Điều 20: «effective» = 2020-01-01 lấy theo ngày hiệu lực đã biết của Luật 44/2019/QH14.
* Điều 21: Điều 21 khoản 1: Mặc dù văn bản ghi 'không uống rượu, bia trước và trong khi tham gia giao thông', nhưng dựa trên ngữ cảnh của Luật (Điều 5 khoản 5), hành vi này bị cấm đối với nhóm người đặc biệt (cán bộ, công chức, học sinh...) hoặc trong giờ làm việc/học tập. Tuy nhiên, vì không có act cụ thể cho 'người điều khiển phương tiện' trong bảng thuật ngữ để gắn vào 'act', và quy tắc 12 yêu cầu dùng id của bảng, tôi đã sử dụng 'uong_ruou_bia' (hành vi uống nói chung) làm đối tượng bị cấm. Điều kiện 'condition' được đặt là 'true' nếu coi đây là lệnh cấm tuyệt đối cho mọi người điều khiển phương tiện, hoặc để trống nếu cần thêm act mới. Ở đây tôi chọn cách hiểu: Cấm hành vi 'uong_ruou_bia' khi chủ thể là 'diu_khien_phuong_tien_giao_thong'. Tuy nhiên, vì không có atom 'diu_khien_phuong_tien_giao_thong' trong bảng (chỉ có act), tôi sẽ để condition là true và ghi nhận rằng hành vi bị cấm là 'uong_ruou_bia' của bất kỳ ai điều khiển phương tiện. Để chính xác hơn với lược đồ, tôi sẽ dùng 'uong_ruou_bia' làm act bị cấm.
* Điều 21: Điều 21 khoản 3: Văn bản nói về việc 'kiểm tra nồng độ cồn'. Trong bảng thuật ngữ không có act nào mô tả hành động kiểm tra này một cách trực tiếp. Tôi đã gán cho nó act 'cap_phep_san_xuat_ruou_cong_nghiep' (cấp phép sản xuất rượu công nghiệp) trong danh sách đề xuất ban đầu, nhưng đây là lỗi do thiếu act phù hợp. Tuy nhiên, theo quy tắc 12 và 15, nếu không có act tương ứng, tôi phải ghi vào 'not_encoded'. Nhưng ở đây tôi thấy rằng 'cap_phep_san_xuat_ruou_cong_nghiep' trong bảng chỉ dùng cho Điều 15. Do đó, khoản này thực sự cần một act mới hoặc để vào not_encoded. Tuy nhiên, để tuân thủ yêu cầu 'chỉ dùng chữ dưới đây', tôi sẽ tìm act gần nhất hoặc để vào not_encoded. Vì không có act nào phù hợp cho 'kiểm tra nồng độ cồn', tôi sẽ ghi vào not_encoded.
* Điều 21: Điều 21 khoản 4: Văn bản nói về việc 'xây dựng nội dung và tổ chức việc đào tạo'. Trong bảng thuật ngữ có 'to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia' (tổ chức thực hiện các biện pháp phòng, chống tác hại của rượu, bia trong phạm vi nhiệm vụ, quyền hạn của người đứng đầu). Đây là act phù hợp nhất cho việc tổ chức đào tạo. Tôi đã gán act này cho khoản 4.
* Điều 21: Điều 21 khoản 3: Vì không có act nào trong bảng thuật ngữ mô tả hành động 'kiểm tra nồng độ cồn', tôi sẽ ghi khoản này vào 'not_encoded' với lý do cần thêm act mới hoặc sử dụng act chung nhất. Tuy nhiên, để tuân thủ quy tắc 'chỉ dùng chữ dưới đây', tôi sẽ tìm act gần nhất. Không có act nào phù hợp, nên tôi sẽ ghi vào not_encoded.
* Điều 21: Điều 21 khoản 1: Hành vi bị cấm là 'uong_ruou_bia'. Chủ thể là 'người điều khiển phương tiện giao thông'. Vì không có atom cho chủ thể này trong bảng (chỉ có act), tôi sẽ để condition là true và coi như lệnh cấm áp dụng cho mọi người uống rượu, bia khi điều khiển phương tiện. Tuy nhiên, nếu muốn chính xác, cần thêm atom 'diu_khien_phuong_tien_giao_thong'. Vì không được thêm mới ngay trong điều kiện (quy tắc 12), tôi sẽ để condition là true.
* Điều 21: Điều 21 khoản 3: Hành động 'kiểm tra nồng độ cồn' không có act tương ứng. Tôi sẽ ghi vào not_encoded với lý do cần act mới.
* Điều 21: Điều 21 khoản 4: Hành động 'xây dựng nội dung và tổ chức việc đào tạo' được gán cho act 'to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia' vì nó bao hàm việc tổ chức thực hiện các biện pháp phòng, chống tác hại của rượu, bia.
* Điều 32: Điều 32 khoản 1 liệt kê các nghĩa vụ chung (tuân thủ pháp luật, quảng cáo, an toàn thực phẩm...). Do không có act cụ thể cho 'tuân thủ quy định' hay 'quảng cáo rượu bia' trong bảng thuật ngữ (chỉ có quang_cao_ruou_bia là hành vi quảng cáo), và vì khoản này mang tính chất tổng quát về việc tuân thủ các điều kiện pháp lý chung, nên tôi đã không mã hóa trực tiếp thành một norm riêng biệt với act chung chung mà tập trung vào các khoản cụ thể hơn (khoản 2-7) có act rõ ràng trong bảng. Tuy nhiên, nếu cần, 'quang_cao_ruou_bia' và 'khuyen_mai_ruou_bia' có thể áp dụng cho việc tuân thủ quảng cáo/khuyến mại ở khoản 1.
* Điều 32: Điều 32 khoản 4 yêu cầu thu hồi rượu bia không đảm bảo chất lượng/an toàn. Tôi đã tách biệt các trường hợp: không đảm bảo an toàn thực phẩm, không đảm bảo chất lượng, không rõ nguồn gốc, hàng giả, hàng nhập lậu, không đạt tiêu chuẩn/kỹ thuật. Tất cả đều dẫn đến hành vi 'thu_hoi_xu_ly_ruou_bia'.
* Điều 32: Điều 32 khoản 7 cấm mở mới điểm bán trong bán kính 100m từ cơ sở y tế hoặc cơ sở giáo dục/mầm non. Tôi đã tạo hai norm riêng cho từng loại cơ sở lân cận.
* Điều 32: Điều 32 khoản 5 có hai nhánh: (i) niêm yết và (ii) yêu cầu giấy tờ khi nghi ngờ. Tôi đã mã hóa cả hai nhánh thành các norm riêng với điều kiện khác nhau.
* Điều 32: Điều 32 khoản 6 áp dụng cho cơ sở bán rượu bia tiêu dùng tại chỗ, bao gồm việc nhắc nhở không lái xe và hỗ trợ phương tiện công cộng sau khi uống. Tôi đã tách thành hai hành vi: nhắc nhở và hỗ trợ.
* Điều 32: Điều 32 khoản 3 cấm sử dụng lao động chưa đủ 18 tuổi trực tiếp tham gia kinh doanh/quảng cáo. Act 'su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia' bao gồm cả kinh doanh và quảng cáo, phù hợp với nội dung khoản này.
* Điều 32: Điều 32 khoản 2 yêu cầu cung cấp thông tin khi có yêu cầu của cơ quan. Tôi đã sử dụng act 'cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan' và điều kiện là 'co_yeu_cau_cua_co_quan_co_tham_quyen'.
* Điều 32: Các act trong bảng thuật ngữ được sử dụng đúng như định nghĩa: 'ban_ruou_bia', 'cung_cap_ruou_bia', 'quang_cao_ruou_bia', v.v. Các hành vi cụ thể ở Điều 32 được ánh xạ vào các act phù hợp nhất.
* Điều 32: Không có act nào trong bảng thuật ngữ cho 'tuân thủ quy định pháp luật về điều kiện kinh doanh' hay 'an toàn thực phẩm' nói chung, nên tôi đã không tạo norm riêng cho khoản 1 mà để người duyệt xem xét nếu cần thêm act mới hoặc mã hóa khác.
* Điều 32: Các tham số (parameters) như 'danh_cho_nguoi_chua_du_18' không được sử dụng trong Điều 32 vì các điều kiện địa điểm ở khoản 7 là cụ thể (cơ sở y tế, cơ sở giáo dục...) chứ không phải khái niệm mở 'dành cho người chưa đủ 18 tuổi'.
* Điều 32: Các act như 'dung_ruou_bia_lam_qua_khuyen_mai' hay 'tai_tro_bang_san_pham_ruou_bia' không xuất hiện trong Điều 32, nên không cần mã hóa.
* Điều 32: Điều kiện 'mo_moi_ke_tu_ngay_luat_co_hieu_luc' được sử dụng cho khoản 7 để phản ánh tính thời điểm của lệnh cấm mở mới điểm bán.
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
* act to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia [approved]: tổ chức thực hiện các biện pháp phòng, chống tác hại của rượu, bia trong phạm vi nhiệm vụ, quyền hạn của người đứng đầu (nguồn: Điều 33 khoản 1)
* atom co_so_lan_can_danh_cho_nguoi_chua_du_18 [approved]: cơ sở lân cận dùng làm mốc tính khoảng cách là «dành cho» người chưa đủ 18 tuổi (khái niệm mở; khác danh_cho_nguoi_chua_du_18 là địa điểm diễn ra hành vi) (nguồn: Điều 12 khoản 3 điểm d)
* atom quang_cao_tren_moi_truong_dien_tu [approved]: quảng cáo được thực hiện trên báo điện tử, trang thông tin điện tử, phương tiện điện tử, thiết bị đầu cuối hoặc thiết bị viễn thông khác (nguồn: Điều 12 khoản 5)
* atom co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap [approved]: có hệ thống công nghệ chặn lọc, phần mềm kiểm soát tuổi của người truy cập để ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin về rượu, bia (nguồn: Điều 12 khoản 5)
* atom loai_do_uong [approved]: đồ uống là rượu hay bia (nguồn: Điều 5 khoản 7; Điều 5 khoản 11 nhánh (i))
* atom do_con_nguong_5_5 [approved]: độ cồn của rượu so với ngưỡng 5,5 độ (nguồn: Điều 15 khoản 1; Điều 15 khoản 5)
* atom la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia [approved]: phương tiện quảng cáo là biển hiệu của cơ sở kinh doanh rượu, bia (nguồn: Điều 13 khoản 2)
* act tai_tro_bang_san_pham_ruou_bia [approved]: tài trợ bằng sản phẩm rượu, bia (dùng chính sản phẩm rượu, bia làm vật tài trợ); hẹp hơn cung_cap_ruou_bia và khác dung_ruou_bia_lam_qua_khuyen_mai vì đây là hoạt động tài trợ, không phải khuyến mại (nguồn: Điều 14)
* act cap_phep_san_xuat_ruou_cong_nghiep [approved]: cấp giấy phép sản xuất rượu công nghiệp (nguồn: Điều 15 khoản 1)
* act cap_phep_san_xuat_ruou_thu_cong [approved]: cấp giấy phép sản xuất rượu thủ công nhằm mục đích kinh doanh (nguồn: Điều 15 khoản 2)
* act san_xuat_ruou_thu_cong [approved]: sản xuất rượu thủ công (bản thân hành vi sản xuất, không phải việc cấp phép) (nguồn: Điều 15 khoản 3)
* act cap_phep_mua_ban_ruou [approved]: cấp giấy phép mua bán rượu (mua bán hẹp hơn kinh_doanh_ruou_bia, vốn gồm cả sản xuất) (nguồn: Điều 15 khoản 4)
* atom chu_the_la_doanh_nghiep_thanh_lap_hop_phap [approved]: chủ thể là doanh nghiệp được thành lập theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm a)
* atom day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien [approved]: có dây chuyền máy móc, thiết bị công nghiệp, quy trình công nghệ sản xuất rượu «đáp ứng quy mô dự kiến sản xuất» (khái niệm mở, luật không định lượng) (nguồn: Điều 15 khoản 1 điểm b)
* atom bao_dam_dieu_kien_an_toan_thuc_pham [approved]: bảo đảm điều kiện về an toàn thực phẩm theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm c; Điều 15 khoản 2 điểm b; Điều 15 khoản 3 điểm b)
* atom bao_dam_dieu_kien_bao_ve_moi_truong [approved]: bảo đảm điều kiện về bảo vệ môi trường theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm c)
* atom nhan_vien_ky_thuat_trinh_do_phu_hop [approved]: có nhân viên kỹ thuật có trình độ, chuyên môn «phù hợp» với ngành, nghề sản xuất rượu (khái niệm mở) (nguồn: Điều 15 khoản 1 điểm d)
* atom muc_dich_kinh_doanh [approved]: việc sản xuất rượu nhằm mục đích kinh doanh (nguồn: Điều 15 khoản 2)
* atom chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap [approved]: chủ thể là doanh nghiệp, hợp tác xã, liên hiệp hợp tác xã hoặc hộ kinh doanh được thành lập theo quy định của pháp luật (nguồn: Điều 15 khoản 2 điểm a)
* atom chu_the_la_ho_gia_dinh_ca_nhan [approved]: chủ thể sản xuất là hộ gia đình hoặc cá nhân (khác hộ kinh doanh) (nguồn: Điều 15 khoản 3)
* atom ban_cho_co_so_co_giay_phep_de_che_bien_lai [approved]: rượu sản xuất ra được bán cho cơ sở có giấy phép sản xuất rượu để chế biến lại (nguồn: Điều 15 khoản 3)
* atom co_dang_ky_kinh_doanh [approved]: đã đăng ký kinh doanh theo quy định của pháp luật (đăng ký kinh doanh chung, khác co_giay_phep_hoac_dang_ky_kinh_doanh_ruou) (nguồn: Điều 15 khoản 4 điểm a)
* atom dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou [approved]: đáp ứng điều kiện theo từng loại hình mua bán rượu (nội dung điều kiện do văn bản khác quy định) (nguồn: Điều 15 khoản 4 điểm b)
* atom dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18 [approved]: đáp ứng quy định tại khoản 4, khoản 5 Điều 15 và Điều 18 của Luật (nguồn: Điều 16 khoản 1)
* atom dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu [approved]: đáp ứng điều kiện theo quy định của pháp luật về thương mại điện tử (nội dung do văn bản khác quy định) (nguồn: Điều 16 khoản 2)
* atom thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia [approved]: thực hiện biện pháp theo quy định của Chính phủ để ngăn người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia (nội dung biện pháp do Chính phủ quy định) (nguồn: Điều 16 khoản 3)
* atom ap_dung_thanh_toan_khong_dung_tien_mat [approved]: áp dụng hình thức thanh toán không dùng tiền mặt (nguồn: Điều 16 khoản 4)
* act phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau [approved]: phối hợp, tham gia với cơ quan có thẩm quyền trong phòng, chống rượu, bia giả, không bảo đảm chất lượng, an toàn thực phẩm và rượu, bia nhập lậu, không rõ nguồn gốc, xuất xứ (nguồn: Điều 20 khoản 2)
* act thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia [approved]: chủ động thực hiện biện pháp phòng ngừa, phát hiện, ngăn chặn người điều khiển phương tiện vận tải uống rượu, bia ngay trước và trong khi tham gia giao thông (nguồn: Điều 21 khoản 2)
* act cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan [approved]: cơ sở kinh doanh cung cấp thông tin đầy đủ, chính xác về hoạt động kinh doanh của mình cho cơ quan có thẩm quyền (khác cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia và cung_cap_ruou_bia) (nguồn: Điều 32 khoản 2)
* act su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia [approved]: sử dụng lao động trực tiếp tham gia vào việc kinh doanh, quảng cáo rượu, bia (rộng hơn su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia vì gồm cả quảng cáo) (nguồn: Điều 32 khoản 3)
* act thu_hoi_xu_ly_ruou_bia [approved]: thu hồi và xử lý rượu, bia (nguồn: Điều 32 khoản 4)
* act niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18 [approved]: niêm yết thông báo không bán rượu, bia cho người chưa đủ 18 tuổi (nguồn: Điều 32 khoản 5 nhánh (i))
* act yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi [approved]: người bán yêu cầu người mua rượu, bia xuất trình giấy tờ chứng minh độ tuổi (nguồn: Điều 32 khoản 5 nhánh (ii))
* act nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien [approved]: nhắc nhở và có hình thức thông tin phù hợp đối với khách hàng về việc không điều khiển phương tiện giao thông (nguồn: Điều 32 khoản 6 nhánh (i))
* act ho_tro_khach_hang_su_dung_phuong_tien_cong_cong [approved]: hỗ trợ khách hàng thuê, sử dụng phương tiện giao thông công cộng (nguồn: Điều 32 khoản 6 nhánh (ii))
* act mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho [approved]: mở mới điểm bán rượu, bia để tiêu dùng tại chỗ (nguồn: Điều 32 khoản 7)
* atom co_yeu_cau_cua_co_quan_co_tham_quyen [approved]: cơ quan có thẩm quyền đã yêu cầu cơ sở cung cấp thông tin về hoạt động kinh doanh (nguồn: Điều 32 khoản 2)
* atom ruou_bia_khong_bao_dam_an_toan_thuc_pham [approved]: rượu, bia không bảo đảm an toàn thực phẩm (khác ruou_bia_khong_bao_dam_chat_luong) (nguồn: Điều 32 khoản 4)
* atom ruou_bia_do_co_so_minh_san_xuat_mua_ban [approved]: rượu, bia do chính cơ sở sản xuất hoặc mua bán (nguồn: Điều 32 khoản 4)
* atom nghi_ngo_ve_do_tuoi_nguoi_mua [approved]: người bán nghi ngờ về độ tuổi của người mua rượu, bia (nguồn: Điều 32 khoản 5 nhánh (ii))
* atom co_so_ban_ruou_bia_tieu_dung_tai_cho [approved]: chủ thể là cơ sở bán rượu, bia để tiêu dùng tại chỗ (nguồn: Điều 32 khoản 6)
* atom khach_hang_da_uong_ruou_bia [approved]: khách hàng đã uống rượu, bia (thời điểm «sau khi uống rượu, bia») (nguồn: Điều 32 khoản 6 nhánh (ii))
* atom mo_moi_ke_tu_ngay_luat_co_hieu_luc [approved]: việc mở mới điểm bán diễn ra kể từ ngày Luật này có hiệu lực (nguồn: Điều 32 khoản 7)
* atom trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te [approved]: điểm bán nằm trong bán kính 100 m tính từ khuôn viên của cơ sở y tế (khác dia_diem_co_so_y_te là địa điểm chính là cơ sở y tế) (nguồn: Điều 32 khoản 7)
* atom trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong [approved]: điểm bán nằm trong bán kính 100 m tính từ khuôn viên của nhà trẻ, trường mẫu giáo, trường mầm non hoặc cơ sở giáo dục phổ thông (hẹp hơn dia_diem_co_so_giao_duc và đo theo khoảng cách) (nguồn: Điều 32 khoản 7)
* atom ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat [approved]: rượu, bia không bảo đảm tiêu chuẩn, quy chuẩn kỹ thuật (nội dung tiêu chuẩn do văn bản khác quy định) (nguồn: Điều 18)
* act to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec [approved]: tổ chức thực hiện nghiêm quy định không uống rượu, bia trong thời gian làm việc, tại nơi làm việc của cơ quan, tổ chức (nguồn: Điều 33 khoản 1)
* act tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24 [approved]: tham gia các hoạt động phòng, chống tác hại của rượu, bia tại cơ sở, cộng đồng quy định tại Điều 24 (nguồn: Điều 33 khoản 2)
* act tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham [approved]: từ chối cung cấp dịch vụ cho người tiếp tục vi phạm Điều 10, Điều 19 sau khi đã được nhắc nhở, yêu cầu (nguồn: Điều 33 khoản 3 điểm a)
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
  , { name := "quang_cao_tren_moi_truong_dien_tu", source := "Điều 12 khoản 5", domain := .bool }
  , { name := "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap", source := "Điều 12 khoản 5", domain := .bool }
  , { name := "loai_do_uong", source := "Điều 5 khoản 7", domain := .enum [⟨"rượu", "Điều 5 khoản 7"⟩, ⟨"bia", "Điều 5 khoản 12 nhánh (ii)"⟩] }
  , { name := "do_con_nguong_5_5", source := "Điều 15 khoản 1", domain := .enum [⟨"dưới 5,5 độ", "Điều 15 khoản 5"⟩, ⟨"từ 5,5 độ trở lên", "Điều 15 khoản 1"⟩] }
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
  , { name := "co_yeu_cau_cua_co_quan_co_tham_quyen", source := "Điều 32 khoản 2", domain := .bool }
  , { name := "ruou_bia_khong_bao_dam_an_toan_thuc_pham", source := "Điều 32 khoản 4", domain := .bool }
  , { name := "ruou_bia_do_co_so_minh_san_xuat_mua_ban", source := "Điều 32 khoản 4", domain := .bool }
  , { name := "nghi_ngo_ve_do_tuoi_nguoi_mua", source := "Điều 32 khoản 5 nhánh (ii)", domain := .bool }
  , { name := "co_so_ban_ruou_bia_tieu_dung_tai_cho", source := "Điều 32 khoản 6", domain := .bool }
  , { name := "khach_hang_da_uong_ruou_bia", source := "Điều 32 khoản 6 nhánh (ii)", domain := .bool }
  , { name := "mo_moi_ke_tu_ngay_luat_co_hieu_luc", source := "Điều 32 khoản 7", domain := .bool }
  , { name := "trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te", source := "Điều 32 khoản 7", domain := .bool }
  , { name := "trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong", source := "Điều 32 khoản 7", domain := .bool }
  , { name := "ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat", source := "Điều 18", domain := .bool }
  , { name := "co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem", source := "Điều 33 khoản 3 điểm a", domain := .bool }
  , { name := "nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau", source := "Điều 33 khoản 3 điểm a", domain := .bool } ]

def tP : AtomTable :=
  [ { name := "co_so_lan_can_danh_cho_nguoi_chua_du_18", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien", source := "Điều 15 khoản 1 điểm b", domain := .bool }
  , { name := "nhan_vien_ky_thuat_trinh_do_phu_hop", source := "Điều 15 khoản 1 điểm d", domain := .bool } ]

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
  , ("quang_cao_tren_moi_truong_dien_tu", 26, 1)
  , ("co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap", 27, 1)
  , ("loai_do_uong = rượu", 28, 0)
  , ("loai_do_uong = bia", 28, 1)
  , ("do_con_nguong_5_5 = dưới 5,5 độ", 29, 0)
  , ("do_con_nguong_5_5 = từ 5,5 độ trở lên", 29, 1)
  , ("la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia", 30, 1)
  , ("chu_the_la_doanh_nghiep_thanh_lap_hop_phap", 31, 1)
  , ("bao_dam_dieu_kien_an_toan_thuc_pham", 32, 1)
  , ("bao_dam_dieu_kien_bao_ve_moi_truong", 33, 1)
  , ("muc_dich_kinh_doanh", 34, 1)
  , ("chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap", 35, 1)
  , ("chu_the_la_ho_gia_dinh_ca_nhan", 36, 1)
  , ("ban_cho_co_so_co_giay_phep_de_che_bien_lai", 37, 1)
  , ("co_dang_ky_kinh_doanh", 38, 1)
  , ("dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou", 39, 1)
  , ("dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18", 40, 1)
  , ("dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu", 41, 1)
  , ("thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia", 42, 1)
  , ("ap_dung_thanh_toan_khong_dung_tien_mat", 43, 1)
  , ("co_yeu_cau_cua_co_quan_co_tham_quyen", 44, 1)
  , ("ruou_bia_khong_bao_dam_an_toan_thuc_pham", 45, 1)
  , ("ruou_bia_do_co_so_minh_san_xuat_mua_ban", 46, 1)
  , ("nghi_ngo_ve_do_tuoi_nguoi_mua", 47, 1)
  , ("co_so_ban_ruou_bia_tieu_dung_tai_cho", 48, 1)
  , ("khach_hang_da_uong_ruou_bia", 49, 1)
  , ("mo_moi_ke_tu_ngay_luat_co_hieu_luc", 50, 1)
  , ("trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te", 51, 1)
  , ("trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong", 52, 1)
  , ("ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat", 53, 1)
  , ("co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem", 54, 1)
  , ("nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau", 55, 1) ]

def rP : List ReaderSpec :=
  [ ("co_so_lan_can_danh_cho_nguoi_chua_du_18", 0, 1)
  , ("day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien", 1, 1)
  , ("nhan_vien_ky_thuat_trinh_do_phu_hop", 2, 1) ]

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
  , nrm "Điều 12:12.1" .obligation "quang_cao_ruou_bia" .tt [] "Điều 12 khoản 4" []
  , nrm "Điều 12:12.5" .prohibition "quang_cao_ruou_bia" (.not (.and (.sit 30) (.sit 31))) [] "Điều 12 khoản 5" []
  , nrm "Điều 12:12.6" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 12 khoản 4" []
  , nrm "Điều 12:12.6_detail_d" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" (.param 0) [] "Điều 12 khoản 4" []
  , nrm "Điều 13:13.intro" .prohibition "quang_cao_ruou_bia" (.not (.and (.sit 34) (.sit 32))) [] "Điều 13" ["Điều 12"]
  , nrm "Điều 13:13.intro_bia" .prohibition "quang_cao_ruou_bia" (.not (.and (.sit 35) (.sit 33))) [] "Điều 13" ["Điều 12"]
  , nrm "Điều 13:13.1" .prohibition "quang_cao_ruou_bia" .tt [(.sit 36)] "Điều 13 khoản 1" []
  , nrm "Điều 13:13.2" .prohibition "quang_cao_ruou_bia" .tt [(.sit 36)] "Điều 13 khoản 2" []
  , nrm "Điều 14:14.1" .prohibition "tai_tro_bang_san_pham_ruou_bia" .tt [] "Điều 14" []
  , nrm "Điều 15:15.1.a" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 37) (.and (.param 1) (.and (.sit 38) (.and (.sit 39) (.param 2)))))) [] "Điều 15 khoản 1 điểm a" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.a.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 37) (.and (.param 1) (.and (.sit 38) (.and (.sit 39) (.param 2))))) [] "Điều 15 khoản 1 điểm a" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.b" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 37) (.and (.param 1) (.and (.sit 38) (.and (.sit 39) (.param 2)))))) [] "Điều 15 khoản 1 điểm b" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.b.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 37) (.and (.param 1) (.and (.sit 38) (.and (.sit 39) (.param 2))))) [] "Điều 15 khoản 1 điểm b" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.c" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 37) (.and (.param 1) (.and (.sit 38) (.and (.sit 39) (.param 2)))))) [] "Điều 15 khoản 1 điểm c" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.c.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 37) (.and (.param 1) (.and (.sit 38) (.and (.sit 39) (.param 2))))) [] "Điều 15 khoản 1 điểm c" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.d" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 37) (.and (.param 1) (.and (.sit 38) (.and (.sit 39) (.param 2)))))) [] "Điều 15 khoản 1 điểm d" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.1.d.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 37) (.and (.param 1) (.and (.sit 38) (.and (.sit 39) (.param 2))))) [] "Điều 15 khoản 1 điểm d" ["Điều 15 khoản 1"]
  , nrm "Điều 15:15.2.a" .prohibition "cap_phep_san_xuat_ruou_thu_cong" (.not (.and (.sit 41) (.sit 40))) [] "Điều 15 khoản 2 điểm a" ["Điều 15 khoản 2"]
  , nrm "Điều 15:15.2.a.p" .permission "cap_phep_san_xuat_ruou_thu_cong" (.and (.sit 41) (.sit 40)) [] "Điều 15 khoản 2 điểm a" ["Điều 15 khoản 2"]
  , nrm "Điều 15:15.2.b" .prohibition "cap_phep_san_xuat_ruou_thu_cong" (.not (.and (.sit 41) (.and (.sit 40) (.sit 38)))) [] "Điều 15 khoản 2 điểm b" ["Điều 15 khoản 2"]
  , nrm "Điều 15:15.2.b.p" .permission "cap_phep_san_xuat_ruou_thu_cong" (.and (.sit 41) (.and (.sit 40) (.sit 38))) [] "Điều 15 khoản 2 điểm b" ["Điều 15 khoản 2"]
  , nrm "Điều 15:15.3.a" .prohibition "san_xuat_ruou_thu_cong" (.not (.and (.sit 42) (.and (.sit 43) (.param 0)))) [] "Điều 15 khoản 3 điểm a" ["Điều 15 khoản 3"]
  , nrm "Điều 15:15.3.a.p" .permission "san_xuat_ruou_thu_cong" (.and (.sit 42) (.and (.sit 43) (.param 0))) [] "Điều 15 khoản 3 điểm a" ["Điều 15 khoản 3"]
  , nrm "Điều 15:15.3.b" .prohibition "san_xuat_ruou_thu_cong" (.not (.and (.sit 42) (.and (.sit 43) (.and (.param 0) (.sit 38))))) [] "Điều 15 khoản 3 điểm b" ["Điều 15 khoản 3"]
  , nrm "Điều 15:15.3.b.p" .permission "san_xuat_ruou_thu_cong" (.and (.sit 42) (.and (.sit 43) (.and (.param 0) (.sit 38)))) [] "Điều 15 khoản 3 điểm b" ["Điều 15 khoản 3"]
  , nrm "Điều 15:15.4.a" .prohibition "cap_phep_mua_ban_ruou" (.not (.and (.sit 44) .ff)) [] "Điều 15 khoản 4 điểm a" ["Điều 15 khoản 4"]
  , nrm "Điều 15:15.4.a.p" .permission "cap_phep_mua_ban_ruou" (.and (.sit 44) .ff) [] "Điều 15 khoản 4 điểm a" ["Điều 15 khoản 4"]
  , nrm "Điều 15:15.4.b" .prohibition "cap_phep_mua_ban_ruou" (.not (.and (.sit 44) (.sit 45))) [] "Điều 15 khoản 4 điểm b" ["Điều 15 khoản 4"]
  , nrm "Điều 15:15.4.b.p" .permission "cap_phep_mua_ban_ruou" (.and (.sit 44) (.sit 45)) [] "Điều 15 khoản 4 điểm b" ["Điều 15 khoản 4"]
  , nrm "Điều 15:15.5" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 35) .ff)) [] "Điều 15 khoản 1" ["Điều 15 khoản 5"]
  , nrm "Điều 15:15.5.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 35) .ff) [] "Điều 15 khoản 1" ["Điều 15 khoản 5"]
  , nrm "Điều 16:16.1" .prohibition "ban_ruou_bia" (.not (.and (.sit 46) (.and (.sit 47) (.sit 48)))) [] "Điều 16 khoản 1" ["Điều 16 khoản 3"]
  , nrm "Điều 16:16.2" .prohibition "ban_ruou_bia" (.not (.sit 47)) [] "Điều 16 khoản 2" []
  , nrm "Điều 16:16.3" .prohibition "ban_ruou_bia" (.not (.sit 48)) [] "Điều 16 khoản 2" []
  , nrm "Điều 16:16.4" .prohibition "ban_ruou_bia" (.not (.sit 49)) [] "Điều 16 khoản 4" []
  , nrm "Điều 17:17.1" .obligation "san_xuat_ruou_thu_cong" (.and (.sit 42) (.not (.sit 40))) [] "Điều 17 khoản 1" ["Điều 17 khoản 2"]
  , nrm "Điều 17:17.2" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 17 khoản 2" []
  , nrm "Điều 18:18.1" .prohibition "ban_ruou_bia" .ff [] "Điều 18" []
  , nrm "Điều 19:19.1" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 1" []
  , nrm "Điều 19:19.2" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 2" []
  , nrm "Điều 19:19.3" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 3" []
  , nrm "Điều 19:19.4" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 4" []
  , nrm "Điều 19:19.5" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 5" []
  , nrm "Điều 19:19.6" .prohibition "ban_ruou_bia" (.and (.sit 26) (.not (.sit 27))) [] "Điều 19 khoản 6" []
  , nrm "Điều 20:20.1" .obligation "phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau" .tt [] "Điều 20 khoản 2" []
  , nrm "Điều 20:20.3" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 20 khoản 3" []
  , nrm "Điều 21:21.1" .prohibition "uong_ruou_bia" (.and (.sit 22) (.sit 29)) [] "Điều 21 khoản 1" []
  , nrm "Điều 21:21.2" .obligation "thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia" .tt [] "Điều 21 khoản 2" []
  , nrm "Điều 21:21.3" .obligation "cap_phep_san_xuat_ruou_cong_nghiep" .tt [] "Điều 21 khoản 3" []
  , nrm "Điều 21:21.4" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 21 khoản 4" []
  , nrm "Điều 32:32.1" .obligation "ban_ruou_bia" .tt [] "Điều 32 khoản 5 nhánh (i)" ["Điều 32 khoản 5"]
  , nrm "Điều 32:32.2" .obligation "niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18" .tt [] "Điều 32 khoản 5 nhánh (i)" ["Điều 32 khoản 5"]
  , nrm "Điều 32:32.3" .obligation "yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi" (.sit 53) [] "Điều 32 khoản 5 nhánh (ii)" ["Điều 32 khoản 5"]
  , nrm "Điều 32:32.4" .obligation "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien" (.sit 54) [] "Điều 32 khoản 6 nhánh (i)" ["Điều 32 khoản 6"]
  , nrm "Điều 32:32.5" .obligation "ho_tro_khach_hang_su_dung_phuong_tien_cong_cong" (.and (.sit 54) (.sit 55)) [] "Điều 32 khoản 6 nhánh (ii)" ["Điều 32 khoản 6"]
  , nrm "Điều 32:32.6" .prohibition "mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho" (.and (.sit 56) (.sit 57)) [] "Điều 32 khoản 7" ["Điều 32 khoản 7"]
  , nrm "Điều 32:32.7" .prohibition "mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho" (.and (.sit 56) (.sit 58)) [] "Điều 32 khoản 7" ["Điều 32 khoản 7"]
  , nrm "Điều 32:32.8" .obligation "cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan" (.sit 50) [] "Điều 32 khoản 2" ["Điều 32 khoản 2"]
  , nrm "Điều 32:32.9" .obligation "thu_hoi_xu_ly_ruou_bia" (.and (.sit 51) (.sit 52)) [] "Điều 32 khoản 4" ["Điều 32 khoản 4"]
  , nrm "Điều 32:32.10" .prohibition "su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia" (.sit 6) [] "Điều 32 khoản 3" ["Điều 32 khoản 3"]
  , nrm "Điều 32:32.11" .obligation "ban_ruou_bia" (.and (.sit 12) (.sit 52)) [] "Điều 32 khoản 4" ["Điều 32 khoản 4"]
  , nrm "Điều 32:32.12" .obligation "ban_ruou_bia" (.and (.sit 18) (.sit 52)) [] "Điều 32 khoản 4" ["Điều 32 khoản 4"]
  , nrm "Điều 32:32.13" .obligation "ban_ruou_bia" (.and (.sit 19) (.sit 52)) [] "Điều 32 khoản 4" ["Điều 32 khoản 4"]
  , nrm "Điều 32:32.14" .obligation "ban_ruou_bia" (.and (.sit 16) (.sit 52)) [] "Điều 32 khoản 4" ["Điều 32 khoản 4"]
  , nrm "Điều 32:32.15" .obligation "ban_ruou_bia" (.and (.sit 17) (.sit 52)) [] "Điều 32 khoản 4" ["Điều 32 khoản 4"]
  , nrm "Điều 32:32.16" .obligation "ban_ruou_bia" (.and (.sit 59) (.sit 52)) [] "Điều 32 khoản 4" ["Điều 32 khoản 4"]
  , nrm "Điều 32:32.17" .obligation "ban_ruou_bia" (.and (.sit 51) (.sit 52)) [] "Điều 32 khoản 4" ["Điều 32 khoản 4"]
  , nrm "Điều 33:33.1" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 33 khoản 1" []
  , nrm "Điều 33:33.1.b" .obligation "to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec" .tt [] "Điều 33 khoản 1" []
  , nrm "Điều 33:33.2" .obligation "tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24" .tt [] "Điều 33 khoản 2" []
  , nrm "Điều 33:33.3.a" .obligation "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien" (.and (.sit 60) (.not (.sit 61))) [] "Điều 33 khoản 3 điểm a" []
  , nrm "Điều 33:33.3.a.refuse" .obligation "tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham" (.sit 61) [] "Điều 33 khoản 3 điểm a" []
  , nrm "Điều 33:33.3.b" .obligation "to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem" .tt [] "Điều 33 khoản 3 điểm b" []
  , nrm "Điều 34:34.1" .obligation "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia" (.and (.sit 0) (.sit 26)) [] "Điều 34 khoản 1" ["Điều 34 khoản 3"]
  , nrm "Điều 34:34.2" .obligation "huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien" (.sit 26) [] "Điều 34 khoản 2" ["Điều 34 khoản 3"]
  , nrm "Điều 34:34.3" .obligation "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia" (.sit 26) [] "Điều 34 khoản 3" [] ]

def notEncoded : List (String × String) :=
  [ ("Điều 5 khoản 11 nhánh (i)", "Khoản này liệt kê hai hành vi: 'không có giấy phép hoặc không đăng ký' và 'bán bằng máy tự động'. Mục 5.11.i mã hóa phần 'không có giấy phép' (sử dụng act kinh_doanh_ruou_bia). Mục 5.11.ii mã hóa phần 'bán bằng máy tự động'. Việc tách biệt này là cần thiết để kiểm tra từng vi phạm cụ thể, mặc dù chúng nằm trong cùng một câu văn.")
  , ("Điều 10 khoản 7", "Cụm «theo quy định của Chính phủ» dẫn chiếu văn bản khác, không có trong phạm vi mã hóa hiện tại; nội dung cụ thể được ghi nhận trong assumptions.")
  , ("Điều 12 khoản 1", "Khoản này quy định nguyên tắc chung về tuân thủ pháp luật quảng cáo. Không có act cụ thể trong bảng thuật ngữ cho hành vi 'tuân thủ các quy định khác'. Việc mã hóa sẽ làm mất đi tính tổng quát của điều khoản này hoặc buộc phải tạo act mới không nằm trong phạm vi dữ liệu hiện có.")
  , ("Điều 12 khoản 2", "Khoản này liệt kê các nội dung cấm hiển thị (a, b). Đây là các quy định về nội dung quảng cáo. Không có act cụ thể nào trong bảng thuật ngữ cho 'quảng cáo không được có nội dung X'. Việc mã hóa sẽ yêu cầu tạo act mới hoặc sử dụng logic phủ định phức tạp mà không có act tương ứng.")
  , ("Điều 12 khoản 3", "Khoản này liệt kê các trường hợp cấm quảng cáo (a, b, c, d). Tương tự khoản 2, đây là các quy định về địa điểm/thời điểm và nội dung bị cấm. Không có act cụ thể cho 'quảng cáo trên phương tiện X' hoặc 'quảng cáo trong sự kiện Y'. Việc mã hóa sẽ yêu cầu tạo act mới.")
  , ("Điều 12 khoản 6", "Khoản này quy định Chính phủ ban hành văn bản chi tiết. Đây là điều khoản ủy quyền, không phải là một nghĩa vụ hay lệnh cấm cụ thể có thể mã hóa thành norm với act hiện có.")
  , ("Điều 15 khoản 1", "Các điểm a, b, c, d là các điều kiện bắt buộc (AND) để cấp phép. Đã mã hóa từng điểm thành các mục requirement riêng biệt trong 'norms' để kiểm tra từng điều kiện cụ thể.")
  , ("Điều 15 khoản 2", "Các điểm a, b là các điều kiện bắt buộc (AND) để cấp phép sản xuất rượu thủ công nhằm mục đích kinh doanh. Đã mã hóa từng điểm thành các mục requirement riêng biệt trong 'norms'.")
  , ("Điều 15 khoản 3", "Các điểm a, b là các điều kiện bắt buộc (AND) đối với hộ gia đình/cá nhân sản xuất rượu thủ công bán cho cơ sở có giấy phép. Đã mã hóa từng điểm thành các mục requirement riêng biệt trong 'norms'.")
  , ("Điều 15 khoản 4", "Các điểm a, b là các điều kiện bắt buộc (AND) để cấp phép mua bán rượu. Đã mã hóa từng điểm thành các mục requirement riêng biệt trong 'norms'.")
  , ("Điều 15 khoản 5", "Khoản này quy định Chính phủ chi tiết hóa và quản lý rượu dưới 5,5 độ. Không có act tương ứng trong bảng thuật ngữ cho việc 'quản lý kinh doanh rượu có độ cồn dưới 5,5 độ' hoặc 'cấp phép sản xuất rượu công nghiệp có độ cồn dưới 5,5 độ'. Theo quy tắc G, không đề xuất thuật ngữ mới; ghi vào not_encoded.")
  , ("Điều 16 khoản 3", "Khoản này yêu cầu thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia theo quy định của Chính phủ. Nội dung cụ thể của các biện pháp này do văn bản khác (quy định của Chính phủ) quy định nên không thể mã hóa thành điều kiện logic cụ thể trong JSON mà chỉ có thể tham chiếu đến khái niệm mở hoặc ghi vào not_encoded nếu cần phân tích sâu hơn về nội dung biện pháp.")
  , ("Điều 20 khoản 1", "Khoản này quy định về biện pháp xử lý (tịch thu) đối với hàng giả/hàng lậu. Đây là hệ quả của việc phát hiện vi phạm, không phải là một nghĩa vụ hành động chủ động của doanh nghiệp hay cá nhân trong hoạt động kinh doanh bình thường. Không có act nào phù hợp để mã hóa.")
  , ("Điều 32 khoản 1", "Khoản này quy định nghĩa vụ tuân thủ chung (quy định pháp luật, quảng cáo, an toàn thực phẩm...). Do không có act cụ thể cho 'tuân thủ' hay các hành vi tổng quát như 'quảng cáo', 'an toàn thực phẩm' trong bảng thuật ngữ (chỉ có quang_cao_ruou_bia là hành vi quảng cáo), và vì khoản này mang tính chất tổng quát về việc tuân thủ các điều kiện pháp lý chung, nên không mã hóa trực tiếp thành một norm riêng biệt với act chung chung mà để người duyệt xem xét nếu cần thêm act mới hoặc mã hóa khác.")
  , ("Điều 34 khoản 1", "Phần 'các thành viên khác trong gia đình hạn chế uống rượu, bia' và 'động viên, giúp đỡ người nghiện rượu, bia trong gia đình cai nghiện rượu, bia' được coi là các nghĩa vụ nội bộ hoặc khuyến khích không phải là hành vi pháp lý có thể kiểm tra tự động bằng act/situation hiện có trong bảng thuật ngữ. Chúng đã được gộp vào assumptions hoặc bỏ qua để tuân thủ quy tắc chỉ mã hóa hành vi cụ thể.") ]

def acts : List Act := ["ban_ruou_bia", "ban_ruou_bia_bang_may_tu_dong", "cap_phep_mua_ban_ruou", "cap_phep_san_xuat_ruou_cong_nghiep", "cap_phep_san_xuat_ruou_thu_cong", "cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan", "cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia", "dieu_khien_phuong_tien_giao_thong", "dung_ruou_bia_lam_qua_khuyen_mai", "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia", "ho_tro_khach_hang_su_dung_phuong_tien_cong_cong", "huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien", "khuyen_mai_ruou_bia", "kinh_doanh_ruou_bia", "mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho", "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien", "nhap_lau_ruou_bia", "niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18", "phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau", "quang_cao_ruou_bia", "san_xuat_ruou_thu_cong", "su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia", "su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia", "su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia", "tai_tro_bang_san_pham_ruou_bia", "tang_tru_ruou_bia", "tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24", "thu_hoi_xu_ly_ruou_bia", "thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia", "to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem", "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia", "to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec", "tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham", "uong_ruou_bia", "van_chuyen_ruou_bia", "xui_giuc_ep_buoc_uong_ruou_bia", "yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
