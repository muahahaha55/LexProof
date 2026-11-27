# ADR-0034: Phạm vi sửa lỗi (bản mã hóa và đề xuất sửa văn bản); chatbot để sau Level 2

- **Status**: **Accepted** 2026-11-27 (người phụ trách dự án chọn: sửa (b) bản mã hóa và (c) văn bản; không sửa câu trả lời chatbot;
  chatbot chỉ bàn tới khi Level 2 xong, đối tượng là luật sư)
- **Ngày**: 2026-11-27
- **Liên quan**: [ADR-0031](0031-scope-down-for-thesis.md) (FR4 Won't cho bản đồ án), [ADR-0032](0032-open-level-2.md),
  [ADR-0033](0033-api-batch-translation.md), [architecture.md](../architecture.md) (Loop A, Loop B), [research-plan.md](../research-plan.md)

## Bối cảnh

Mục tiêu dài hạn của người phụ trách dự án: một lõi truy xuất, kiểm chứng và sửa lỗi mạnh, sau đó mới thêm chatbot. Repo hiện chỉ
**tìm** mâu thuẫn. FR4 (sửa lỗi dịch) đang Won't vì không có dịch tự động; nay đã có API (ADR-0033).

Có ba thứ có thể «sửa»: (a) câu trả lời của chatbot, (b) bản mã hóa khi dịch sai, (c) chính văn bản luật khi có mâu thuẫn hoặc lỗi
soạn thảo. Kernel bảo đảm được những điều khác nhau cho mỗi loại, và **không** bảo đảm được độ trung thực cho loại nào.

## Quyết định

1. **Làm (b) và (c). Không làm (a).**
2. **Trọng tâm của đề tài là kiểm chứng (verify) và đề xuất sửa.** Chatbot chỉ là cách giao tiếp với lõi đó, không phải đóng góp
   nghiên cứu. Không thiết kế, không viết mã, không đưa chatbot vào bài báo cho tới khi Level 2 xong. Khi bàn tới, đối tượng đầu
   tiên là **luật sư**.
3. Đường sửa không bao giờ thay người duyệt. Kernel chỉ chứng minh tính chất **logic** của bản sửa; bản sửa có đúng luật hay
   không, có nên sửa luật như vậy không, là việc của người.

### (b) Sửa bản mã hóa (mở lại FR4, Loop A)

Tín hiệu kích hoạt: `check` bác, Lean có finding, người duyệt bác, hoặc câu trả lời của công cụ cho một tình huống khác nhãn chuyên
gia. LLM đề xuất bản sửa; bản sửa đi lại đúng đường `check` → người duyệt như bản dịch đầu. Kernel phải chứng minh, trước khi bản
sửa được gửi tới người duyệt:

- **S1 hợp lệ**: module sau sửa qua `validate`, không finding mới.
- **S2 đúng ca**: ca kích hoạt cho kết quả bằng nhãn chuyên gia.
- **S3 cục bộ**: với mọi tình huống ngoài một vùng D khai báo trước, kết quả trước và sau sửa bằng nhau. Báo kích thước vùng thay đổi.
- **S4 không lùi**: mọi ca trước đó khớp chuyên gia vẫn khớp.

Tối đa N vòng; hết N vòng thì khoản vào `notEncoded` có lý do (đúng phát biểu gốc của FR4).

### (c) Đề xuất sửa văn bản

Đầu vào: một xung đột có chứng minh, hoặc một dấu hiệu lỗi soạn thảo có bằng chứng (ADR-0030). Công cụ sinh **nhiều** phương án từ
một tập toán tử đóng, ví dụ: thêm thứ tự ưu tiên (theo hai chiều), thêm ngoại lệ trên vùng xung đột, thu hẹp điều kiện, sửa đích
dẫn chiếu treo. Mỗi phương án kèm:

- chứng minh kernel rằng module sau sửa không còn xung đột đó (và không sinh xung đột mới trên phần đã mã hóa);
- danh sách chính xác các tình huống đổi kết quả, in bằng lời (như FR9).

Công cụ **không chọn** phương án và không xếp hạng theo giá trị pháp lý. Khái niệm mở vẫn là tham số. Câu chữ đề xuất sửa (tiếng
Việt) nếu do LLM viết thì ghi rõ là chưa kiểm. Phương án không bao giờ vào `Laws`. Kết luận chỉ có dạng «phương án này hết xung đột
trên phần đã mã hóa», không bao giờ «luật sau sửa là đúng».

## Hệ quả

- `requirements.md`: FR4 từ Won't (bản đồ án) sang Should (giai đoạn 2); thêm FR15 (đề xuất sửa văn bản), Should.
- Viết ADR thiết kế cho S1–S4 và tập toán tử (c) trước khi viết mã, như với Level 2.
- (b) cần đường dịch API (ADR-0033) và nhãn chuyên gia (đầu mục 5), nên làm sau hai việc đó.
- (c) cần xung đột thật để có ý nghĩa. `Law44` hiện nhất quán, nên đánh giá trước trên xung đột gieo (`eval/mutation/`), sau trên xung
  đột thật tìm được ở văn bản thứ hai, thứ ba. Người gán nhãn đánh giá phương án ở một vòng sau.
- Bài ICAIL 2027 không chứa (c); (b) chỉ vào nếu kịp với S1–S4 có chứng minh.
- Chưa khảo sát tài liệu về thay đổi chuẩn tắc (norm change / revision) trong logic chuẩn tắc; phải làm trước khi viết ADR thiết kế (c).
