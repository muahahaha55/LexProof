# -*- coding: utf-8 -*-
"""JSON Schema of a translation answer, for constrained decoding of a local model (W2, step 1). UNTRUSTED helper.

The schema makes the model unable to write a value outside what `translate.check` accepts *by form*: an act or an atom
id that is not snake_case without accents, a modality that does not exist, a unit (khoản, điểm) that is not in the
segmented text of this article, a wrong document id. It cannot make the answer right: whether an atom exists in the
glossary or among the proposals, whether a quote is verbatim and whether the reading is the law are still checked
afterwards (`translate.check`, then the reviewer).
"""
SNAKE = {"type": "string", "pattern": "^[a-z][a-z0-9_]*$"}
TEXT = {"type": "string"}


def article_refs(seg, article):
    """Canonical references to the units of one article (as `translate.unit_ids`), plus its heading."""
    art = next(a for a in seg["articles"] if a["number"] == article)
    out = [art["id"], art["id"] + " tiêu đề"]
    for c in art["clauses"]:
        out.append(c["id"])
        out += [p["id"] for p in c["points"]]
    return out


BRANCHES = ("i", "ii", "iii", "iv")


def clause_of(ref):
    """The clause a unit belongs to («Điều 12 khoản 3» for «Điều 12 khoản 3 điểm c nhánh (i)»); an article is its own."""
    import re
    m = re.match(r"^Điều \d+ khoản \d+", ref)
    return m.group(0) if m else ref


def ref_schema(units):
    """A unit of the article, or a branch («nhánh (i)», project notation) of one of its clauses or points (v3: only of a
    unit that exists; v2 allowed any number, and the model wrote branches of points that do not exist)."""
    branches = ["%s nhánh (%s)" % (u, b) for u in units if " khoản " in u for b in BRANCHES]
    return {"enum": units + branches}


def unit_quote(seg, ref):
    """The verbatim text a norm sourced at `ref` may quote (v4): the unit's text without its own number «1.» / «a)»; for a
    whole article, its lead-in (or its first clause); for a heading, the heading."""
    import re
    import translate as T   # noqa: E402
    r = T.parse_ref(ref)
    art = next(a for a in seg["articles"] if a["number"] == r["article"])
    if r["clause"] is None:
        if r["heading"]:
            return art["title"]
        body = art["lead_in"]["text"] if art["lead_in"] else (art["clauses"][0]["text"] if art["clauses"] else art["title"])
        return re.sub(r"^\d+\.\s*", "", T.norm_ws(body))
    text = T.unit_text(seg, r)
    return re.sub(r"^(\d+\.|[a-zđ]\))\s*", "", text)


def closed_terms(doc_id):
    """(act ids, bool situation ids, {enum situation id: labels}, parameter ids) of the live glossary entries."""
    import translate as T   # noqa: E402
    _, g, _ = T.load_glossary(doc_id)
    live = [e for e in g["acts"] + g["atoms"] if e.get("status") != "rejected"]
    acts = sorted(e["id"] for e in live if "kind" not in e)
    bools = sorted(e["id"] for e in live if e.get("kind") == "situation" and e["domain"] == "bool")
    enums = {e["id"]: [b["label"] for b in e["domain"]] for e in live if e.get("kind") == "situation" and e["domain"] != "bool"}
    params = sorted(e["id"] for e in live if e.get("kind") == "parameter")
    return acts, bools, enums, params


REQUIREMENT = "requirement"


def _not(c):
    """Negation, without a double «not», and with De Morgan when every conjunct is itself a negation (so «not (not a and
    not b)» becomes «a or b», the shape the reviewed Điều 18 uses)."""
    if isinstance(c, dict) and "not" in c:
        return c["not"]
    if isinstance(c, dict) and "and" in c and all(isinstance(x, dict) and "not" in x for x in c["and"]):
        return {"or": [x["not"] for x in c["and"]]}
    if c == "true":
        return "false"
    if c == "false":
        return "true"
    return {"not": c}


def _conj(*parts):
    """Conjunction of conditions, flattening nested «and» and dropping «true»."""
    items = []
    for p in parts:
        if p == "true":
            continue
        items += p["and"] if isinstance(p, dict) and "and" in p else [p]
    return "true" if not items else items[0] if len(items) == 1 else {"and": items}


