# -*- coding: utf-8 -*-
"""Read what the Lean kernel checked about a reviewed module, in words (web page «Đọc kết quả»). UNTRUSTED front end:
it only collects what is already in the repository and what Lean prints; it decides nothing.

    python pipeline/readout.py Law44          prints the collected data as JSON

For a module of `LexProof/Laws/` written by `promote.py` it gathers:
- the review status and the result `analyzeReport` prints (Lean run, `report`);
- every theorem of the module, its statement, and the axioms Lean reports for it (`#print axioms`);
- each norm, as the sentence `promote.sentence` makes from the reviewed translation and the glossary, with its clause,
  its verbatim quote and the review decision (rejected norms with the reviewer's reason);
- the clauses the module does not encode, with the reason.

Nothing here is a claim about the law: a sentence says what the norm says; the theorems say what the kernel checked
about the norms.
"""
import json
import os
import re
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gate as GT       # noqa: E402
import promote as P     # noqa: E402

ROOT = P.ROOT
WORK = os.path.join(ROOT, "eval", "ask")

# What a theorem name of a promoted module means, in plain words. A theorem not listed is shown by its statement only.
MEANING = {
    "consistent": "Trên phần đã mã hóa, không có hai norm nào khắc nhau (cấm với bắt buộc hay được phép, cùng một hành "
                  "vi) cùng áp dụng cho một tình huống mà không có quy tắc ưu tiên. Kernel kiểm trên MỌI tình huống của "
                  "bảng atom, không phải trên vài ví dụ.",
    "no_conflict": "Hệ quả của định lý trên, phát biểu thẳng: với mọi cặp norm và mọi tình huống, không có xung đột.",
    "silent": "Bảng atom, bộ đọc và norm không có phát hiện cấu trúc nào (tham chiếu treo, atom sai miền, chu trình ưu tiên…).",
    "refs_parse": "Mọi tham chiếu điều khoản trong module đều đọc được thành đơn vị luật có thật.",
    "covers_articles": "Các norm ở đây đúng là norm của các module từng điều (cùng id, tính chất, hành vi, thứ tự).",
    "covers_articles_source": "Các norm ở đây có cùng nguồn, cùng dẫn chiếu và cùng số ngoại lệ với module từng điều.",
}


def module_path(name):
    return os.path.join(GT.LAWS, name + ".lean")


def theorems(text):
    """[(name, statement)] of the `theorem` declarations of a module, in file order."""
    out = []
    for m in re.finditer(r"^theorem (\S+)\s*(.*?):=", text, re.M | re.S):
        out.append((m.group(1), " ".join(m.group(2).split()).strip(" :")))
    return out


def lean_facts(name, thms):
    """Runs Lean once on the module: the lines of `report` and the axioms of every theorem."""
    ns = "LexProof.Laws." + name
    prog = ["import %s" % ns, "open LexProof %s" % ns]
    prog += ["#print axioms %s.%s" % (ns, t) for t, _ in thms]
    prog += ["def main : IO Unit := for l in report do IO.println (\"REPORT\\t\" ++ l)"]
    os.makedirs(WORK, exist_ok=True)
    fd, path = tempfile.mkstemp(suffix=".lean", prefix="_readout-", dir=WORK)
    with os.fdopen(fd, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(prog) + "\n")
    try:
        r = subprocess.run(["lake", "env", "lean", "--run", path], cwd=ROOT, capture_output=True, text=True, encoding="utf-8",
                           timeout=int(os.environ.get("LEXPROOF_READOUT_TIMEOUT", "600")))
    except subprocess.TimeoutExpired:
        raise RuntimeError("Lean không trả lời trong thời hạn khi đọc module %s" % name) from None
    finally:
        os.remove(path)
    if r.returncode != 0:
        raise RuntimeError("Lean báo lỗi:\n" + (r.stdout + r.stderr)[-3000:])
    report = [l[len("REPORT\t"):] for l in r.stdout.splitlines() if l.startswith("REPORT\t")]
    axioms = {}
    for m in re.finditer(r"'%s\.(\S+)' depends on axioms: \[([^\]]*)\]" % re.escape(ns), r.stdout):
        axioms[m.group(1)] = [a.strip() for a in m.group(2).split(",") if a.strip()]
    for m in re.finditer(r"'%s\.(\S+)' does not depend on any axioms" % re.escape(ns), r.stdout):
        axioms[m.group(1)] = []
    return report, axioms


def article_of(ref):
    m = re.match(r"^Điều (\d+)", ref or "")
    return int(m.group(1)) if m else 0


def norms_in_words(text):
    """Norms of the reviewed translations the module header lists, with sentence, quote and decision."""
    out = []
    for tr, _, sh, _ in GT.PAIR.findall(text):
        trp, shp = os.path.join(ROOT, *tr.split("/")), os.path.join(ROOT, *sh.split("/"))
        data = json.load(open(trp, encoding="utf-8"))
        _, dec = P.sheet_problems(data, trp, P.parse_sheet(open(shp, encoding="utf-8").read()))
        rejected = dict(dec["rejected"])
        gl = P.glosses(data)
        for n in data["norms"]:
            out.append({"id": n["id"], "source": n["source"], "article": article_of(n["source"]), "quote": n["quote"],
                        "modality": n["modality"], "act": n["act"], "sentence": P.sentence(n, gl),
                        "accepted": n["id"] not in rejected, "reason": rejected.get(n["id"], ""), "sheet": sh})
    return out


_CACHE = {}


def readout(name):
    """Everything the page shows; cached per module file content (a rebuilt module is read again)."""
    path = module_path(name)
    text = open(path, encoding="utf-8").read()
    key = (name, P.sha_lf(path))
    if key in _CACHE:
        return _CACHE[key]
    if not GT.REVIEWED.search(text) or not GT.PAIR.search(text):
        raise ValueError("module %s không ghi «đã duyệt» hoặc không có phiếu duyệt: trang này chỉ đọc module đã duyệt" % name)
    thms = theorems(text)
    report, axioms = lean_facts(name, thms)
    _, gate_findings = GT.audit_module(path)
    ne = re.search(r"def notEncoded : List \(String × String\) :=\s*\[(.*?)\]\s*\n\s*\n", text, re.S)
    not_encoded = re.findall(r'\("((?:[^"\\]|\\.)*)", "((?:[^"\\]|\\.)*)"\)', ne.group(1)) if ne else []
    out = {"module": name, "status": next((l for l in report if l.startswith("TRẠNG THÁI DUYỆT")), ""),
           "headline": [l for l in report if l.startswith("KẾT QUẢ") or l.startswith("Không dùng ràng buộc")],
           "report": report,
           "theorems": [{"name": t, "statement": s, "axioms": axioms.get(t), "meaning": MEANING.get(t, ""),
                         "allowed": axioms.get(t) is not None and set(axioms[t]) <= {"propext", "Classical.choice", "Quot.sound"}}
                        for t, s in thms],
           "norms": norms_in_words(text), "not_encoded": [{"clause": c, "reason": r} for c, r in not_encoded],
           "gate": gate_findings}
    _CACHE[key] = out
    return out


def main(argv=None):
    sys.stdout.reconfigure(encoding="utf-8")
    name = (argv or sys.argv[1:])[0]
    print(json.dumps(readout(name), ensure_ascii=False, indent=1))
    return 0


if __name__ == "__main__":
    sys.exit(main())
