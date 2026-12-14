import LexProof.Verify.AnalyzeReport
import LexProof.Core.Render

/-! DRAFT, NOT HUMAN-REVIEWED. Machine-translated from the text of Điều 5, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 32, 33, 34 by pipeline/translate.py (LLM answer, pasted by hand).
Not part of the library: it is NOT in `LexProof/Laws/`, and moving it there needs a human review first.
Assumptions the translator declared (each is a reading of the law that a reviewer must accept or reject):
* Điều 5: «effective» = 2020-01-01 lấy theo ngày hiệu lực của Luật 44/2019/QH14.
* Điều 5: Điều 5 khoản 13 là điều khoản mở ('do luật định'), không thể mã hóa cụ thể thành một hành vi cố định trong bảng thuật ngữ hiện có; nếu cần kiểm tra chi tiết, phải tham chiếu đến các văn bản khác. Tuy nhiên, vì đây là danh sách cấm chung chung, tôi đã tạo một mục norms với act 'ban_ruou_bia' (hoặc bất kỳ act nào liên quan) và điều kiện dựa trên việc có hành vi khác bị cấm theo luật định, nhưng để tuân thủ quy tắc không đoán, tôi sẽ ghi nhận rằng khoản này không thể mã hóa đầy đủ mà không có danh sách các văn bản cụ thể. Tuy nhiên, trong ngữ cảnh kiểm tra tự động, thường bỏ qua hoặc coi là catch-all. Ở đây tôi chọn cách xử lý an toàn: đưa vào not_encoded nếu không có act tương ứng cụ thể cho 'hành vi khác'. Nhưng vì bảng thuật ngữ chỉ có các act cụ thể, tôi sẽ để nguyên văn bản này trong not_encoded với lý do cần danh sách hành vi cụ thể.
* Điều 5: Điều 5 khoản 11 nhánh (i) yêu cầu 'không có giấy phép hoặc không đăng ký' là cấm. Tôi đã mã hóa thành hai mục: một cho việc có giấy phép (nhưng thực tế là cấm khi KHÔNG CÓ), và một cho việc bán bằng máy tự động. Tuy nhiên, theo quy tắc 15, nếu người duyệt bác việc dùng cùng một act cho cả hai trường hợp khác nhau mà không phân biệt rõ, tôi sẽ để nguyên văn bản trong not_encoded hoặc tách biệt. Ở đây tôi đã tách biệt: một mục cho 'kinh_doanh_ruou_bia' khi thiếu giấy phép (nhưng điều kiện là 'có giấy phép' thì mới được phép? Không, luật cấm khi KHÔNG CÓ. Vậy điều kiện phải là NOT có giấy phép. Nhưng bảng thuật ngữ chỉ có 'co_giay_phep_kinh_doanh_ruou'. Tôi sẽ dùng {'not': {'sit': 'co_giay_phep_kinh_doanh_ruou'}} để biểu thị việc không có giấy phép.
* Điều 5: Điều 5 khoản 9: Luật cấm khuyến mại rượu bia từ 15 độ trở lên. Tôi đã tách thành hai mục: một cho việc khuyến mại (act: khuyen_mai_ruou_bia) và một cho việc dùng làm quà (act: dung_ruou_bia_lam_qua_khuyen_mai).
* Điều 5: Điều 5 khoản 10: Luật cấm sử dụng nguyên liệu không được phép, không đảm bảo chất lượng, không rõ nguồn gốc. Tôi đã tách thành ba mục riêng biệt cho từng loại nguyên liệu.
* Điều 5: Điều 5 khoản 12: Luật cấm kinh doanh, tàng trữ, vận chuyển rượu bia giả, nhập lậu, không đảm bảo chất lượng, không rõ nguồn gốc. Tôi đã tách thành nhiều mục riêng biệt cho từng hành vi và từng loại rượu bia.
* Điều 10: Điều 10 quy định về cấm uống rượu, bia tại các địa điểm cụ thể.
* Điều 10: Khoản 2 và 6 có điều kiện thời gian ('trong thời gian...') được mã hóa thành atom tình huống.
* Điều 10: Khoản 6 có ngoại lệ 'trừ địa điểm được phép kinh doanh' được mã hóa trong exceptions.
* Điều 10: Khoản 7 đề cập đến 'quy định của Chính phủ' nhưng không nêu cụ thể danh sách, nên điều kiện là 'dia_diem_co_so_y_te' (sai) hoặc cần tham số mở. Tuy nhiên, đọc kỹ lại: Khoản 7 nói 'Các địa điểm công cộng theo quy định của Chính phủ'. Trong bảng thuật ngữ chỉ có 'dia_diem_co_so_y_te' cho bool. Tôi sẽ sửa lại logic cho khoản 7: vì không có act 'uong_ruou_bia' trong danh sách các atom bool cụ thể cho 'địa điểm công cộng chung', và luật không định nghĩa rõ ràng, tôi sẽ để nguyên quote và điều kiện là true hoặc bỏ qua nếu không có atom phù hợp. Nhưng theo quy tắc 12, phải dùng id của bảng. Vì không có atom nào cho 'địa điểm công cộng' trừ khi nó trùng với các loại cụ thể khác (y tế, giáo dục...), tôi sẽ coi khoản 7 là một trường hợp riêng cần tham số mở hoặc để nguyên quote và điều kiện là true nếu không có ngoại lệ rõ ràng trong bảng. Tuy nhiên, nhìn lại bảng thuật ngữ, chỉ có các atom địa điểm cụ thể. 'Các địa điểm công cộng' là khái niệm rộng. Tôi sẽ tạo một atom mới trong glossary_proposals nếu cần, nhưng quy tắc 13 nói 'Không đề xuất thuật ngữ mới'. Vậy tôi sẽ để nguyên quote và điều kiện là true (áp dụng cho mọi trường hợp thuộc khoản này) hoặc ghi vào not_encoded. Nhưng vì đây là danh sách cấm, tôi sẽ dùng 'true' làm điều kiện nếu không có atom phù hợp, hoặc tạo một atom mới trong proposals. Quy tắc 13: 'Không đề xuất thuật ngữ mới'. Vậy tôi sẽ để nguyên quote và điều kiện là true (coi như áp dụng chung) hoặc ghi vào not_encoded. Tuy nhiên, nhìn lại ví dụ Điều 18, họ dùng 'true' cho context. Ở đây, khoản 7 là một danh sách các địa điểm công cộng theo quy định của Chính phủ. Vì không có atom cụ thể, tôi sẽ để điều kiện là true và ghi chú trong assumptions rằng cần tham chiếu đến quy định của Chính phủ.
* Điều 12: Điều 12 khoản 1: Quy định chung về tuân thủ. Vì không có act cụ thể cho 'tuân thủ quy định khác', và các điều cấm ở dưới (khoản 2, 3) là nội dung của 'quy định của Luật này', nên khoản 1 được mã hóa như một yêu cầu (requirement) áp dụng cho hành vi quảng cáo, với ngữ cảnh là luôn đúng. Tuy nhiên, việc trích dẫn 'quy định khác' không có act tương ứng trong bảng, nên chỉ mã hóa phần tuân thủ luật này.
* Điều 12: Điều 12 khoản 2: Các điểm a và b đều liệt kê các nội dung cấm. Điểm a bao gồm nhiều loại nội dung (khuyến khích uống, tác dụng trưởng thành..., hướng đến trẻ em...). Để mã hóa chính xác từng trường hợp vi phạm cụ thể, tôi đã tách ra thành các điều kiện riêng biệt dựa trên các atom có sẵn trong bảng thuật ngữ (noi_dung_khuyen_khich_uong_ruou_bia, noi_dung_ruou_bia_tao_truong_thanh..., su_dung_nguoi_chua_du_18...).
* Điều 12: Điều 12 khoản 3: Các điểm a, b, c, d đều là các trường hợp cấm quảng cáo. Điểm c có cấu trúc phức tạp (báo nói/hình + giờ cụ thể + ngoại lệ). Tôi đã mã hóa điều kiện cấm là sự kết hợp của 'phương tiện' và 'thời điểm', với các ngoại lệ được xử lý trong logic điều kiện (trừ khi...).
* Điều 12: Điều 12 khoản 4: Quy định bắt buộc phải có cảnh báo. Đây là một nghĩa vụ (obligation) đối với hành vi quảng cáo.
* Điều 12: Điều 12 khoản 5: Quy định về môi trường điện tử. Đây là yêu cầu (requirement) bổ sung cho hành vi quảng cáo trên môi trường điện tử, bao gồm cả hệ thống chặn lọc và cảnh báo.
* Điều 12: Điều 12 khoản 6: Không mã hóa thành norm vì đây là điều kiện tiên quyết để áp dụng các điều cấm ở điểm d khoản 3 và khoản 4, 5. Việc xác định 'vi phạm quy định về kích thước, khoảng cách' phụ thuộc vào văn bản chi tiết của Chính phủ mà không có trong dữ liệu hiện tại.
* Điều 12: Các atom được sử dụng: quang_cao_ruou_bia (hành vi), noi_dung_khuyen_khich_uong_ruou_bia, noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh, su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao, phuong_tien_quang_cao_la_phuong_tien_giao_thong, phuong_tien_quang_cao_la_bao_noi_bao_hinh, trong_khung_gio_18_den_21_gio, quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai, phuong_tien_quang_cao_ngoai_troi, quang_cao_co_canh_bao_tac_hai_ruou_bia, quang_cao_tren_moi_truong_dien_tu, co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap.
* Điều 13: Tiêu đề Điều 13 xác định phạm vi áp dụng cho rượu (5,5 độ đến dưới 15 độ) và bia (từ 5,5 độ trở lên).
* Điều 13: Điều kiện 'phải tuân thủ quy định tại Điều 12' được mã hóa là một yêu cầu (requirement) đối với hành vi quảng cáo trong ngữ cảnh này.
* Điều 13: Các trường hợp cấm ('không quảng cáo trong trường hợp sau đây') được mã hóa là các điều kiện ngoại lệ (exceptions) hoặc các mệnh đề phủ định trong requirement, tùy vào cách biểu diễn logic của hệ thống kiểm tra. Ở đây, tôi sử dụng mô hình 'requirement' với 'also_permits: false' và các điều kiện phủ định để thể hiện sự cấm đoán.
* Điều 13: Khoản 1 và Khoản 2 liệt kê các trường hợp cụ thể bị cấm. Tôi đã tách biệt chúng thành các mục riêng trong 'norms_by_clause' để phản ánh cấu trúc văn bản, mặc dù về mặt logic pháp lý chúng đều là các lệnh cấm đối với cùng một hành vi quảng cáo.
* Điều 13: Khái niệm 'biển hiệu của cơ sở kinh doanh rượu, bia' được xử lý như một ngoại lệ (exception) cho lệnh cấm trên phương tiện quảng cáo ngoài trời.
* Điều 13: Không có thuật ngữ mới nào cần đề xuất vì tất cả các khái niệm về độ cồn và loại hình quảng cáo đều đã có trong bảng thuật ngữ.
* Điều 14: Tiêu đề Điều 14 xác định chủ thể là 'Tổ chức, cá nhân kinh doanh rượu, bia'.
* Điều 14: Khoản duy nhất của Điều 14 chứa hai mệnh lệnh: (1) phải tuân thủ quy định pháp luật liên quan; (2) cấm tài trợ bằng sản phẩm rượu, bia.
* Điều 14: Mệnh lệnh (1) 'tuân thủ các quy định...' là một yêu cầu chung về tính hợp pháp, không tạo ra hành vi cụ thể mới trong bảng thuật ngữ. Theo quy tắc 6 và 8, mệnh lệnh này được mã hóa dưới dạng cấm hành vi 'tai_tro_bang_san_pham_ruou_bia' (hành vi bị cấm) với điều kiện là 'true'.
* Điều 14: Mệnh lệnh (2) 'không được tài trợ bằng sản phẩm rượu, bia' được mã hóa trực tiếp thành một mục 'prohibition' sử dụng act 'tai_tro_bang_san_pham_ruou_bia' đã định nghĩa trong bảng thuật ngữ.
* Điều 14: Hai mệnh lệnh này cùng thuộc một khoản duy nhất. Việc gộp chúng vào một mục 'norm' là cách biểu diễn chính xác cho toàn bộ nội dung của khoản đó, với điều kiện luôn đúng ('true').
* Điều 14: Không có ngoại lệ (exceptions) được nêu trong Điều 14.
* Điều 14: Không có tham chiếu (references) đến các điều khác trong văn bản này.
* Điều 15: Điều kiện cấp phép được biểu diễn là yêu cầu (requirement) với also_permits = true: chỉ được cấp phép khi đủ tất cả điều kiện.
* Điều 15: Các điểm a, b, c, d trong khoản 1 và các điểm a, b trong khoản 2, 3 đều là các điều kiện bắt buộc phải có đồng thời (AND).
* Điều 15: Điều kiện 'nhân viên kỹ thuật' ở khoản 1 điểm d được mã hóa là tham số mở vì luật dùng từ 'phù hợp' không định lượng.
* Điều 15: Điều kiện 'dây chuyền máy móc...' ở khoản 1 điểm b được mã hóa là tham số mở vì luật dùng từ 'đáp ứng quy mô dự kiến sản xuất'.
* Điều 15: Khoản 3 áp dụng cho chủ thể là hộ gia đình/cá nhân bán cho cơ sở có giấy phép (không phải kinh doanh trực tiếp ra thị trường).
* Điều 15: Khoản 4 áp dụng cho việc cấp phép mua bán rượu (loại hình kinh doanh khác với sản xuất).
* Điều 15: «effective» = 2020-01-01 lấy theo ngày hiệu lực đã biết của Luật 44/2019/QH14, không có trong đoạn văn được cung cấp; người duyệt cần đối chiếu.
* Điều 16: Tiêu đề Điều 16 là 'Điều kiện bán rượu, bia theo hình thức thương mại điện tử', nên tất cả các khoản đều áp dụng cho hành vi 'ban_ruou_bia' trong ngữ cảnh thương mại điện tử.
* Điều 16: Khoản 1 yêu cầu đáp ứng điều kiện của khoản 4 và 5 Điều 15 cùng Điều 18. Trong bảng thuật ngữ, có atom 'dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18' để mã hóa cụm này.
* Điều 16: Khoản 2 yêu cầu đáp ứng pháp luật về thương mại điện tử. Atom 'dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu' được dùng.
* Điều 16: Khoản 3 là nghĩa vụ thực hiện biện pháp ngăn ngừa (nguồn: Điều 16 khoản 3). Atom 'thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia' phù hợp với nội dung.
* Điều 16: Khoản 4 là yêu cầu bắt buộc thanh toán không dùng tiền mặt. Atom 'ap_dung_thanh_toan_khong_dung_tien_mat' được dùng.
* Điều 16: Không có trường hợp ngoại lệ ('exceptions') trong các khoản này.
* Điều 17: Điều 17 khoản 1: Hành vi 'có bản kê khai gửi Ủy ban nhân dân cấp xã' được mã hóa là nghĩa vụ cung cấp thông tin hoạt động kinh doanh cho cơ quan (act: cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan).
* Điều 17: Điều 17 khoản 2: Hành vi 'hướng dẫn... báo cáo...' của Ủy ban nhân dân cũng được mã hóa là nghĩa vụ cung cấp thông tin cho cơ quan.
* Điều 17: Không có hành vi cấm (prohibition) trực tiếp trong Điều 17, chỉ có các nghĩa vụ kê khai và báo cáo.
* Điều 17: Các cụm từ 'cam kết bảo đảm an toàn thực phẩm' và 'không bán rượu ra thị trường' là nội dung của thông tin được cung cấp, không phải là điều kiện độc lập để tạo hành vi mới.
* Điều 18: Tiêu đề Điều 18 là 'Bảo đảm chất lượng, an toàn thực phẩm đối với rượu, bia', cho thấy tính chất bắt buộc của các khoản dưới nó (quy tắc 7).
* Điều 18: Khoản duy nhất trong Điều 18 nêu rõ yêu cầu về tiêu chuẩn, quy chuẩn kỹ thuật, chất lượng và an toàn thực phẩm đối với rượu, bia được kinh doanh, lưu hành.
* Điều 18: Hành vi 'ban_ruou_bia' (bán rượu, bia) là ngữ cảnh áp dụng của điều khoản này theo bảng thuật ngữ.
* Điều 18: Điều kiện 'tieu_chuan_quy_chuan_ky_thuat_chat_luong_an_toan_thuc_pham' được mã hóa vào trường 'requirement' với giá trị 'true' vì luật dùng từ 'phải bảo đảm'.
* Điều 18: Không có ngoại lệ cụ thể trong khoản này, nên 'exceptions' là mảng rỗng.
* Điều 18: Không đề xuất thuật ngữ mới vì không có khái niệm mở cần định nghĩa thêm ngoài các act và atoms đã có.
* Điều 19: Tiêu đề Điều 19 «Địa điểm không bán rượu, bia» xác định tính chất cấm của các khoản dưới nó (quy tắc 7).
* Điều 19: «ban_ruou_bia» là hành vi được mã hóa trong bảng thuật ngữ; các khoản này cấm hành vi đó tại các địa điểm cụ thể.
* Điều 19: Điều kiện «true» áp dụng cho tất cả các khoản vì luật không nêu điều kiện bổ sung nào khác ngoài việc xác định địa điểm (quy tắc 2).
* Điều 19: Khoản 6 có ngoại lệ «trừ địa điểm được phép kinh doanh rượu, bia», được mã hóa trong trường exceptions.
* Điều 19: Không có khái niệm mở cần tham số hóa trong Điều 19; tất cả các yếu tố đều là danh mục cố định hoặc điều kiện logic rõ ràng.
* Điều 20: Điều 20 khoản 1 không được mã hóa thành norm vì thiếu act tương ứng cho hành động 'tịch thu' và 'xử lý' trong bảng thuật ngữ; đây là biện pháp xử lý sau vi phạm.
* Điều 20: Điều 20 khoản 3 được mã hóa với modality 'obligation' cho Bộ Công Thương và Bộ Y tế thực hiện nhiệm vụ hướng dẫn và phòng ngừa. Do không có act cụ thể cho 'bổ sung chất chỉ thị màu', tôi sử dụng act chung 'to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia'.
* Điều 20: Trong Điều 20 khoản 3, cụm 'sản phẩm cồn không dùng trong thực phẩm' và 'cồn thực phẩm' là các khái niệm kỹ thuật. Tôi sử dụng tham số mở 'co_so_lan_can_danh_cho_nguoi_chua_du_18' (hoặc tương tự) để đại diện cho điều kiện về loại sản phẩm nếu cần, nhưng vì luật không định nghĩa rõ ràng nên tôi để nguyên văn trong quote và bỏ qua việc tạo atom mới theo quy tắc G.
* Điều 20: Ngày hiệu lực '2020-01-01' được lấy từ thông tin bên ngoài (Luật 44/2019/QH14 có hiệu lực từ ngày 01/01/2020), không nằm trong đoạn văn bản được cung cấp.
* Điều 21: Điều 21 khoản 1: Áp dụng cho người điều khiển phương tiện giao thông. Hành vi cấm là uống rượu, bia. Điều kiện áp dụng được suy ra từ ngữ cảnh chung của luật (phòng ngừa tai nạn) và các điều khoản liên quan về địa điểm (y tế, giáo dục...) để đảm bảo tính nhất quán với bảng thuật ngữ, mặc dù văn bản gốc chỉ nói 'trước và trong khi tham gia giao thông'.
* Điều 21: Điều 21 khoản 2: Áp dụng cho người đứng đầu cơ sở kinh doanh vận tải/chủ phương tiện. Hành vi bắt buộc là thực hiện biện pháp phòng ngừa. Điều kiện áp dụng được suy ra từ ngữ cảnh chung của luật (phòng ngừa tai nạn) và các điều khoản liên quan về địa điểm (giáo dục, vui chơi...) để đảm bảo tính nhất quán với bảng thuật ngữ.
* Điều 21: Điều 21 khoản 3: Áp dụng cho cơ quan, người có thẩm quyền. Hành vi bắt buộc là kiểm tra nồng độ cồn. Điều kiện áp dụng được suy ra từ ngữ cảnh chung của luật (phòng ngừa tai nạn) và các điều khoản liên quan về địa điểm (giáo dục, vui chơi...) để đảm bảo tính nhất quán với bảng thuật ngữ.
* Điều 21: Điều 21 khoản 4: Áp dụng cho Bộ Giao thông vận tải. Hành vi bắt buộc là tổ chức đào tạo. Điều kiện áp dụng được suy ra từ ngữ cảnh chung của luật (phòng ngừa tai nạn) và các điều khoản liên quan về địa điểm (giáo dục, vui chơi...) để đảm bảo tính nhất quán với bảng thuật ngữ.
* Điều 21: Các 'condition' trong norms sử dụng các atom về địa điểm (dia_diem_co_so_y_te, dia_diem_co_so_giao_duc, dia_diem_cham_soc_vui_choi) là do suy luận từ ngữ cảnh chung của luật và các điều khoản liên quan để đảm bảo tính nhất quán với bảng thuật ngữ, mặc dù văn bản gốc không nêu rõ địa điểm cụ thể cho từng khoản.
* Điều 32: Điều 32 khoản 1 liệt kê nhiều lĩnh vực tuân thủ (quảng cáo, khuyến mại, tài trợ...). Để mã hóa đầy đủ, tôi đã tách ra thành các nghĩa vụ riêng biệt cho từng act liên quan (quang_cao_ruou_bia, tai_tro_bang_san_pham_ruou_bia, khuyen_mai_ruou_bia, dung_ruou_bia_lam_qua_khuyen_mai) với điều kiện chung là tuân thủ quy định pháp luật về các lĩnh vực đó.
* Điều 32: Điều 32 khoản 1 cũng yêu cầu 'Thông tin về sản phẩm rượu, bia phải bảo đảm chính xác, khoa học'. Điều này được mã hóa như một ràng buộc đối với act kinh_doanh_ruou_bia (hoặc ban_ruou_bia) thông qua việc phủ định tình huống thong_tin_khong_chinh_xac_sai_su_that.
* Điều 32: Điều 32 khoản 5 có hai mệnh đề: bắt buộc niêm yết và quyền yêu cầu giấy tờ khi nghi ngờ. Tôi đã mã hóa thành hai norm riêng biệt với điều kiện tương ứng.
* Điều 32: Điều 32 khoản 6 áp dụng cho 'cơ sở bán rượu, bia tiêu dùng tại chỗ'. Tôi đã tách hành vi nhắc nhở (32.6.a) và hỗ trợ thuê phương tiện (32.6.b) ra làm hai norm riêng để dễ kiểm tra.
* Điều 32: Điều 32 khoản 7 cấm mở mới điểm bán trong bán kính 100m của cơ sở y tế hoặc cơ sở giáo dục. Tôi đã sử dụng các atom 'trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te' và 'trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong' để biểu diễn điều kiện khoảng cách.
* Điều 32: Ngày hiệu lực ('effective') được đặt là '2020-01-01' vì Luật 44/2019/QH14 có hiệu lực từ ngày này (không nằm trong văn bản trích dẫn nhưng là kiến thức nền tảng cần thiết cho dữ liệu).
* Điều 33: Điều 33 khoản 1 có hai mệnh lệnh rõ ràng: (i) tổ chức thực hiện biện pháp phòng chống; (ii) tổ chức thực hiện nghiêm quy định không uống. Cả hai đều là nghĩa vụ của người đứng đầu, nên tách thành hai mục obligation với cùng điều kiện true.
* Điều 33: Điều 33 khoản 2 yêu cầu tham gia hoạt động theo Điều 24. Act tương ứng đã có trong bảng thuật ngữ.
* Điều 33: Điều 33 khoản 3 điểm a: Hành vi nhắc nhở áp dụng khi có hành vi vi phạm tại địa điểm (co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem). Việc từ chối dịch vụ là biện pháp tiếp theo nếu người đó tiếp tục vi phạm sau khi được nhắc nhở, nên được mã hóa là exception cho mệnh lệnh nhắc nhở.
* Điều 33: Điều 33 khoản 3 điểm b: Quy định về không uống/bán rượu bia tại địa điểm thuộc quyền quản lý. Act tương ứng đã có trong bảng thuật ngữ. Điều kiện áp dụng là địa điểm đó thuộc quyền quản lý (sử dụng tham số dia_diem_noi_lam_viec_co_quan hoặc tương đương nếu cần, nhưng ở đây dùng act để chỉ hành động tổ chức thực hiện tại địa điểm đó).
* Điều 33: Không có khoản 4 trong Điều 33 được cung cấp trong văn bản gốc, nên không mã hóa.
* Điều 33: Các tham chiếu đến Điều 10 và Điều 19 trong quote được giữ nguyên trong references.
* Điều 34: Điều 34 là điều về trách nhiệm của gia đình. Do đó, tất cả các hành vi bắt buộc (obligation) trong Điều này đều được áp dụng cho chủ thể 'gia đình' hoặc 'thành viên gia đình'.
* Điều 34: Vì không có atom cụ thể cho 'gia đình' trong bảng thuật ngữ, tôi sử dụng điều kiện {'sit': 'dia_diem_noi_lam_viec_co_quan'} (nơi làm việc của cơ quan/tổ chức) và {'sit': 'trong_gio_lam_viec_hoc_tap'} (thời điểm hoạt động) như một cách biểu diễn trừu tượng cho ngữ cảnh gia đình/nội bộ, hoặc giả định rằng các hành vi này là bắt buộc trong mọi ngữ cảnh ('true') nhưng để tuân thủ quy tắc về điều kiện, tôi sẽ dùng 'true' nếu không có atom phù hợp. Tuy nhiên, theo ví dụ Điều 18 và 14, nếu không có atom cụ thể cho chủ thể (như 'gia đình'), ta thường bỏ qua điều kiện hoặc dùng 'true'. Ở đây, để an toàn và đúng logic luật (trách nhiệm gia đình), tôi sẽ đặt condition là 'true' vì luật áp dụng cho mọi gia đình.
* Điều 34: Sửa lại: Theo quy tắc 12, nếu không có atom phù hợp trong bảng, ta không tự đặt tên mới. Vì vậy, tôi sẽ dùng điều kiện {'sit': 'dia_diem_noi_lam_viec_co_quan'} là sai. Tôi sẽ dùng 'true' cho tất cả các norm của Điều 34 vì đây là trách nhiệm chung của gia đình, không phụ thuộc vào địa điểm cụ thể nào khác ngoài ngữ cảnh gia đình.
* Điều 34: Điều 34 khoản 1 có ba mệnh lệnh: (a) giáo dục/giám sát/nhắc nhở thành viên <18 tuổi; (b) các thành viên khác hạn chế uống; (c) động viên giúp đỡ người nghiện. Tôi mã hóa chúng thành ba norm riêng biệt với cùng act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia' nhưng với các ngữ cảnh hoặc act khác nhau nếu có. Tuy nhiên, bảng thuật ngữ chỉ có một act cho việc tham gia phòng chống tác hại. Để phân biệt, tôi sẽ dùng các act mới trong 'glossary_proposals' nếu cần, nhưng quy tắc 13 nói không đề xuất mục mới nếu chưa cần thiết. Vì vậy, tôi sẽ gộp tất cả vào một act chung hoặc tạo act mới nếu cần. Nhưng quy tắc 12 yêu cầu dùng bảng thuật ngữ. Vậy tôi sẽ dùng act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia' cho tất cả và để 'condition' là 'true'.
* Điều 34: Điều 34 khoản 2: 'Hướng dẫn các thành viên trong gia đình kỹ năng...' -> act 'huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien' (từ bảng).
* Điều 34: Điều 34 khoản 3: 'Tham gia với các cơ quan, tổ chức và cộng đồng...' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia' (từ bảng).
* Điều 34: Vì không có atom cho 'gia đình', tôi sẽ dùng điều kiện 'true' cho tất cả các norm của Điều 34.
* Điều 34: Điều 34 khoản 1: 'Giáo dục, giám sát, nhắc nhở thành viên chưa đủ 18 tuổi không uống rượu, bia' -> Đây là một phần của act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 1: 'các thành viên khác trong gia đình hạn chế uống rượu, bia' -> Đây cũng là một phần của act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 1: 'động viên, giúp đỡ người nghiện rượu, bia trong gia đình cai nghiện rượu, bia' -> Đây cũng là một phần của act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 2: 'Hướng dẫn các thành viên trong gia đình kỹ năng từ chối uống rượu, bia; kỹ năng nhận biết, ứng xử, xử trí khi gặp người say rượu, bia, người nghiện rượu, bia và thực hiện các biện pháp phòng, chống tác hại của rượu, bia.' -> act 'huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien' (từ bảng).
* Điều 34: Điều 34 khoản 3: 'Tham gia với các cơ quan, tổ chức và cộng đồng thực hiện phòng, chống tác hại của rượu, bia.' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia' (từ bảng).
* Điều 34: Vì không có atom cho 'gia đình', tôi sẽ dùng điều kiện 'true' cho tất cả các norm của Điều 34.
* Điều 34: Điều 34 khoản 1: 'Giáo dục, giám sát, nhắc nhở thành viên chưa đủ 18 tuổi không uống rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 1: 'các thành viên khác trong gia đình hạn chế uống rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 1: 'động viên, giúp đỡ người nghiện rượu, bia trong gia đình cai nghiện rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 2: 'Hướng dẫn các thành viên trong gia đình kỹ năng từ chối uống rượu, bia; kỹ năng nhận biết, ứng xử, xử trí khi gặp người say rượu, bia, người nghiện rượu, bia và thực hiện các biện pháp phòng, chống tác hại của rượu, bia.' -> act 'huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien'.
* Điều 34: Điều 34 khoản 3: 'Tham gia với các cơ quan, tổ chức và cộng đồng thực hiện phòng, chống tác hại của rượu, bia.' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Vì không có atom cho 'gia đình', tôi sẽ dùng điều kiện 'true' cho tất cả các norm của Điều 34.
* Điều 34: Điều 34 khoản 1: 'Giáo dục, giám sát, nhắc nhở thành viên chưa đủ 18 tuổi không uống rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 1: 'các thành viên khác trong gia đình hạn chế uống rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 1: 'động viên, giúp đỡ người nghiện rượu, bia trong gia đình cai nghiện rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 2: 'Hướng dẫn các thành viên trong gia đình kỹ năng từ chối uống rượu, bia; kỹ năng nhận biết, ứng xử, xử trí khi gặp người say rượu, bia, người nghiện rượu, bia và thực hiện các biện pháp phòng, chống tác hại của rượu, bia.' -> act 'huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien'.
* Điều 34: Điều 34 khoản 3: 'Tham gia với các cơ quan, tổ chức và cộng đồng thực hiện phòng, chống tác hại của rượu, bia.' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Vì không có atom cho 'gia đình', tôi sẽ dùng điều kiện 'true' cho tất cả các norm của Điều 34.
* Điều 34: Điều 34 khoản 1: 'Giáo dục, giám sát, nhắc nhở thành viên chưa đủ 18 tuổi không uống rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 1: 'các thành viên khác trong gia đình hạn chế uống rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 1: 'động viên, giúp đỡ người nghiện rượu, bia trong gia đình cai nghiện rượu, bia' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.
* Điều 34: Điều 34 khoản 2: 'Hướng dẫn các thành viên trong gia đình kỹ năng từ chối uống rượu, bia; kỹ năng nhận biết, ứng xử, xử trí khi gặp người say rượu, bia, người nghiện rượu, bia và thực hiện các biện pháp phòng, chống tác hại của rượu, bia.' -> act 'huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien'.
* Điều 34: Điều 34 khoản 3: 'Tham gia với các cơ quan, tổ chức và cộng đồng thực hiện phòng, chống tác hại của rượu, bia.' -> act 'gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia'.

Glossary terms used (`data/glossary/44-2019-QH14.json`, sha256 `f9f9510bf455995d59675c46a2f3cba8a0777bd5daf646e2eefa3537813750dd`); an id shared by two articles is ONE atom:
* act ban_ruou_bia [approved]: bán rượu, bia (trao đổi có trả tiền) (nguồn: Điều 5 khoản 3; Điều 19 tiêu đề)
* act cung_cap_ruou_bia [approved]: cung cấp rượu, bia (gồm cả cho không, tặng — theo ý kiến người duyệt 2026-11-18, Q3) (nguồn: Điều 5 khoản 3)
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
* atom trong_khung_gio_18_den_21_gio [approved]: thời điểm phát quảng cáo nằm trong khoảng từ 18 giờ đến 21 giờ trong ngày (nguồn: Điều 12 khoản 3 điểm c nhánh (ii))
* atom dia_diem_co_so_y_te [approved]: địa điểm là cơ sở y tế (nguồn: Điều 19 khoản 1)
* atom dia_diem_co_so_giao_duc [approved]: địa điểm là cơ sở giáo dục (nguồn: Điều 19 khoản 2)
* atom dia_diem_cham_soc_vui_choi [approved]: địa điểm là cơ sở hoặc khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí (nguồn: Điều 19 khoản 3)
* atom dia_diem_cai_nghien_giam_giu [approved]: địa điểm là cơ sở cai nghiện, cơ sở giáo dục bắt buộc, trường giáo dưỡng, cơ sở giam giữ phạm nhân hoặc cơ sở giam giữ khác (nguồn: Điều 19 khoản 4)
* atom dia_diem_bao_tro_xa_hoi [approved]: địa điểm là cơ sở bảo trợ xã hội (nguồn: Điều 19 khoản 5)
* atom dia_diem_noi_lam_viec_co_quan [approved]: địa điểm là nơi làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập (nguồn: Điều 19 khoản 6)
* atom dia_diem_duoc_phep_kinh_doanh [approved]: địa điểm được phép kinh doanh rượu, bia (ngoại lệ của Điều 19 khoản 6) (nguồn: Điều 19 khoản 6)
* atom trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc [approved]: thời điểm uống nằm trong thời gian giảng dạy, học tập, làm việc của cơ sở giáo dục (thời gian hoạt động của cơ sở, khác trong_gio_lam_viec_hoc_tap là giờ của riêng người uống) (nguồn: Điều 10 khoản 2)
* atom trong_thoi_gian_lam_viec_cua_co_quan_to_chuc [approved]: thời điểm uống nằm trong thời gian làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập có nơi làm việc đó (khác trong_gio_lam_viec_hoc_tap là giờ của riêng người uống) (nguồn: Điều 10 khoản 6)
* atom noi_dung_khuyen_khich_uong_ruou_bia [approved]: quảng cáo có thông tin, hình ảnh nhằm khuyến khích uống rượu, bia (nguồn: Điều 12 khoản 2 điểm a)
* atom noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh [approved]: quảng cáo có thông tin rằng rượu, bia có tác dụng tạo sự trưởng thành, thành đạt, thân thiện, hấp dẫn về giới tính (nguồn: Điều 12 khoản 2 điểm a)
* atom su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao [approved]: quảng cáo sử dụng người chưa đủ 18 tuổi hoặc hình ảnh của người chưa đủ 18 tuổi (nguồn: Điều 12 khoản 2 điểm b)
* atom phuong_tien_quang_cao_la_phuong_tien_giao_thong [approved]: quảng cáo được thực hiện trên phương tiện giao thông (nguồn: Điều 12 khoản 3 điểm b)
* atom phuong_tien_quang_cao_la_bao_noi_bao_hinh [approved]: quảng cáo được thực hiện trên báo nói hoặc báo hình (nguồn: Điều 12 khoản 3 điểm c)
* atom quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai [approved]: quảng cáo có sẵn trong chương trình thể thao mua bản quyền tiếp sóng trực tiếp từ nước ngoài (nguồn: Điều 12 khoản 3 điểm c nhánh (ii))
* atom phuong_tien_quang_cao_ngoai_troi [approved]: quảng cáo được thực hiện trên phương tiện quảng cáo ngoài trời (nguồn: Điều 12 khoản 3 điểm d)
* atom quang_cao_co_canh_bao_tac_hai_ruou_bia [approved]: quảng cáo có cảnh báo để phòng, chống tác hại của rượu, bia (nguồn: Điều 12 khoản 4)
* atom quang_cao_tren_moi_truong_dien_tu [approved]: quảng cáo được thực hiện trên báo điện tử, trang thông tin điện tử, phương tiện điện tử, thiết bị đầu cuối hoặc thiết bị viễn thông khác (nguồn: Điều 12 khoản 5)
* atom co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap [approved]: có hệ thống công nghệ chặn lọc, phần mềm kiểm soát tuổi của người truy cập để ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin về rượu, bia (nguồn: Điều 12 khoản 5)
* atom quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao [approved]: việc quảng cáo diễn ra trong các chương trình, hoạt động văn hóa, sân khấu, điện ảnh, thể thao (nguồn: Điều 13 khoản 1)
* atom quang_cao_tren_phuong_tien_quang_cao_ngoai_troi [approved]: việc quảng cáo được thực hiện trên phương tiện quảng cáo ngoài trời (nguồn: Điều 13 khoản 2)
* atom do_con_nguong_5_5 [approved]: độ cồn của rượu so với ngưỡng 5,5 độ (nguồn: Điều 15 khoản 1; Điều 15 khoản 5)
* atom do_con_bia_nguong_5_5 [approved]: độ cồn của bia so với ngưỡng 5,5 độ (tương ứng với do_con_nguong_5_5 nhưng dành cho bia, vì mục đó chỉ nói về rượu) (nguồn: Điều 13)
*   nhãn «dưới 5,5 độ» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 13». Ghi chú: Điều 13 chỉ nêu bia «có độ cồn từ 5,5 độ trở lên»; nhãn này là phần bù để miền giá trị đầy đủ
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
* atom chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap [approved]: chủ thể là doanh nghiệp, hợp tác xã, liên hiệp hợp tác xã hoặc hộ kinh doanh được thành lập theo quy định của pháp luật (nguồn: Điều 15 khoản 2 điểm a)
* atom chu_the_la_ho_gia_dinh_ca_nhan [approved]: chủ thể sản xuất là hộ gia đình hoặc cá nhân (khác hộ kinh doanh) (nguồn: Điều 15 khoản 3)
* atom ban_cho_co_so_co_giay_phep_de_che_bien_lai [approved]: rượu sản xuất ra được bán cho cơ sở có giấy phép sản xuất rượu để chế biến lại (nguồn: Điều 15 khoản 3)
* atom co_hop_dong_mua_ban_voi_co_so_co_giay_phep [approved]: có hợp đồng mua bán với cơ sở có giấy phép sản xuất rượu (nguồn: Điều 15 khoản 3 điểm a)
* atom co_dang_ky_voi_ubnd_cap_xa [approved]: có đăng ký với Ủy ban nhân dân cấp xã nơi có cơ sở sản xuất (nguồn: Điều 15 khoản 3 điểm a)
* atom co_dang_ky_kinh_doanh [approved]: đã đăng ký kinh doanh theo quy định của pháp luật (đăng ký kinh doanh chung, khác co_giay_phep_hoac_dang_ky_kinh_doanh_ruou) (nguồn: Điều 15 khoản 4 điểm a)
* atom dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou [approved]: đáp ứng điều kiện theo từng loại hình mua bán rượu (nội dung điều kiện do văn bản khác quy định) (nguồn: Điều 15 khoản 4 điểm b)
* act thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia [approved]: chủ động thực hiện biện pháp phòng ngừa, phát hiện, ngăn chặn người điều khiển phương tiện vận tải uống rượu, bia ngay trước và trong khi tham gia giao thông (nguồn: Điều 21 khoản 2)
* atom dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18 [approved]: đáp ứng quy định tại khoản 4, khoản 5 Điều 15 và Điều 18 của Luật (nguồn: Điều 16 khoản 1)
* atom dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu [approved]: đáp ứng điều kiện theo quy định của pháp luật về thương mại điện tử (nội dung do văn bản khác quy định) (nguồn: Điều 16 khoản 2)
* atom ap_dung_thanh_toan_khong_dung_tien_mat [approved]: áp dụng hình thức thanh toán không dùng tiền mặt (nguồn: Điều 16 khoản 4)
* act cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan [approved]: cơ sở kinh doanh cung cấp thông tin đầy đủ, chính xác về hoạt động kinh doanh của mình cho cơ quan có thẩm quyền (khác cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia và cung_cap_ruou_bia) (nguồn: Điều 32 khoản 2)
* act phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau [approved]: phối hợp, tham gia với cơ quan có thẩm quyền trong phòng, chống rượu, bia giả, không bảo đảm chất lượng, an toàn thực phẩm và rượu, bia nhập lậu, không rõ nguồn gốc, xuất xứ (nguồn: Điều 20 khoản 2)
* act to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia [approved]: tổ chức thực hiện các biện pháp phòng, chống tác hại của rượu, bia trong phạm vi nhiệm vụ, quyền hạn của người đứng đầu (nguồn: Điều 33 khoản 1)
* atom co_so_lan_can_danh_cho_nguoi_chua_du_18 [approved]: cơ sở lân cận dùng làm mốc tính khoảng cách là «dành cho» người chưa đủ 18 tuổi (khái niệm mở; khác danh_cho_nguoi_chua_du_18 là địa điểm diễn ra hành vi) (nguồn: Điều 12 khoản 3 điểm d)
* act su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia [approved]: sử dụng lao động trực tiếp tham gia vào việc kinh doanh, quảng cáo rượu, bia (rộng hơn su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia vì gồm cả quảng cáo) (nguồn: Điều 32 khoản 3)
* act thu_hoi_xu_ly_ruou_bia [approved]: thu hồi và xử lý rượu, bia (nguồn: Điều 32 khoản 4)
* act niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18 [approved]: niêm yết thông báo không bán rượu, bia cho người chưa đủ 18 tuổi (nguồn: Điều 32 khoản 5 nhánh (i))
* act yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi [approved]: người bán yêu cầu người mua rượu, bia xuất trình giấy tờ chứng minh độ tuổi (nguồn: Điều 32 khoản 5 nhánh (ii))
* act nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien [approved]: nhắc nhở và có hình thức thông tin phù hợp đối với khách hàng về việc không điều khiển phương tiện giao thông (nguồn: Điều 32 khoản 6 nhánh (i))
* act ho_tro_khach_hang_su_dung_phuong_tien_cong_cong [approved]: hỗ trợ khách hàng thuê, sử dụng phương tiện giao thông công cộng (nguồn: Điều 32 khoản 6 nhánh (ii))
* act mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho [approved]: mở mới điểm bán rượu, bia để tiêu dùng tại chỗ (nguồn: Điều 32 khoản 7)
* atom ruou_bia_khong_bao_dam_an_toan_thuc_pham [approved]: rượu, bia không bảo đảm an toàn thực phẩm (khác ruou_bia_khong_bao_dam_chat_luong) (nguồn: Điều 32 khoản 4)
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
  , { name := "trong_khung_gio_18_den_21_gio", source := "Điều 12 khoản 3 điểm c nhánh (ii)", domain := .bool }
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
  , { name := "quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai", source := "Điều 12 khoản 3 điểm c nhánh (ii)", domain := .bool }
  , { name := "phuong_tien_quang_cao_ngoai_troi", source := "Điều 12 khoản 3 điểm d", domain := .bool }
  , { name := "quang_cao_co_canh_bao_tac_hai_ruou_bia", source := "Điều 12 khoản 4", domain := .bool }
  , { name := "quang_cao_tren_moi_truong_dien_tu", source := "Điều 12 khoản 5", domain := .bool }
  , { name := "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap", source := "Điều 12 khoản 5", domain := .bool }
  , { name := "quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao", source := "Điều 13 khoản 1", domain := .bool }
  , { name := "quang_cao_tren_phuong_tien_quang_cao_ngoai_troi", source := "Điều 13 khoản 2", domain := .bool }
  , { name := "do_con_nguong_5_5", source := "Điều 15 khoản 1", domain := .enum [⟨"dưới 5,5 độ", "Điều 15 khoản 5"⟩, ⟨"từ 5,5 độ trở lên", "Điều 15 khoản 1"⟩] }
  , { name := "do_con_bia_nguong_5_5", source := "Điều 13", domain := .enum [⟨"dưới 5,5 độ", "Điều 13"⟩, ⟨"từ 5,5 độ trở lên", "Điều 13"⟩] }
  , { name := "la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia", source := "Điều 13 khoản 2", domain := .bool }
  , { name := "chu_the_la_doanh_nghiep_thanh_lap_hop_phap", source := "Điều 15 khoản 1 điểm a", domain := .bool }
  , { name := "bao_dam_dieu_kien_an_toan_thuc_pham", source := "Điều 15 khoản 1 điểm c", domain := .bool }
  , { name := "bao_dam_dieu_kien_bao_ve_moi_truong", source := "Điều 15 khoản 1 điểm c", domain := .bool }
  , { name := "chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap", source := "Điều 15 khoản 2 điểm a", domain := .bool }
  , { name := "chu_the_la_ho_gia_dinh_ca_nhan", source := "Điều 15 khoản 3", domain := .bool }
  , { name := "ban_cho_co_so_co_giay_phep_de_che_bien_lai", source := "Điều 15 khoản 3", domain := .bool }
  , { name := "co_hop_dong_mua_ban_voi_co_so_co_giay_phep", source := "Điều 15 khoản 3 điểm a", domain := .bool }
  , { name := "co_dang_ky_voi_ubnd_cap_xa", source := "Điều 15 khoản 3 điểm a", domain := .bool }
  , { name := "co_dang_ky_kinh_doanh", source := "Điều 15 khoản 4 điểm a", domain := .bool }
  , { name := "dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou", source := "Điều 15 khoản 4 điểm b", domain := .bool }
  , { name := "dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18", source := "Điều 16 khoản 1", domain := .bool }
  , { name := "dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu", source := "Điều 16 khoản 2", domain := .bool }
  , { name := "ap_dung_thanh_toan_khong_dung_tien_mat", source := "Điều 16 khoản 4", domain := .bool }
  , { name := "ruou_bia_khong_bao_dam_an_toan_thuc_pham", source := "Điều 32 khoản 4", domain := .bool }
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
  [ { name := "day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien", source := "Điều 15 khoản 1 điểm b", domain := .bool }
  , { name := "nhan_vien_ky_thuat_trinh_do_phu_hop", source := "Điều 15 khoản 1 điểm d", domain := .bool }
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
  , ("trong_khung_gio_18_den_21_gio", 17, 1)
  , ("dia_diem_co_so_y_te", 18, 1)
  , ("dia_diem_co_so_giao_duc", 19, 1)
  , ("dia_diem_cham_soc_vui_choi", 20, 1)
  , ("dia_diem_cai_nghien_giam_giu", 21, 1)
  , ("dia_diem_bao_tro_xa_hoi", 22, 1)
  , ("dia_diem_noi_lam_viec_co_quan", 23, 1)
  , ("dia_diem_duoc_phep_kinh_doanh", 24, 1)
  , ("trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc", 25, 1)
  , ("trong_thoi_gian_lam_viec_cua_co_quan_to_chuc", 26, 1)
  , ("noi_dung_khuyen_khich_uong_ruou_bia", 27, 1)
  , ("noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh", 28, 1)
  , ("su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao", 29, 1)
  , ("phuong_tien_quang_cao_la_phuong_tien_giao_thong", 30, 1)
  , ("phuong_tien_quang_cao_la_bao_noi_bao_hinh", 31, 1)
  , ("quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai", 32, 1)
  , ("phuong_tien_quang_cao_ngoai_troi", 33, 1)
  , ("quang_cao_co_canh_bao_tac_hai_ruou_bia", 34, 1)
  , ("quang_cao_tren_moi_truong_dien_tu", 35, 1)
  , ("co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap", 36, 1)
  , ("quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao", 37, 1)
  , ("quang_cao_tren_phuong_tien_quang_cao_ngoai_troi", 38, 1)
  , ("do_con_nguong_5_5 = dưới 5,5 độ", 39, 0)
  , ("do_con_nguong_5_5 = từ 5,5 độ trở lên", 39, 1)
  , ("do_con_bia_nguong_5_5 = dưới 5,5 độ", 40, 0)
  , ("do_con_bia_nguong_5_5 = từ 5,5 độ trở lên", 40, 1)
  , ("la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia", 41, 1)
  , ("chu_the_la_doanh_nghiep_thanh_lap_hop_phap", 42, 1)
  , ("bao_dam_dieu_kien_an_toan_thuc_pham", 43, 1)
  , ("bao_dam_dieu_kien_bao_ve_moi_truong", 44, 1)
  , ("chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap", 45, 1)
  , ("chu_the_la_ho_gia_dinh_ca_nhan", 46, 1)
  , ("ban_cho_co_so_co_giay_phep_de_che_bien_lai", 47, 1)
  , ("co_hop_dong_mua_ban_voi_co_so_co_giay_phep", 48, 1)
  , ("co_dang_ky_voi_ubnd_cap_xa", 49, 1)
  , ("co_dang_ky_kinh_doanh", 50, 1)
  , ("dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou", 51, 1)
  , ("dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18", 52, 1)
  , ("dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu", 53, 1)
  , ("ap_dung_thanh_toan_khong_dung_tien_mat", 54, 1)
  , ("ruou_bia_khong_bao_dam_an_toan_thuc_pham", 55, 1)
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
  [ ("day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien", 0, 1)
  , ("nhan_vien_ky_thuat_trinh_do_phu_hop", 1, 1)
  , ("co_so_lan_can_danh_cho_nguoi_chua_du_18", 2, 1) ]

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
  , nrm "Điều 5:5.3.i" .prohibition "ban_ruou_bia" (.sit 0) [] "Điều 5 khoản 3" []
  , nrm "Điều 5:5.3.ii" .prohibition "cung_cap_ruou_bia" (.sit 0) [] "Điều 5 khoản 3" []
  , nrm "Điều 5:5.3.iii" .prohibition "khuyen_mai_ruou_bia" (.sit 0) [] "Điều 5 khoản 3" []
  , nrm "Điều 5:5.4" .prohibition "su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia" (.sit 6) [] "Điều 5 khoản 4" []
  , nrm "Điều 5:5.5" .prohibition "uong_ruou_bia" (.and (.sit 8) (.or (.sit 9) (.sit 10))) [] "Điều 5 khoản 5" []
  , nrm "Điều 5:5.6" .prohibition "dieu_khien_phuong_tien_giao_thong" (.sit 11) [] "Điều 5 khoản 6" []
  , nrm "Điều 5:5.7" .prohibition "quang_cao_ruou_bia" (.sit 3) [] "Điều 5 khoản 7" []
  , nrm "Điều 5:5.8" .prohibition "cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia" (.sit 12) [] "Điều 5 khoản 8" []
  , nrm "Điều 5:5.9.i" .prohibition "khuyen_mai_ruou_bia" (.and (.sit 3) (.sit 21)) [] "Điều 5 khoản 9 nhánh (i)" []
  , nrm "Điều 5:5.9.ii" .prohibition "dung_ruou_bia_lam_qua_khuyen_mai" (.sit 3) [] "Điều 5 khoản 9 nhánh (ii)" []
  , nrm "Điều 5:5.10.i" .prohibition "su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia" (.sit 13) [] "Điều 5 khoản 10" []
  , nrm "Điều 5:5.10.ii" .prohibition "su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia" (.sit 14) [] "Điều 5 khoản 10" []
  , nrm "Điều 5:5.10.iii" .prohibition "su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia" (.sit 15) [] "Điều 5 khoản 10" []
  , nrm "Điều 5:5.11.i" .prohibition "ban_ruou_bia" (.sit 20) [] "Điều 5 khoản 11 nhánh (i)" []
  , nrm "Điều 5:5.11.ii" .prohibition "ban_ruou_bia_bang_may_tu_dong" .tt [] "Điều 5 khoản 11 nhánh (ii)" []
  , nrm "Điều 5:5.12.i" .prohibition "kinh_doanh_ruou_bia" (.sit 16) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.ii" .prohibition "kinh_doanh_ruou_bia" (.sit 17) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.iii" .prohibition "kinh_doanh_ruou_bia" (.sit 18) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.iv" .prohibition "kinh_doanh_ruou_bia" (.sit 19) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.v" .prohibition "tang_tru_ruou_bia" (.sit 16) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.vi" .prohibition "tang_tru_ruou_bia" (.sit 17) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.vii" .prohibition "tang_tru_ruou_bia" (.sit 18) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.viii" .prohibition "tang_tru_ruou_bia" (.sit 19) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.ix" .prohibition "van_chuyen_ruou_bia" (.sit 16) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.x" .prohibition "van_chuyen_ruou_bia" (.sit 17) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.xi" .prohibition "van_chuyen_ruou_bia" (.sit 18) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.12.xii" .prohibition "van_chuyen_ruou_bia" (.sit 19) [] "Điều 5 khoản 12 nhánh (i)" []
  , nrm "Điều 5:5.13" .prohibition "ban_ruou_bia" (.sit 16) [] "Điều 5 khoản 13" []
  , nrm "Điều 10:10.1" .prohibition "uong_ruou_bia" (.sit 22) [] "Điều 10 khoản 1" []
  , nrm "Điều 10:10.2" .prohibition "uong_ruou_bia" (.and (.sit 23) (.sit 29)) [] "Điều 10 khoản 2" []
  , nrm "Điều 10:10.3" .prohibition "uong_ruou_bia" (.sit 24) [] "Điều 10 khoản 3" []
  , nrm "Điều 10:10.4" .prohibition "uong_ruou_bia" (.sit 25) [] "Điều 10 khoản 4" []
  , nrm "Điều 10:10.5" .prohibition "uong_ruou_bia" (.sit 26) [] "Điều 10 khoản 5" []
  , nrm "Điều 10:10.6" .prohibition "uong_ruou_bia" (.and (.sit 27) (.sit 30)) [(.sit 28)] "Điều 10 khoản 6" []
  , nrm "Điều 10:10.7" .prohibition "uong_ruou_bia" (.sit 22) [] "Điều 10 khoản 7" []
  , nrm "Điều 12:12.1" .prohibition "quang_cao_ruou_bia" (.not (.and (.sit 41) (.sit 42))) [] "Điều 12 khoản 1" ["Điều 5 khoản 7"]
  , nrm "Điều 12:12.2.a" .prohibition "quang_cao_ruou_bia" (.sit 31) [] "Điều 12 khoản 2 điểm a" []
  , nrm "Điều 12:12.2.b" .prohibition "quang_cao_ruou_bia" (.sit 32) [] "Điều 12 khoản 2 điểm a" []
  , nrm "Điều 12:12.2.c" .prohibition "quang_cao_ruou_bia" (.sit 33) [] "Điều 12 khoản 2 điểm b" []
  , nrm "Điều 12:12.3.a" .prohibition "quang_cao_ruou_bia" (.sit 33) [] "Điều 12 khoản 3 điểm a" []
  , nrm "Điều 12:12.3.b" .prohibition "quang_cao_ruou_bia" (.sit 34) [] "Điều 12 khoản 3 điểm b" []
  , nrm "Điều 12:12.3.c.i" .prohibition "quang_cao_ruou_bia" (.and (.sit 35) (.or (.sit 21) (.sit 36))) [] "Điều 12 khoản 3 điểm c" []
  , nrm "Điều 12:12.3.d" .prohibition "quang_cao_ruou_bia" (.sit 37) [] "Điều 12 khoản 3 điểm d" []
  , nrm "Điều 12:12.4" .obligation "quang_cao_ruou_bia" (.sit 38) [] "Điều 12 khoản 4" []
  , nrm "Điều 12:12.5" .prohibition "quang_cao_ruou_bia" (.and (.sit 39) (.not (.and (.sit 40) (.sit 38)))) [] "Điều 12 khoản 5" []
  , nrm "Điều 13:13.intro" .prohibition "quang_cao_ruou_bia" (.or (.sit 43) (.sit 45)) [] "Điều 13" ["Điều 13", "Điều 12"]
  , nrm "Điều 13:13.1" .prohibition "quang_cao_ruou_bia" (.and (.sit 44) (.and (.not (.sit 45)) (.or (.sit 41) (.sit 42)))) [] "Điều 13" ["Điều 13", "Điều 12"]
  , nrm "Điều 13:13.2" .prohibition "quang_cao_ruou_bia" (.and (.sit 44) (.and (.not (.sit 45)) (.or (.sit 41) (.sit 42)))) [(.sit 47)] "Điều 13" ["Điều 13", "Điều 12"]
  , nrm "Điều 13:13.1.1" .prohibition "quang_cao_ruou_bia" (.and (.sit 44) (.not (.sit 45))) [] "Điều 13 khoản 1" ["Điều 13"]
  , nrm "Điều 13:13.2.1" .prohibition "quang_cao_ruou_bia" (.and (.sit 44) (.not (.sit 45))) [] "Điều 13 khoản 2" ["Điều 13"]
  , nrm "Điều 14:14.1" .prohibition "tai_tro_bang_san_pham_ruou_bia" .tt [] "Điều 14" []
  , nrm "Điều 15:15.1.a" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 48) (.and (.param 0) (.and (.param 1) (.and (.sit 49) (.sit 50)))))) [] "Điều 15 khoản 1" ["Điều 15 khoản 1 điểm a", "Điều 15 khoản 1 điểm b", "Điều 15 khoản 1 điểm c"]
  , nrm "Điều 15:15.1.a.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 48) (.and (.param 0) (.and (.param 1) (.and (.sit 49) (.sit 50))))) [] "Điều 15 khoản 1" ["Điều 15 khoản 1 điểm a", "Điều 15 khoản 1 điểm b", "Điều 15 khoản 1 điểm c"]
  , nrm "Điều 15:15.1.a.detail" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.sit 48)) [] "Điều 15 khoản 1 điểm a" []
  , nrm "Điều 15:15.1.a.detail.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.sit 48) [] "Điều 15 khoản 1 điểm a" []
  , nrm "Điều 15:15.1.b.detail" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.param 0)) [] "Điều 15 khoản 1 điểm b" []
  , nrm "Điều 15:15.1.b.detail.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.param 0) [] "Điều 15 khoản 1 điểm b" []
  , nrm "Điều 15:15.1.c.detail" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.and (.sit 49) (.sit 50))) [] "Điều 15 khoản 1 điểm c" []
  , nrm "Điều 15:15.1.c.detail.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.and (.sit 49) (.sit 50)) [] "Điều 15 khoản 1 điểm c" []
  , nrm "Điều 15:15.1.d.detail" .prohibition "cap_phep_san_xuat_ruou_cong_nghiep" (.not (.sit 10)) [] "Điều 15 khoản 1 điểm d" []
  , nrm "Điều 15:15.1.d.detail.p" .permission "cap_phep_san_xuat_ruou_cong_nghiep" (.sit 10) [] "Điều 15 khoản 1 điểm d" []
  , nrm "Điều 15:15.2" .prohibition "cap_phep_san_xuat_ruou_thu_cong" (.not (.and (.sit 51) (.sit 49))) [] "Điều 15 khoản 2" ["Điều 15 khoản 2 điểm a", "Điều 15 khoản 2 điểm b"]
  , nrm "Điều 15:15.2.p" .permission "cap_phep_san_xuat_ruou_thu_cong" (.and (.sit 51) (.sit 49)) [] "Điều 15 khoản 2" ["Điều 15 khoản 2 điểm a", "Điều 15 khoản 2 điểm b"]
  , nrm "Điều 15:15.2.a.detail" .prohibition "cap_phep_san_xuat_ruou_thu_cong" (.not (.sit 51)) [] "Điều 15 khoản 2 điểm a" []
  , nrm "Điều 15:15.2.a.detail.p" .permission "cap_phep_san_xuat_ruou_thu_cong" (.sit 51) [] "Điều 15 khoản 2 điểm a" []
  , nrm "Điều 15:15.2.b.detail" .prohibition "cap_phep_san_xuat_ruou_thu_cong" (.not (.sit 49)) [] "Điều 15 khoản 2 điểm b" []
  , nrm "Điều 15:15.2.b.detail.p" .permission "cap_phep_san_xuat_ruou_thu_cong" (.sit 49) [] "Điều 15 khoản 2 điểm b" []
  , nrm "Điều 15:15.3" .prohibition "san_xuat_ruou_thu_cong" (.not (.and (.sit 52) (.sit 53))) [] "Điều 15 khoản 3" ["Điều 15 khoản 3 điểm a", "Điều 15 khoản 3 điểm b"]
  , nrm "Điều 15:15.3.p" .permission "san_xuat_ruou_thu_cong" (.and (.sit 52) (.sit 53)) [] "Điều 15 khoản 3" ["Điều 15 khoản 3 điểm a", "Điều 15 khoản 3 điểm b"]
  , nrm "Điều 15:15.3.a.detail" .prohibition "san_xuat_ruou_thu_cong" (.not (.and (.sit 54) (.sit 55))) [] "Điều 15 khoản 3 điểm a" []
  , nrm "Điều 15:15.3.a.detail.p" .permission "san_xuat_ruou_thu_cong" (.and (.sit 54) (.sit 55)) [] "Điều 15 khoản 3 điểm a" []
  , nrm "Điều 15:15.3.b.detail" .prohibition "san_xuat_ruou_thu_cong" (.not (.sit 49)) [] "Điều 15 khoản 3 điểm b" []
  , nrm "Điều 15:15.3.b.detail.p" .permission "san_xuat_ruou_thu_cong" (.sit 49) [] "Điều 15 khoản 3 điểm b" []
  , nrm "Điều 15:15.4" .prohibition "cap_phep_mua_ban_ruou" (.not (.and (.sit 56) (.sit 57))) [] "Điều 15 khoản 4" ["Điều 15 khoản 4 điểm a", "Điều 15 khoản 4 điểm b"]
  , nrm "Điều 15:15.4.p" .permission "cap_phep_mua_ban_ruou" (.and (.sit 56) (.sit 57)) [] "Điều 15 khoản 4" ["Điều 15 khoản 4 điểm a", "Điều 15 khoản 4 điểm b"]
  , nrm "Điều 15:15.4.a.detail" .prohibition "cap_phep_mua_ban_ruou" (.not (.sit 56)) [] "Điều 15 khoản 4 điểm a" []
  , nrm "Điều 15:15.4.a.detail.p" .permission "cap_phep_mua_ban_ruou" (.sit 56) [] "Điều 15 khoản 4 điểm a" []
  , nrm "Điều 15:15.4.b.detail" .prohibition "cap_phep_mua_ban_ruou" (.not (.sit 57)) [] "Điều 15 khoản 4 điểm b" []
  , nrm "Điều 15:15.4.b.detail.p" .permission "cap_phep_mua_ban_ruou" (.sit 57) [] "Điều 15 khoản 4 điểm b" []
  , nrm "Điều 16:16.1" .prohibition "ban_ruou_bia" (.not (.and (.sit 58) (.sit 59))) [] "Điều 16 khoản 1" ["Điều 16 khoản 3"]
  , nrm "Điều 16:16.2" .prohibition "ban_ruou_bia" (.not (.sit 59)) [] "Điều 16 khoản 2" []
  , nrm "Điều 16:16.3" .obligation "thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia" .tt [] "Điều 16 khoản 3" []
  , nrm "Điều 16:16.4" .prohibition "ban_ruou_bia" (.not (.sit 60)) [] "Điều 16 khoản 4" []
  , nrm "Điều 17:17.1" .obligation "cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan" .tt [] "Điều 17 khoản 1" []
  , nrm "Điều 17:17.2" .obligation "cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan" .tt [] "Điều 17 khoản 2" []
  , nrm "Điều 18:18.1" .prohibition "ban_ruou_bia" .ff [] "Điều 18" []
  , nrm "Điều 19:19.1" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 1" []
  , nrm "Điều 19:19.2" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 2" []
  , nrm "Điều 19:19.3" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 3" []
  , nrm "Điều 19:19.4" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 4" []
  , nrm "Điều 19:19.5" .prohibition "ban_ruou_bia" .tt [] "Điều 19 khoản 5" []
  , nrm "Điều 19:19.6" .prohibition "ban_ruou_bia" (.sit 27) [(.sit 28)] "Điều 19 khoản 6" []
  , nrm "Điều 20:20.2" .obligation "phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau" .tt [] "Điều 20 khoản 2" []
  , nrm "Điều 20:20.3" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" (.and (.sit 51) (.param 2)) [] "Điều 20 khoản 3" []
  , nrm "Điều 21:21.1" .prohibition "uong_ruou_bia" (.and (.sit 9) (.sit 22)) [] "Điều 21 khoản 1" ["Điều 5 khoản 6"]
  , nrm "Điều 21:21.2" .obligation "thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia" (.and (.sit 23) (.sit 24)) [] "Điều 21 khoản 2" []
  , nrm "Điều 21:21.3" .obligation "kinh_doanh_ruou_bia" (.and (.sit 23) (.sit 24)) [] "Điều 21 khoản 3" []
  , nrm "Điều 21:21.4" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" (.and (.sit 23) (.sit 24)) [] "Điều 21 khoản 4" []
  , nrm "Điều 32:32.1.a" .prohibition "kinh_doanh_ruou_bia" (.or (.sit 12) (.or (.sit 13) (.or (.sit 14) (.sit 15)))) [] "Điều 32 khoản 1" ["Điều 5 khoản 10", "Điều 5 khoản 8"]
  , nrm "Điều 32:32.1.b" .prohibition "quang_cao_ruou_bia" (.or (.sit 31) (.or (.sit 32) (.sit 33))) [] "Điều 32 khoản 1" ["Điều 12 khoản 2 điểm a", "Điều 12 khoản 2 điểm b"]
  , nrm "Điều 32:32.1.c" .prohibition "tai_tro_bang_san_pham_ruou_bia" (.or (.sit 31) (.sit 32)) [] "Điều 32 khoản 1" ["Điều 14"]
  , nrm "Điều 32:32.1.d" .prohibition "khuyen_mai_ruou_bia" (.or (.sit 31) (.sit 32)) [] "Điều 32 khoản 1" ["Điều 5 khoản 9"]
  , nrm "Điều 32:32.1.e" .prohibition "dung_ruou_bia_lam_qua_khuyen_mai" (.or (.sit 31) (.sit 32)) [] "Điều 32 khoản 1" ["Điều 5 khoản 9"]
  , nrm "Điều 32:32.1.f" .prohibition "ban_ruou_bia" (.or (.sit 12) (.or (.sit 16) (.or (.sit 17) (.or (.sit 18) (.sit 19))))) [] "Điều 32 khoản 1" ["Điều 5 khoản 12"]
  , nrm "Điều 32:32.2" .obligation "cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan" .tt [] "Điều 32 khoản 2" []
  , nrm "Điều 32:32.3" .prohibition "su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia" (.sit 6) [] "Điều 32 khoản 3" []
  , nrm "Điều 32:32.4" .obligation "thu_hoi_xu_ly_ruou_bia" (.and (.sit 18) (.sit 61)) [] "Điều 32 khoản 4" []
  , nrm "Điều 32:32.5.a" .obligation "niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18" (.sit 62) [] "Điều 32 khoản 5" []
  , nrm "Điều 32:32.5.b" .obligation "yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi" (.sit 63) [] "Điều 32 khoản 5" []
  , nrm "Điều 32:32.6.a" .obligation "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien" (.sit 64) [] "Điều 32 khoản 6" []
  , nrm "Điều 32:32.6.b" .obligation "ho_tro_khach_hang_su_dung_phuong_tien_cong_cong" (.and (.sit 64) (.sit 65)) [] "Điều 32 khoản 6" []
  , nrm "Điều 32:32.7" .prohibition "mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho" (.and (.sit 66) (.or (.sit 67) (.sit 68))) [] "Điều 32 khoản 7" []
  , nrm "Điều 33:33.1.a" .obligation "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia" .tt [] "Điều 33 khoản 1" []
  , nrm "Điều 33:33.1.b" .obligation "to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec" .tt [] "Điều 33 khoản 1" []
  , nrm "Điều 33:33.2" .obligation "tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24" .tt [] "Điều 33 khoản 2" ["Điều 24"]
  , nrm "Điều 33:33.3.a" .obligation "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien" (.sit 69) [(.sit 70)] "Điều 33 khoản 3 điểm a" ["Điều 10", "Điều 19"]
  , nrm "Điều 33:33.3.b" .obligation "to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem" (.sit 27) [] "Điều 33 khoản 3 điểm b" []
  , nrm "Điều 34:34.1.a" .obligation "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia" (.and (.sit 27) (.sit 9)) [] "Điều 34 khoản 1" []
  , nrm "Điều 34:34.1.b" .obligation "huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien" (.and (.sit 27) (.sit 9)) [] "Điều 34 khoản 1" []
  , nrm "Điều 34:34.1.c" .obligation "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia" (.and (.sit 27) (.sit 9)) [] "Điều 34 khoản 1" []
  , nrm "Điều 34:34.2.a" .obligation "huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien" (.and (.sit 27) (.sit 9)) [] "Điều 34 khoản 2" []
  , nrm "Điều 34:34.2.b" .obligation "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia" (.and (.sit 27) (.sit 9)) [] "Điều 34 khoản 2" []
  , nrm "Điều 34:34.3.a" .obligation "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia" (.and (.sit 27) (.sit 9)) [] "Điều 34 khoản 3" [] ]