def compile_requirements(d):
    """v5: turn every «requirement» item into the norms the project convention gives it (rule E of the step-3 rules,
    the reviewed Điều 15, 16, 18): «X requires Y in context C» is a PROHIBITION of X when C and not Y; with
    `also_permits` (the law says meeting Y lets one do X, as in «điều kiện cấp phép»), also a PERMISSION of X when C and Y,
    with id «<id>.p». Exceptions go to the prohibition only. Deterministic and UNTRUSTED like the rest of the pipeline: the
    output still goes through `translate.check` and the reviewer. Returns a new dict; raises ValueError on a malformed item."""
    import copy
    out = copy.deepcopy(d)
    if "norms_by_clause" in out:   # run 11 (`cover`): one list per clause; flatten in schema order
        out["norms"] = [x for v in out.pop("norms_by_clause").values() for x in v]
    norms = []
    for x in out.get("norms", []):
        if x.get("modality") != REQUIREMENT:
            norms.append(x)
            continue
        for k in ("id", "act", "context", "requirement", "also_permits", "source", "quote"):
            if k not in x:
                raise ValueError("mục «requirement» %r thiếu trường %s" % (x.get("id"), k))
        base = {"act": x["act"], "source": x["source"], "quote": x["quote"], "references": x.get("references", [])}
        norms.append(dict(base, id=x["id"], modality="prohibition", condition=_conj(x["context"], _not(x["requirement"])),
                          exceptions=x.get("exceptions", [])))
        if x["also_permits"]:
            norms.append(dict(base, id=x["id"] + ".p", modality="permission", condition=_conj(x["context"], x["requirement"]),
                              exceptions=[]))
    out["norms"] = norms
    return out


