# data/level2/ — dữ liệu Level 2 có nguồn

Thư mục cho dữ liệu **giữa các văn bản** (ADR-0035, ADR-0036): thông tin văn bản (cơ quan ban hành, bậc, ngày ban hành, khoảng hiệu
lực), quan hệ giữa văn bản (tạm ngừng, bãi bỏ, ủy quyền…), về sau là bảng đồng nhất atom và nhãn phạm vi.

Quy ước:

- Bản dữ liệu máy đọc **duy nhất** nằm trong module Lean tương ứng (`LexProof/Laws/Level2*.lean`). Tệp ở đây là **phiếu nguồn và
  phiếu duyệt**: mỗi dữ liệu một dòng, kèm câu chữ nguyên văn của văn bản tạo ra nó (chép từ `data/extracted/`, ghi số dòng), để
  người duyệt đối chiếu mà không cần đọc mã. Không có bản sao thứ hai của dữ liệu để khỏi lệch nhau.
- Phiếu ghi sha256 của module Lean và của các bản trích xuất mà nó dẫn. Đổi module thì phải lập phiếu mới.
- Mọi dữ liệu mới là `proposed`. Chỉ người duyệt chuyển sang đã duyệt, bằng cách điền phiếu; AI không điền.
- Không dữ liệu nào ở đây do LLM suy ra: chỉ chép chữ văn bản và ghi cách đọc. Cách đọc nào chưa chắc thì ghi thành câu hỏi.
- Ngày hiệu lực chỉ lấy từ điều hiệu lực của chính văn bản, không lấy từ siêu dữ liệu trang web (`data/README.md`).
- Quy ước «đến hết ngày D»: ghi là khoảng nửa mở kết thúc ở D + 1 ngày.

| Phiếu | Module Lean | Bước |
|---|---|---|
| [alcohol-s1.md](alcohol-s1.md) | `LexProof/Laws/Level2Alcohol.lean` | S1: lát cắt thời gian, Luật 44 với Nghị quyết 66.18 |
| [alcohol-s2.md](alcohol-s2.md) | `LexProof/Laws/Level2Delegation.lean` | S2: giao diện ủy quyền, Luật 44 với Nghị định 24/2020 |
| [alcohol-s2b.md](alcohol-s2b.md) | `LexProof/Laws/Level2Fill.lean` | S2b: nội dung Nghị định 24/2020 điền vào 5 atom mở (bản dịch, cần duyệt) |
| [alcohol-s3.md](alcohol-s3.md) | `LexProof/Laws/Level2C24.lean` | S3: ca C24 theo ba cách đọc và ba giả định nhãn (Nghị quyết 206/2025/QH15) |
