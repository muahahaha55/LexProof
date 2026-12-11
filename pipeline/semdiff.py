# -*- coding: utf-8 -*-
"""Compare two translations of the same article by what they DECIDE, not by how they are written (arXiv:2605.25186,
Vernie & Grabmair: formalizations that look alike can decide differently, and the reverse). UNTRUSTED helper: it
flags situations for a person to read; it proves nothing, and it is not the Lean checker.

For every act, the outcome in a situation is the set of modalities of the norms of that act that apply there (condition
true, no exception true). Two translations agree on an act when that outcome is the same in every situation over the
atoms either of them uses for the act. Situations are all combinations of atom values (bool, or the labels of an enum
atom, from the glossary), INCLUDING combinations the atom constraints (`Atoms.valid`) would rule out, so a difference
may sit in an impossible situation: read the example before acting on it.

    python pipeline/semdiff.py A.json B.json        # two glossary-mode translations of one article
"""
import itertools
import json
import sys

import translate as T

MAX_ATOMS = 18   # 2^18 situations per act at most; above that the act is reported as «quá lớn» (not compared)


def domains(doc_id):
    _, g, _ = T.load_glossary(doc_id)
    return {e["id"]: ([True, False] if e["domain"] == "bool" else [b["label"] for b in e["domain"]])
            for e in g["atoms"] if e.get("status") != "rejected"}


def atoms_of(c, out):
    if isinstance(c, dict):
        if "sit" in c:
            out.add(c["sit"])
        elif "param" in c:
            out.add(c["param"])
        elif "not" in c:
            atoms_of(c["not"], out)
        else:
            for x in c.get("and", c.get("or", [])):
                atoms_of(x, out)
    return out


def holds(c, v):
    if c == "true":
        return True
    if c == "false":
        return False
    if "sit" in c:
        x = v[c["sit"]]
        return x == c["value"] if "value" in c else x is True
    if "param" in c:
        return v[c["param"]] is True
    if "not" in c:
        return not holds(c["not"], v)
    if "and" in c:
        return all(holds(x, v) for x in c["and"])
    return any(holds(x, v) for x in c["or"])


def applies(n, v):
    return holds(n["condition"], v) and not any(holds(e, v) for e in n.get("exceptions", []))


def outcome(norms, v):
    return frozenset(n["modality"] for n in norms if applies(n, v))


def show(v):
    return ", ".join("%s=%s" % (k, ("đúng" if x is True else "sai" if x is False else x)) for k, x in sorted(v.items()))


def diff(a, b, dom, examples=2):
    """{act: {"agree": bool | None, "atoms": n, "differ": k, "total": m, "examples": [(situation, out_a, out_b)]}};
    `agree` is None when the act uses an atom outside `dom` or more than MAX_ATOMS atoms."""
    res = {}
    for act in sorted({n["act"] for n in a + b}):
        na = [n for n in a if n["act"] == act]
        nb = [n for n in b if n["act"] == act]
        ats = set()
        for n in na + nb:
            atoms_of(n["condition"], ats)
            for e in n.get("exceptions", []):
                atoms_of(e, ats)
        ats = sorted(ats)
        if len(ats) > MAX_ATOMS or any(x not in dom for x in ats):
            res[act] = {"agree": None, "atoms": len(ats), "differ": None, "total": None, "examples": []}
            continue
        differ, total, ex = 0, 0, []
        for vals in itertools.product(*(dom[x] for x in ats)):
            v = dict(zip(ats, vals))
            total += 1
            oa, ob = outcome(na, v), outcome(nb, v)
            if oa != ob:
                differ += 1
                if len(ex) < examples:
                    ex.append((v, sorted(oa), sorted(ob)))
        res[act] = {"agree": differ == 0, "atoms": len(ats), "differ": differ, "total": total, "examples": ex}
    return res


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    a, b = (json.load(open(p, encoding="utf-8")) for p in sys.argv[1:3])
    for act, r in diff(a["norms"], b["norms"], domains(a["doc_id"])).items():
        if r["agree"] is None:
            print("%s: không so được (%d atom hoặc atom ngoài bảng thuật ngữ)" % (act, r["atoms"]))
            continue
        print("%s: %s (%d/%d tình huống khác)" % (act, "GIỐNG" if r["agree"] else "KHÁC", r["differ"], r["total"]))
        for v, oa, ob in r["examples"]:
            print("    %s → A: %s, B: %s" % (show(v), "+".join(oa) or "không norm nào", "+".join(ob) or "không norm nào"))


if __name__ == "__main__":
    main()