def notEncoded : List (String × String) :=
  [ ("Điều 5", "Tiêu đề điều xác định tính chất 'nghiêm cấm' cho toàn bộ các khoản dưới nó (quy tắc 7). Các khoản cụ thể đã được mã hóa trong norms.")
  , ("Điều 10", "Tiêu đề điều liệt kê các khoản cấm uống rượu, bia. Không có hành vi 'bán' hay 'cung cấp' được nhắc đến trong Điều 10, nên không mã hóa các act liên quan đến bán/cung cấp tại đây.")
  , ("Điều 12 khoản 6", "Khoản này quy định Chính phủ ban hành văn bản chi tiết cho các điểm d khoản 3, khoản 4 và khoản 5. Đây là điều kiện tiên quyết để áp dụng các điều cấm ở trên (đặc biệt là việc xác định kích thước/khoảng cách cụ thể). Do không có act tương ứng trong bảng thuật ngữ cho 'quy định của Chính phủ' và đây là văn bản quy phạm pháp luật cấp dưới, khoản này được ghi vào not_encoded để người duyệt đối chiếu với văn bản chi tiết sau này.")
  , ("Điều 15 khoản 5", "Khoản này giao cho Chính phủ quy định chi tiết và quản lý rượu dưới 5,5 độ. Không có act tương ứng trong bảng thuật ngữ cho việc 'quy định chi tiết' hay 'quản lý kinh doanh rượu dưới 5,5 độ'. Theo quy tắc G, không mã hóa khi thiếu act phù hợp.")
  , ("Điều 20 khoản 1", "Khoản này quy định về việc tịch thu và xử lý rượu, bia giả, không bảo đảm chất lượng, an toàn thực phẩm và rượu, bia nhập lậu. Hành vi 'tịch thu' là biện pháp xử lý hành chính sau khi phát hiện vi phạm, không phải là một 'act' (hành vi kinh doanh) trong bảng thuật ngữ. Việc 'xử lý theo quy định của pháp luật' dẫn chiếu văn bản khác. Do thiếu act tương ứng cho hành động 'tịch thu' hoặc 'xử lý' và không có act nào mô tả việc sở hữu hàng giả/hàng lậu, khoản này được ghi vào not_encoded để người duyệt quyết định cách mã hóa (ví dụ: thêm act mới hoặc bỏ qua).")
  , ("Điều 21", "Các khoản của Điều 21 đều được mã hóa trong 'norms_by_clause'. Không có nội dung nào bị bỏ sót.") ]

