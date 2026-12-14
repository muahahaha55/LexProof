# -*- coding: utf-8 -*-
"""Warning for a lost negation in a translation (UNTRUSTED helper, heuristic). It proves nothing and blocks nothing: it
marks norms a reviewer should read twice.

Two patterns of Vietnamese statutes flip the deontic polarity of the act named in the unit:

- a unit in a list of prohibitions that itself starts with a negation: «Nghiêm cấm: … 5. Không thực hiện thủ tục cấp thẻ»
  forbids NOT doing the procedure, so the act «làm thủ tục» is obligatory, not forbidden;
- a duty to stop: «có trách nhiệm: a) Chấm dứt hành vi bạo lực» makes the violence forbidden, not obligatory.

A norm sourced in such a unit is flagged when it keeps the polarity of the list (prohibition, resp. obligation) on an act
whose glossary text does not carry the negation itself. Only a cue at the START of the unit counts («yêu cầu chấm dứt…»
in the middle of a sentence is the act itself). The cue lists are short on purpose; a unit they miss gets no warning, so
«no warning» says nothing.

    python pipeline/polarity.py TRANSLATION.json [...]
"""
import json
import re
import sys

import translate as T

NEG_START = re.compile(r"^(?:\d+\.|[a-zđ]\))?\s*(không|chưa|chấm dứt|ngừng|ngưng|dừng|từ chối)\b", re.I)
FORBID_CTX = re.compile(r"(nghiêm cấm|bị cấm|\bcấm\b)", re.I)
DUTY_CTX = re.compile(r"(có trách nhiệm|có nghĩa vụ|\bphải\b|nghĩa vụ|trách nhiệm)", re.I)
PLAIN_NO = re.compile(r"\bkhông được\b", re.I)   # «không được làm X»: an ordinary prohibition, no flip


def context(seg, ref):
    """(article title, text of the enclosing clause when the unit is a point)."""
    art = next((a for a in seg["articles"] if a["number"] == ref["article"]), None)
    if art is None:
        return "", ""
    lead = art["lead_in"]["text"] if art.get("lead_in") else ""
    clause = ""
    if ref["point"] is not None:
        cl = next((c for c in art["clauses"] if c["number"] == ref["clause"]), None)
        clause = cl["text"] if cl else ""
    return art["title"] + " " + lead, clause


def expected_flip(seg, ref):
    """'prohibition' or 'obligation' when the unit flips that polarity of its list, else None (with the cue)."""
    text = T.unit_text(seg, ref)
    if not text or PLAIN_NO.search(text):
        return None, None
    title, clause = context(seg, ref)
    outer = clause if ref["point"] is not None else title
    m = NEG_START.match(text)
    if m and FORBID_CTX.search(outer):
        return "prohibition", m.group(1)
    if m and DUTY_CTX.search(outer) and not FORBID_CTX.search(outer):
        return "obligation", m.group(1)
    return None, None


def act_texts(doc_id):
    if doc_id not in T.GLOSSARY:   # a document without a glossary (web upload): acts are free names
        return {}
    _, g, _ = T.load_glossary(doc_id)
    return {a["id"]: a.get("gloss", "") for a in g.get("acts", [])}


def warnings(data, seg=None):
    """[(norm id, source, message)] for one translation (one article)."""
    seg = seg or T.load_segmented(data["doc_id"])
    gloss = act_texts(data["doc_id"])
    out = []
    for n in data.get("norms", []):
        ref = T.parse_ref(n.get("source", ""))
        if ref is None or ref["clause"] is None:
            continue
        kept, cue = expected_flip(seg, ref)
        if kept is None or n.get("modality") != kept:
            continue
        g = gloss.get(n.get("act"), n.get("act", "")).lower()
        if cue.lower() in g or (cue.lower() == "không" and "không" in g):
            continue
        out.append((n.get("id"), n["source"], "«%s» ở đầu câu đổi chiều quy định, nhưng norm vẫn là %s trên hành vi «%s»: "
                    "kiểm có mất phủ định không" % (cue, "CẤM" if kept == "prohibition" else "BẮT BUỘC", n.get("act"))))
    return out


def main(argv=None):
    sys.stdout.reconfigure(encoding="utf-8")
    for p in (argv or sys.argv[1:]):
        d = json.load(open(p, encoding="utf-8"))
        ws = warnings(d)
        print("%s: %d cảnh báo phủ định" % (p, len(ws)))
        for i, src, msg in ws:
            print("  %s (%s): %s" % (i, src, msg))


if __name__ == "__main__":
    main()
