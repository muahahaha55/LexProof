"""Build the "ask the LLM directly" baseline prompts from the blind annotator sheets (untrusted tool).

The situations and questions are copied from the same sheets people get, so the model sees nothing more and no
answer key. Run from the repo root:  python eval/baseline/build.py
"""
import hashlib
import pathlib
import re
import sys

sys.stdout.reconfigure(encoding="utf-8")
ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "eval" / "baseline"
REVIEW = ROOT / "docs" / "review"


def rows(sheet):
    """(code, cells) of each case row of a sheet; cells are the columns before the empty answer columns."""
    out = []
    for line in (REVIEW / sheet).read_text(encoding="utf-8").splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) > 3 and cells[0].isdigit():
            out.append((cells[1], cells[2:]))
    return out


def section(sheet, start):
    for line in (REVIEW / sheet).read_text(encoding="utf-8").splitlines():
        if line.startswith(start):
            return line
    raise SystemExit(f"{sheet}: missing line starting with {start!r}")


LABELS_44 = "cấm | bắt buộc | được phép | mâu thuẫn | không điều chỉnh | tùy cách hiểu | không biết"
LABELS_L2 = LABELS_44.replace("không biết", "có điều kiện | không biết") + " (câu về xử phạt: bị phạt | không bị phạt | không biết)"

HEAD = """Bạn được cung cấp các văn bản pháp luật đính kèm. Chỉ dựa vào chữ của các văn bản đó, không dùng nguồn khác,
không tìm trên mạng. Với mỗi tình huống, chọn đúng một nhãn trong: {labels}.

Trả lời bằng một mảng JSON, mỗi phần tử: {{"ma": "...", "nhan": "...", "can_cu": "điểm/khoản/điều, văn bản", "chac_chan": 1|2|3, "ghi_chu": "..."}}.
chac_chan: 1 đoán, 2 khá chắc, 3 chắc. Không bỏ ca nào. Không thêm chữ ngoài mảng JSON.

{assume}

"""


def law44():
    cases = rows("phieu-tinh-huong-A1.md")
    body = HEAD.format(labels=LABELS_44, assume=section("phieu-tinh-huong-A1.md", "**Giả định chung.**"))
    body += "".join(f"{code}. Tình huống: {c[0]}\n    Câu hỏi: {c[1]}\n" for code, c in sorted(cases))
    return body, len(cases)


def level2():
    cases = rows("phieu-level2-dot1.md")
    body = HEAD.format(labels=LABELS_L2, assume=section("phieu-level2-dot1.md", "**Giả định chung.**"))
    body += "".join(f"{code}. Ngày: {c[0]}. Tình huống: {c[1]}\n    Câu hỏi: {c[2]}\n" for code, c in cases)
    return body, len(cases)


def main():
    for name, make, want in (("prompt-law44.txt", law44, 70), ("prompt-level2.txt", level2, 14)):
        body, n = make()
        if n != want:
            raise SystemExit(f"{name}: expected {want} cases, found {n}")
        (OUT / name).write_text(body, encoding="utf-8", newline="\n")
        print(name, n, "cases, sha256", hashlib.sha256(body.encode()).hexdigest())


if __name__ == "__main__":
    main()
