# -*- coding: utf-8 -*-
"""Put the ten draft laws of eval/laws10 into the local web system (pipeline/web.py), for trying it out.

    python eval/laws10/to_web.py [--force]

For each law of laws.json it builds eval/web/<slug>/ (ignored by git): the extracted text and segmentation of the
repo (data/), every translation of out/<law>/ that exists (saved through `web.save_translation`, so `check` runs
again), and one Lean run (`web.run_lean_job`). The segmentation the web would make itself must equal the repo one,
otherwise the law is refused. Glossaries and translations stay AI drafts, not reviewed. Nothing goes into `Laws`.
A folder made by an earlier run of this script is replaced with --force; any other folder is never touched.
"""
import argparse
import datetime
import hashlib
import json
import os
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
import web as W   # noqa: E402

ORIGIN = "ollama:qwen3.5:9b, công thức W2 lần 11 (eval/laws10), bảng thuật ngữ AI chưa duyệt"
MARK = "eval/laws10/to_web.py"


def sha(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def import_law(law, force):
    doc, stem = law["doc_id"], law["doc_id"].replace("/", "-")
    slug = W.slug_of(doc)
    d = W.doc_dir(slug)
    if os.path.exists(d):
        meta = os.path.join(d, "meta.json")
        made_here = os.path.exists(meta) and json.load(open(meta, encoding="utf-8")).get("imported_by") == MARK
        if not (force and made_here):
            return "bỏ qua: đã có %s%s" % (W.rel(d), "" if made_here else " (không do script này tạo, không đụng)")
        shutil.rmtree(d)
    os.makedirs(os.path.join(d, "translations"))
    try:
        ext = os.path.join(ROOT, "data", "extracted", stem + ".txt")
        shutil.copyfile(ext, os.path.join(d, "extracted.txt"))
        W.save_json(os.path.join(d, "meta.json"), {
            "doc_id": doc, "title": law["title"], "doc_type": "law", "effective": law["effective"], "slug": slug,
            "source_name": "data/extracted/%s.txt (Công báo, xem data/README.md)" % stem, "source_sha256": sha(ext),
            "kind": "text", "imported_by": MARK,
            "notes": ["Nạp sẵn từ eval/laws10: bảng thuật ngữ do AI soạn (chưa duyệt), bản dịch do Qwen3.5-9B làm "
                      "(chưa duyệt). Kết quả Lean chỉ là nháp; xem eval/laws10/README.md."],
            "created": datetime.datetime.now().isoformat(timespec="seconds")})
        seg, _ = W.segment_doc(slug)
        repo = json.load(open(os.path.join(ROOT, "data", "segmented", stem + ".json"), encoding="utf-8"))
        if (seg["articles"], seg["chapters"]) != (repo["articles"], repo["chapters"]):
            raise ValueError("tách điều khoản trên web khác data/segmented/%s.json" % stem)
        W.register(slug)
        out = os.path.join(HERE, "out", stem)
        kept = []
        for n in law["articles"]:
            p = os.path.join(out, "article%d.compiled.json" % n)
            if not os.path.exists(p):
                continue
            findings, _ = W.save_translation(slug, n, open(p, encoding="utf-8").read(), ORIGIN)
            kept.append("Điều %d%s" % (n, "" if not findings else " (%d phát hiện)" % len(findings)))
        res = W.run_lean_job(slug)
    except Exception:
        shutil.rmtree(d, ignore_errors=True)
        raise
    return "%s; %s" % (", ".join(kept), res["headline"])


def main(argv=None):
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--force", action="store_true", help="thay thư mục do chính script này tạo lần trước")
    a = ap.parse_args(argv)
    for law in json.load(open(os.path.join(HERE, "laws.json"), encoding="utf-8")):
        print("%s: %s" % (law["doc_id"], import_law(law, a.force)), flush=True)


if __name__ == "__main__":
    main()
