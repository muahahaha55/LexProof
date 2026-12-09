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


def ref_schema(units):
    """A unit of the article, or a branch («nhánh (i)», project notation) of one of its clauses or points (v3: only of a
    unit that exists; v2 allowed any number, and the model wrote branches of points that do not exist)."""
    branches = ["%s nhánh (%s)" % (u, b) for u in units if " khoản " in u for b in BRANCHES]
    return {"enum": units + branches}


def schema(seg, article, doc_id, doc_type, glossary_rel=None):
    """Schema for the answer to `translate.make_prompt` (glossary mode when `glossary_rel` is given).

    v2 (after run 2): `references` take only legal units (no «nhánh», no «tiêu đề», as `translate.check` wants), and the
    lists have an upper bound, so a model cannot loop on new norms until the context is full (run 2: three answers cut
    off that way). v3 (after run 3): branches only of existing units; the bound is 2 × units + 2 (v2: 3 × units + 3 let
    Điều 5 reach 45 norms and run out of context)."""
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
    norm = {"type": "object", "additionalProperties": False,
            "required": ["id", "modality", "act", "condition", "exceptions", "source", "quote", "references"],
            "properties": {"id": TEXT, "modality": {"enum": ["prohibition", "obligation", "permission"]}, "act": SNAKE,
                           "condition": {"$ref": "#/$defs/cond"},
                           "exceptions": {"type": "array", "items": {"$ref": "#/$defs/cond"}},
                           "source": own, "quote": TEXT, "references": {"type": "array", "items": anyref, "maxItems": 8}}}
    props = {"doc_id": {"const": doc_id}, "doc_type": {"const": doc_type},
             "effective": {"type": "string", "pattern": "^[0-9]{4}-[0-9]{2}-[0-9]{2}$"}, "article": {"const": article},
             "norms": {"type": "array", "items": norm, "maxItems": cap},
             "not_encoded": {"type": "array", "maxItems": cap, "items": {"type": "object", "additionalProperties": False,
                                                       "required": ["clause", "reason"],
                                                       "properties": {"clause": own, "reason": TEXT}}},
             "assumptions": {"type": "array", "items": TEXT, "maxItems": 30}}
    required = ["doc_id", "doc_type", "effective", "article", "atoms", "norms", "not_encoded", "assumptions"]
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
    return {"type": "object", "$defs": {"cond": cond}, "properties": props, "required": required, "additionalProperties": False}