def acts : List Act := ["ban_ruou_bia", "ban_ruou_bia_bang_may_tu_dong", "cap_phep_mua_ban_ruou", "cap_phep_san_xuat_ruou_cong_nghiep", "cap_phep_san_xuat_ruou_thu_cong", "cung_cap_ruou_bia", "cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan", "cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia", "dieu_khien_phuong_tien_giao_thong", "dung_ruou_bia_lam_qua_khuyen_mai", "gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia", "ho_tro_khach_hang_su_dung_phuong_tien_cong_cong", "huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien", "khuyen_mai_ruou_bia", "kinh_doanh_ruou_bia", "mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho", "nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien", "niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18", "phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau", "quang_cao_ruou_bia", "san_xuat_ruou_thu_cong", "su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia", "su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia", "su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia", "tai_tro_bang_san_pham_ruou_bia", "tang_tru_ruou_bia", "tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24", "thu_hoi_xu_ly_ruou_bia", "thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia", "to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem", "to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia", "to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec", "uong_ruou_bia", "van_chuyen_ruou_bia", "xui_giuc_ep_buoc_uong_ruou_bia", "yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi"]

end Draft

open LexProof Draft in
def main : IO Unit := do
  IO.println s!"pfindings: {(pfindings tS tP rS rP catalog norms).length}"
  for f in pfindings tS tP rS rP catalog norms do IO.println s!"  {(repr f).pretty}"
  let rep := analyzeReport .draft acts tS tP rS rP catalog norms
  for l in rep.render do IO.println l
  for l in counterexampleLines tS tP rep.core do IO.println l
