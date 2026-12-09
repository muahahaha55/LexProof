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


def ref_schema(units, article=None):
    branch = {"type": "string",
              "pattern": "^Điều %s khoản [0-9]+( điểm [a-zđ])? nhánh \\((i|ii|iii|iv|v|vi)\\)$" % (article or "[0-9]+")}
    return {"anyOf": [{"enum": units}, branch]}


def schema(seg, article, doc_id, doc_type, glossary_rel=None):
    """Schema for the answer to `translate.make_prompt` (glossary mode when `glossary_rel` is given)."""
    import translate as T   # noqa: E402 - local import keeps this module importable alone
    own = ref_schema(article_refs(seg, article), article)
    anyref = ref_schema(T.unit_ids(seg) + ["Điều %d tiêu đề" % a["number"] for a in seg["articles"]])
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
                           "source": own, "quote": TEXT, "references": {"type": "array", "items": anyref}}}
    props = {"doc_id": {"const": doc_id}, "doc_type": {"const": doc_type},
             "effective": {"type": "string", "pattern": "^[0-9]{4}-[0-9]{2}-[0-9]{2}$"}, "article": {"const": article},
             "norms": {"type": "array", "items": norm},
             "not_encoded": {"type": "array", "items": {"type": "object", "additionalProperties": False,
                                                       "required": ["clause", "reason"],
                                                       "properties": {"clause": own, "reason": TEXT}}},
             "assumptions": {"type": "array", "items": TEXT}}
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
