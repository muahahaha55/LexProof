# -*- coding: utf-8 -*-
"""One label table for people and models (baseline protocol v2, rule 1).

The table is read from `docs/review/huong-dan-gan-nhan.md` (section «Nhiệm vụ 1»), so the blind sheet and the model
prompt carry the same definitions, word for word. Only the law's name is substituted («Luật 44» -> the law of the set).
"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
GUIDE = ROOT / "docs" / "review" / "huong-dan-gan-nhan.md"
LABELS = ("cấm", "bắt buộc", "được phép", "mâu thuẫn", "không điều chỉnh", "tùy cách hiểu", "không biết")
# secondary metric (a), declared in eval/baseline/README.md before any Law 91 answer: these two are merged
MERGE = {"được phép": "được phép|không điều chỉnh", "không điều chỉnh": "được phép|không điều chỉnh"}


def table(text=None):
    """[(label, use_when, not_when)] in the order of LABELS; raises if the guide's table changed shape."""
    text = GUIDE.read_text(encoding="utf-8") if text is None else text
    rows = {}
    for line in text.splitlines():
        c = [x.strip() for x in line.strip().strip("|").split("|")]
        if len(c) == 3:
            m = re.fullmatch(r"\*\*(.+?)\*\*", c[0])
            if m and m.group(1) in LABELS and m.group(1) not in rows:
                rows[m.group(1)] = (m.group(1), c[1], c[2])
    missing = [x for x in LABELS if x not in rows]
    if missing:
        raise SystemExit("huong-dan-gan-nhan.md: thiếu định nghĩa nhãn %s" % missing)
    return [rows[x] for x in LABELS]


def markdown(law, text=None):
    """The label table as markdown, for the blind sheet."""
    out = ["| Nhãn | Dùng khi | Không dùng khi |", "|---|---|---|"]
    for lab, use, nouse in table(text):
        out.append("| **%s** | %s | %s |" % (lab, use.replace("Luật 44", law), nouse.replace("Luật 44", law)))
    return "\n".join(out)


def plain(law, text=None):
    """The same table as plain lines, for the model prompt (markdown stripped, words unchanged)."""
    out = []
    for lab, use, nouse in table(text):
        s = "- %s: dùng khi %s" % (lab, use.replace("Luật 44", law))
        if nouse:
            s += ". Không dùng khi: %s" % nouse.replace("Luật 44", law)
        out.append(s.replace("**", ""))
    return "\n".join(out)


def norm(label):
    return re.sub(r"\s+", " ", str(label or "")).strip().lower()