def schema(seg, article, doc_id, doc_type, glossary_rel=None, closed=False, requirement=False, locked=None, cover=False):
    """Schema for the answer to `translate.make_prompt` (glossary mode when `glossary_rel` is given).

    v2 (after run 2): `references` take only legal units (no «nhánh», no «tiêu đề», as `translate.check` wants), and the
    lists have an upper bound, so a model cannot loop on new norms until the context is full (run 2: three answers cut
    off that way). v3 (after run 3): branches only of existing units; the bound is 2 × units + 2 (v2: 3 × units + 3 let
    Điều 5 reach 45 norms and run out of context).

    v4 (`closed`, glossary mode only, after run 5): the terms are closed to the glossary. An act is one of its acts; a
    situation atom is one of its ids, a bool one without «value», an enum one with exactly one of its labels; a
    parameter is one of its parameter ids (so a parameter can no longer be written as «sit»); no new term may be
    proposed (a clause that needs one goes to `not_encoded`, fail closed). The quote of a norm is the verbatim text of
    its source unit (one alternative per unit). These were the remaining `check` findings of runs 4 and 5."""
    import translate as T   # noqa: E402 - local import keeps this module importable alone
    own = ref_schema(article_refs(seg, article))
    anyref = {"enum": T.unit_ids(seg)}
    art = next(a for a in seg["articles"] if a["number"] == article)
    units = 1 + sum(1 + len(c["points"]) for c in art["clauses"])
    cap = 2 * units + 2                      # the accepted translations have at most 19 norms for 14 units (Điều 5)
    cond = {"anyOf": [
        {"enum": ["true", "false"]},
        {"type": "object", "properties": {"sit": SNAKE, "value": TEXT}, "required": ["sit"], "additionalProperties": False},
        {"type": "object", "properties": {"param": SNAKE}, "required": ["param"], "additionalProperties": False},
        {"type": "object", "properties": {"not": {"$ref": "#/$defs/cond"}}, "required": ["not"], "additionalProperties": False},
        {"type": "object", "properties": {"and": {"type": "array", "items": {"$ref": "#/$defs/cond"}, "minItems": 2}},
         "required": ["and"], "additionalProperties": False},
        {"type": "object", "properties": {"or": {"type": "array", "items": {"$ref": "#/$defs/cond"}, "minItems": 2}},
         "required": ["or"], "additionalProperties": False}]}
    band = {"type": "object", "properties": {"label": TEXT, "source": own, "note": TEXT}, "required": ["label"],
            "additionalProperties": False}
    domain = {"anyOf": [{"const": "bool"}, {"type": "array", "items": band, "minItems": 2}]}
    act = SNAKE
    if closed:
        if glossary_rel is None:
            raise ValueError("lược đồ đóng (v4) chỉ dùng với bảng thuật ngữ")
        acts, bools, enums, params = closed_terms(doc_id)
        act = {"enum": acts}
        # an empty enum is not a valid schema (Ollama refuses it): a glossary with no bool atom or no parameter gets no
        # alternative for it (laws added 2026-12-12)
        sits = [{"type": "object", "properties": {"sit": {"enum": bools}}, "required": ["sit"], "additionalProperties": False}] if bools else []
        sits += [{"type": "object", "properties": {"sit": {"const": i}, "value": {"enum": labs}}, "required": ["sit", "value"],
                  "additionalProperties": False} for i, labs in sorted(enums.items())]
        pars = [{"type": "object", "properties": {"param": {"enum": params}}, "required": ["param"],
                 "additionalProperties": False}] if params else []
        cond["anyOf"] = [cond["anyOf"][0]] + sits + pars + cond["anyOf"][3:]

    def norm_for(src, quote):
        return {"type": "object", "additionalProperties": False,
                "required": ["id", "modality", "act", "condition", "exceptions", "source", "quote", "references"],
                "properties": {"id": TEXT, "modality": {"enum": ["prohibition", "obligation", "permission"]},
                               "act": {"$ref": "#/$defs/act"}, "condition": {"$ref": "#/$defs/cond"},
                               "exceptions": {"type": "array", "items": {"$ref": "#/$defs/cond"}},
                               "source": src, "quote": quote, "references": {"$ref": "#/$defs/refs"}}}
    def requirement_for(src, quote):
        return {"type": "object", "additionalProperties": False,
                "required": ["id", "modality", "act", "context", "requirement", "also_permits", "exceptions", "source",
                             "quote", "references"],
                "properties": {"id": TEXT, "modality": {"const": REQUIREMENT}, "act": {"$ref": "#/$defs/act"},
                               "context": {"$ref": "#/$defs/cond"}, "requirement": {"$ref": "#/$defs/cond"},
                               "also_permits": {"type": "boolean"},
                               "exceptions": {"type": "array", "items": {"$ref": "#/$defs/cond"}},
                               "source": src, "quote": quote, "references": {"$ref": "#/$defs/refs"}}}
    if requirement and not closed:
        raise ValueError("mục «requirement» (v5) chỉ dùng với lược đồ đóng (v4)")
    if locked is not None and not requirement:
        raise ValueError("khóa tính chất (lần 9) cần lược đồ v5")
    if cover and locked is None:
        raise ValueError("bắt phủ từng khoản (lần 11) cần khóa tính chất")
    if closed:
        import modstep as MS   # noqa: E402
        alts, groups = [], {}
        for u in own["enum"]:
            src, quote = {"const": u}, {"const": unit_quote(seg, u)}
            if locked is None:
                alts.append(norm_for(src, quote))
                if requirement:   # v5 (after run 7): the model may write «X requires Y», compiled by compile_requirements
                    alts.append(requirement_for(src, quote))
                continue
            # run 9: the kind of rule chosen in step 1 (modstep) is the only one step 2 may write for this unit; a unit
            # labelled «không mã hóa», or a heading, gets no norm (it can still go to not_encoded)
            lab = MS.label_of(locked, u)
            if lab in (MS.COND, MS.COND_PERMIT):
                r = requirement_for(src, quote)
                r["properties"]["also_permits"] = {"const": lab == MS.COND_PERMIT}
                alts.append(r)
            elif lab in (MS.FORBID, MS.DUTY, MS.PERMIT):
                n = norm_for(src, quote)
                n["properties"]["modality"] = {"const": next(iter(MS.MODALITIES[lab]))}
                alts.append(n)
            else:
                continue
            groups.setdefault(clause_of(u), []).append(alts[-1])
        norm = {"anyOf": alts} if alts else {"type": "object", "maxItems": 0}
    else:
        norm = norm_for(own, TEXT)
    props = {"doc_id": {"const": doc_id}, "doc_type": {"const": doc_type},
             "effective": {"type": "string", "pattern": "^[0-9]{4}-[0-9]{2}-[0-9]{2}$"}, "article": {"const": article},
             "norms": {"type": "array", "items": norm, "maxItems": cap if "anyOf" in norm or not closed else 0},
             "not_encoded": {"type": "array", "maxItems": cap, "items": {"type": "object", "additionalProperties": False,
                                                       "required": ["clause", "reason"],
                                                       "properties": {"clause": own, "reason": TEXT}}},
             "assumptions": {"type": "array", "items": TEXT, "maxItems": 30}}
    required = ["doc_id", "doc_type", "effective", "article", "atoms", "norms", "not_encoded", "assumptions"]
    if cover:
        # run 11 (after run 9): every clause with a unit step 1 labelled as a rule gets at least one item, sourced at
        # that clause or one of its points / branches (Ollama ignores «prefixItems» and «contains», so the coverage is
        # an object with one required list per clause; `compile_requirements` flattens it). `not_encoded` takes only
        # the units step 1 labelled «không mã hóa» (or left unlabelled): in run 9 it was the way out of the lock.
        # same place as «norms» in the properties: Ollama writes the keys in this order, and with the list moved to the
        # end the model wrote `not_encoded` first and argued in a «reason» for 16k tokens (first try of run 11, Điều 5)
        cov = {"type": "object", "additionalProperties": False, "required": list(groups),
               "properties": {k: {"type": "array", "items": {"anyOf": v}, "minItems": 1,
                                  "maxItems": 2 * len(v) + 2} for k, v in groups.items()}}
        props = {("norms_by_clause" if k == "norms" else k): (cov if k == "norms" else x) for k, x in props.items()}
        free = [r for r in own["enum"] if MS.label_of(locked, r) not in (MS.FORBID, MS.DUTY, MS.COND, MS.COND_PERMIT,
                                                                           MS.PERMIT)]
        ne = props["not_encoded"]
        if free:
            ne["items"]["properties"]["clause"] = {"enum": free}
        else:
            ne["maxItems"] = 0
        required[required.index("norms")] = "norms_by_clause"
    if glossary_rel is None:
        atom = {"type": "object", "additionalProperties": False, "required": ["name", "source", "domain"],
                "properties": {"name": SNAKE, "source": own, "domain": domain}}
        props["atoms"] = {"type": "object", "additionalProperties": False, "required": ["situation", "parameters"],
                          "properties": {"situation": {"type": "array", "items": atom},
                                         "parameters": {"type": "array", "items": atom}}}
    else:
        props["glossary"] = {"const": glossary_rel}
        props["atoms"] = {"type": "object", "additionalProperties": False, "required": ["situation", "parameters"],
                          "properties": {"situation": {"type": "array", "maxItems": 0},
                                         "parameters": {"type": "array", "maxItems": 0}}}
        if closed:
            props["glossary_proposals"] = {"type": "object", "additionalProperties": False, "required": ["acts", "atoms"],
                                           "properties": {"acts": {"type": "array", "maxItems": 0},
                                                          "atoms": {"type": "array", "maxItems": 0}}}
        else:
            props["glossary_proposals"] = {"type": "object", "additionalProperties": False, "required": ["acts", "atoms"],
                                       "properties": {
            "acts": {"type": "array", "items": {"type": "object", "additionalProperties": False,
                                                "required": ["id", "gloss", "sources"],
                                                "properties": {"id": SNAKE, "gloss": TEXT, "sources": {"type": "array", "items": own, "minItems": 1}}}},
            "atoms": {"type": "array", "items": {"type": "object", "additionalProperties": False,
                                                 "required": ["id", "kind", "domain", "gloss", "sources"],
                                                 "properties": {"id": SNAKE, "kind": {"enum": ["situation", "parameter"]},
                                                                "domain": domain, "gloss": TEXT,
                                                                "sources": {"type": "array", "items": own, "minItems": 1}}}}}}
        required = required[:4] + ["glossary"] + required[4:] + ["glossary_proposals"]
    defs = {"cond": cond, "act": act, "refs": {"type": "array", "items": anyref, "maxItems": 8}}
    return {"type": "object", "$defs": defs, "properties": props, "required": required, "additionalProperties": False}
