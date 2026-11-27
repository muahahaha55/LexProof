# ADR-0032: Mở Level 2 và chọn văn bản thứ hai, thứ ba

- **Status**: **Accepted** 2026-11-27 (người phụ trách dự án chọn: mở Level 2, thêm cả hai văn bản; trả lời Q1 và Q5 trong `roadmap.md`)
- **Ngày**: 2026-11-27
- **Liên quan**: [roadmap.md](../roadmap.md) (Giai đoạn 2, đầu mục 2 và 4), [research-plan.md](../research-plan.md) (RQ1), [ADR-0031](0031-scope-down-for-thesis.md), [ADR-0033](0033-api-batch-translation.md)

## Bối cảnh

Level 1 tạm coi là xong (2026-11-27). Module gộp `Law44` có kết luận nhất quán không rỗng, nhưng chỉ ở 4 act của Điều 15, và
chưa có phát hiện nào được chuyên gia xác nhận. `CLAUDE.md` ghi «không làm Level 2». Roadmap chỉ ra Level 2 (luật với nghị định
hướng dẫn) là đường ngắn nhất tới một xung đột thật; một luật khác lĩnh vực có nhiều quyền thì cho Level 1 có nội dung.

## Quyết định

1. **Mở Level 2**: nhất quán **giữa** các văn bản, gồm thứ bậc hiệu lực (văn bản cấp trên thắng cấp dưới), văn bản sau thắng văn
   bản trước khi cùng cấp, ngày hiệu lực, và dẫn chiếu chéo giữa văn bản.
2. **Văn bản thứ hai (Level 2)**: nghị định quy định chi tiết Luật 44/2019/QH14. Trước khi mã hóa phải tra trên nguồn chính thức
   số hiệu, ngày hiệu lực và các văn bản sửa đổi còn hiệu lực, rồi ghi vào `data/`; không dùng số hiệu nhớ lại.
3. **Văn bản thứ ba (Level 1)**: một luật khác lĩnh vực có nhiều quy định «được» bên cạnh «cấm» và «phải», để kết luận nhất quán
   không rỗng ở nhiều act. Chọn cụ thể ở bước 4 của roadmap, theo tiêu chí: có cả ba modality trên cùng act, ≤ 60 điều, có văn
   bản hướng dẫn (dùng lại cho Level 2 sau này).

## Ràng buộc giữ nguyên

- Ba giá trị, fail closed, ranh giới tin cậy, mọi norm giữ ID nguồn: áp nguyên cho Level 2.
- Kết luận Level 2 chỉ được nêu sau khi có định lý liên kết mở rộng (phép chiếu và tìm kiếm vẫn đúng khi có thứ bậc và thời gian).
  Trước đó, kết quả Level 2 chỉ là **ứng viên**, báo riêng, không gộp vào kết luận Level 1.
- Kết luận Level 1 hiện có không đổi; module `Laws` hiện có không sửa vì quyết định này.
- Ngày hiệu lực và thứ bậc là dữ liệu có nguồn, người duyệt; không suy ra bằng LLM.

## Hệ quả

- Sửa phần Scope trong `CLAUDE.md`.
- Mục tạm gác «Nghị quyết 66.18/2026/NQ-CP và ca C24» nay thuộc phạm vi; vẫn chờ câu trả lời Q8–Q10 của người đối chiếu.
- Việc kỹ thuật kế tiếp: thiết kế mở rộng `Core` (văn bản, cấp, ngày hiệu lực, quan hệ hướng dẫn) và định lý liên kết; ghi
  thành ADR riêng trước khi viết mã.
