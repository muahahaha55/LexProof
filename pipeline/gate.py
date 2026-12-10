# -*- coding: utf-8 -*-
"""G2.1 (ADR-0011): the review gate, checked on what is in `LexProof/Laws/`, not only when `promote.py` runs.
UNTRUSTED tool; it proves nothing about the law.

    python pipeline/gate.py

`promote.py` refuses a translation without a complete sheet, but a module can also be written or edited by hand.
This audit reads every `LexProof/Laws/*.lean`: a module whose `status` is `.reviewed` must list its review sheets
(the «Review sheets:» header that `promote.py` writes), and for each listed pair the translation and the sheet must
exist, have the sha256 the header names, and pass `promote.sheet_problems` today (complete, about this exact
translation, terms unchanged in meaning). A module without `.reviewed` is a draft and is reported as one by
`analyzeReport`; it is listed, not refused.

What passing means: every module that claims review points at sheets that are complete and match. It does not check
that the norms in the Lean file are the ones the sheet accepted (the module is generated from them by `promote.py`),
nor who ticked the boxes, nor whether the answers are right.
"""
import glob
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import promote as P   # noqa: E402

LAWS = P.LAWS
REVIEWED = re.compile(r'^def status : ReviewStatus := \.reviewed "([^"]*)"', re.M)
PAIR = re.compile(r"^\* `([^`]+)` \(sha256 `([0-9a-f]{64})`\), sheet `([^`]+)` \(sha256 `([0-9a-f]{64})`\)", re.M)


def audit_module(path):
    """(claims review?, findings) for one Lean module."""
    text = open(path, encoding="utf-8").read()
    if not REVIEWED.search(text):
        return False, []
    name = os.path.basename(path)
    pairs = PAIR.findall(text)
    if not pairs:
        return True, ["%s: «.reviewed» nhưng không liệt kê phiếu duyệt nào («Review sheets:»)" % name]
    out = []
    who = REVIEWED.search(text).group(1)
    for tr, tsha, sh, ssha in pairs:
        trp, shp = os.path.join(P.ROOT, *tr.split("/")), os.path.join(P.ROOT, *sh.split("/"))
        if not os.path.exists(trp) or not os.path.exists(shp):
            out.append("%s: thiếu tệp %s" % (name, tr if not os.path.exists(trp) else sh))
            continue
        if P.sha_lf(trp) != tsha:
            out.append("%s: bản dịch %s đã đổi sau khi đưa vào (sha256 khác)" % (name, tr))
        if P.sha_lf(shp) != ssha:
            out.append("%s: phiếu %s đã đổi sau khi đưa vào (sha256 khác)" % (name, sh))
        data = json.load(open(trp, encoding="utf-8"))
        sheet = P.parse_sheet(open(shp, encoding="utf-8").read())
        if sheet["reviewer"] != who:
            out.append("%s: «status» ghi người duyệt «%s» nhưng phiếu %s ghi «%s»" % (name, who, sh, sheet["reviewer"]))
        out += ["%s: %s: %s" % (name, sh, f) for f in P.sheet_problems(data, trp, sheet)[0]]
    return True, out


def audit(laws=LAWS):
    reviewed, drafts, findings = [], [], []
    for p in sorted(glob.glob(os.path.join(laws, "*.lean"))):
        claims, fs = audit_module(p)
        (reviewed if claims else drafts).append(os.path.basename(p))
        findings += fs
    return reviewed, drafts, findings


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    reviewed, drafts, findings = audit()
    print("module ghi «đã duyệt»: %d (%s)" % (len(reviewed), ", ".join(reviewed)))
    print("module bản nháp (không ghi «đã duyệt»): %d" % len(drafts))
    for f in findings:
        print("PHÁT HIỆN: " + f)
    print("cổng duyệt: %s" % ("đạt" if not findings else "KHÔNG đạt (%d phát hiện)" % len(findings)))
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main())
