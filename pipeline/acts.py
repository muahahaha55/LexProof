# -*- coding: utf-8 -*-
"""B3: the blind spot of act names (ADR-0004: an act is an opaque id). UNTRUSTED tool; it proves nothing.

    python pipeline/acts.py report 44/2019/QH14       act catalog, first uses, near pairs and their edges
    python pipeline/acts.py check  TRANSLATION.json   norms that use an act in a clause it was never reviewed for

Two checks, both warnings for a reviewer, never findings about the law:

1. **First use of an act in a clause.** The checker cannot tell that a norm of «Điều 19 khoản 2» should be about
   `ban_ruou_bia` and not `khuyen_mai_ruou_bia`: both are valid ids. But a person has already said, for each act,
   where it comes from (the glossary `sources`) and where it was used (norms accepted on review sheets of reviewed
   modules). A norm whose (act, clause) is in neither is a *first use*: the review sheet marks it, so the reviewer
   looks at that pair on purpose. A clause that names several acts («Bán, cung cấp, khuyến mại …») stays a blind
   spot: swapping between them is not a first use.
2. **Near pairs.** Acts whose ids share a two-syllable word are listed with the entailment edges (ADR-0029) between them,
   either direction, and their status. A pair with no edge is a decision nobody has made yet, not a finding.
"""
import argparse
import functools
import glob
import itertools
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import translate as T   # noqa: E402

ROOT = T.ROOT
ART = re.compile(r"^Điều (\d+)")
# two-syllable words that many acts of a document share: they say nothing about which act it is
STOP = {"ruou_bia", "du_lieu", "lieu_ca", "ca_nhan", "co_quan", "quan_to", "to_chuc", "nguoi_chua", "chua_du", "du_18",
        "cho_nguoi", "bia_tai", "bia_lam", "cua_ruou", "ruou_cong", "ruou_thu", "thu_cong", "cong_nghiep"}


def article(ref):
    m = ART.match(ref or "")
    return int(m.group(1)) if m else None


def covers(src, clause):
    """`src` (a glossary source or an earlier use) covers `clause`: same unit, one inside the other, or the heading of
    the clause's article (an act named in an article heading is the act of that article's clauses)."""
    if not src or not clause:
        return False
    if src.endswith("tiêu đề") or src.endswith("(tiêu đề)"):
        return article(src) is not None and article(src) == article(clause)
    return clause == src or clause.startswith(src + " ") or src.startswith(clause + " ")


@functools.lru_cache(maxsize=None)
def reviewed_uses(doc_id):
    """(act, clause) of every norm accepted on a review sheet of a reviewed module of `doc_id`."""
    import gate as GT      # noqa: E402 - gate imports promote, which imports this module's siblings
    import promote as P    # noqa: E402
    out = set()
    for path in sorted(glob.glob(os.path.join(GT.LAWS, "*.lean"))):
        text = open(path, encoding="utf-8").read()
        if not GT.REVIEWED.search(text):
            continue
        for tr, _, sh, _ in GT.PAIR.findall(text):
            trp, shp = os.path.join(ROOT, *tr.split("/")), os.path.join(ROOT, *sh.split("/"))
            if not (os.path.exists(trp) and os.path.exists(shp)):
                continue
            data = json.load(open(trp, encoding="utf-8"))
            if data.get("doc_id") != doc_id:
                continue
            problems, dec = P.sheet_problems(data, trp, P.parse_sheet(open(shp, encoding="utf-8").read()))
            if problems:
                continue
            ok = {i for i, _ in dec["accepted"]}
            out |= {(n["act"], n["source"]) for n in data["norms"] if n["id"] in ok}
    return frozenset(out)


def known_uses(doc_id, extra=()):
    """Glossary sources of every live act, reviewed uses, and `extra` (act, clause) pairs."""
    _, g, _ = T.load_glossary(doc_id)
    out = {(e["id"], s) for e in g["acts"] if e.get("status") != "rejected" for s in e.get("sources", [])}
    return out | reviewed_uses(doc_id) | set(extra)


def first_use(act, clause, known):
    return not any(a == act and covers(s, clause) for a, s in known)


def first_uses(data, known=None):
    """Norms of a translation whose act is used in a clause no reviewed source or use covers: [(norm id, act, clause,
    clauses the act is known for)]."""
    known = known_uses(data["doc_id"]) if known is None else known
    out = []
    for n in data.get("norms", []):
        if first_use(n["act"], n["source"], known):
            out.append((n["id"], n["act"], n["source"], sorted({s for a, s in known if a == n["act"]})))
    return out


def words(act_id):
    """Pairs of adjacent syllables of an id (most Vietnamese words have two: «cung_cap», «khuyen_mai»); single
    syllables are too ambiguous without tone marks («cong», «dong»)."""
    t = act_id.split("_")
    return {"_".join(t[k:k + 2]) for k in range(len(t) - 1)} - STOP


def near_pairs(doc_id, edges_path=None):
    """[(a, b, shared words, [edge descriptions])] for act pairs that share a content word."""
    _, g, _ = T.load_glossary(doc_id)
    acts = sorted(e["id"] for e in g["acts"] if e.get("status") != "rejected")
    edges = []
    p = edges_path or os.path.join(ROOT, "data", "edges", doc_id.replace("/", "-") + ".json")
    if os.path.exists(p):
        edges = json.load(open(p, encoding="utf-8"))["edges"]
    out = []
    for a, b in itertools.combinations(acts, 2):
        shared = words(a) & words(b)
        if shared:
            es = ["%s %s ⇒ %s (%s)" % (e["id"], e["src"], e["dst"], e["status"]) for e in edges
                  if {e["src"], e["dst"]} == {a, b}]
            out.append((a, b, sorted(shared), es))
    return out


def main(argv=None):
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("report")
    r.add_argument("doc_id")
    c = sub.add_parser("check")
    c.add_argument("translation")
    a = ap.parse_args(argv)
    if a.cmd == "check":
        data = json.load(open(a.translation, encoding="utf-8"))
        fu = first_uses(data)
        for nid, act, cl, where in fu:
            print("LẦN ĐẦU: norm %s dùng act «%s» ở «%s»; act này mới được duyệt cho: %s" % (nid, act, cl, "; ".join(where) or "(chưa khoản nào)"))
        print("%d norm, %d lần đầu dùng act ở khoản mới (cảnh báo cho người duyệt, không phải lỗi)" % (len(data["norms"]), len(fu)))
        return 0
    _, g, _ = T.load_glossary(a.doc_id)
    known = known_uses(a.doc_id)
    print("# Danh mục hành vi: %s (%d act)\n" % (a.doc_id, len(g["acts"])))
    for e in g["acts"]:
        uses = sorted({s for x, s in known if x == e["id"]})
        print("- %s [%s]: %s. Khoản đã duyệt: %s" % (e["id"], e.get("status"), e["gloss"], "; ".join(uses)))
    pairs = near_pairs(a.doc_id)
    open_pairs = [p for p in pairs if not p[3]]
    print("\n# Cặp gần nghĩa (chung từ): %d; chưa có cạnh nào: %d\n" % (len(pairs), len(open_pairs)))
    for x, y, sh, es in pairs:
        print("- %s ~ %s (chung: %s): %s" % (x, y, ", ".join(sh), "; ".join(es) if es else "CHƯA CÓ QUYẾT ĐỊNH"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
