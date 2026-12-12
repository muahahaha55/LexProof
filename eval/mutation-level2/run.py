"""Level 2 mutation run (docs/experiments.md#mutation-level2). Untrusted tool; it only edits, builds and restores files.

usage: python -I eval/mutation-level2/run.py  (from the repo root)
"""
import subprocess, sys, time, pathlib
sys.stdout.reconfigure(encoding='utf-8')
ROOT = pathlib.Path.cwd()
T = ["LexProof.Verify.TimelineTests", "LexProof.Verify.DelegationTests", "LexProof.Verify.ResolveTests",
     "LexProof.Laws.Level2Alcohol", "LexProof.Laws.Level2Delegation", "LexProof.Laws.Level2C24"]
M = [
 ("C1", "LexProof/Core/Doc.lean", "decide (i.since.key ≤ k) && (match", "decide (i.since.key < k) && (match", T),
 ("C2", "LexProof/Core/Doc.lean", "some u => !decide (u.key ≤ k))", "some u => !decide (u.key < k))", T),
 ("C3", "LexProof/Core/Doc.lean", "(t.ref == u.ref || t.ref.isAncestorOf u.ref)", "(t.ref == u.ref)", T),
 ("C4", "LexProof/Core/Doc.lean", "  | .repeals _ t d => t.covers u && decide (d.key ≤ k)", "  | .repeals _ t _ => t.covers u", T),
 ("C5", "LexProof/Core/Doc.lean", "decide (1 ≤ d.day) && decide (d.day ≤ daysIn d.year d.month)", "decide (1 ≤ d.day) && decide (d.day ≤ 31)", T),
 ("C6", "LexProof/Verify/Resolve.lean", "  if dx.rank < dy.rank then .wins .first .m1", "  if dy.rank < dx.rank then .wins .first .m1", T),
 ("C7", "LexProof/Verify/Resolve.lean", "(if dy.issued.key < dx.issued.key then .wins .first .m2", "(if dx.issued.key < dy.issued.key then .wins .first .m2", T),
 ("C8", "LexProof/Verify/Resolve.lean", "                !excluded.any (ty.contains ·) then some conds else none", "                true then some conds else none", T),
 ("C9", "LexProof/Verify/Resolve.lean", "grantee == dx.issuer && window.containsKey k &&", "grantee == dx.issuer &&", T),
 ("C10", "LexProof/Verify/Resolve.lean", "| .wins .first _ => .base b | _ => .disagree .first b)", "| .wins .first _ => .base b | _ => .base (.wins .first .m1))", T),
 ("C11", "LexProof/Verify/Standing.lean", "if (c.rels.any fun | .basedOn _ d b => d == ds.id && b == a.doc | _ => false) &&", "if true &&", T),
 ("C12", "LexProof/Verify/Standing.lean", "  | .strict, _ => some false", "  | .strict, _ => some true", T),
 ("C13", "LexProof/Verify/Delegation.lean", "d.fills == some id && isOn st d.unit", "d.fills == some id", T),
 ("C14", "LexProof/Verify/Delegation.lean", "if doc.issuer == g.to then [] else", "if true then [] else", T),
 ("C15", "LexProof/Verify/Fill.lean", "  | .not c => .not (subst i d c)", "  | .not c => .not c", T + ["LexProof.Laws.Level2Fill"]),
 ("C16", "LexProof/Verify/Timeline.lean", "(if d.inForce.nonempty then [] else", "(if true then [] else", T),
 ("D1", "LexProof/Laws/Level2Alcohol.lean", "private def d3during : Interval := { since := ⟨2026, 7, 1⟩, until? := some ⟨2027, 3, 1⟩ }", "private def d3during : Interval := { since := ⟨2026, 7, 1⟩, until? := some ⟨2027, 2, 28⟩ }", T),
 ("D2", "LexProof/Laws/Level2Alcohol.lean", "{ article := 5, clause := some 11, branch := some \"i\" }⟩ d3during", "{ article := 5, clause := some 11, branch := some \"ii\" }⟩ d3during", T),
 ("D3", "LexProof/Laws/Level2Alcohol.lean", "issuer := \"Chính phủ\", rank := 5, rankSource := rankOf 5", "issuer := \"Chính phủ\", rank := 2, rankSource := rankOf 5", T),
 ("D4", "LexProof/Laws/Level2C24.lean", "⟨d11, { article := 4, clause := some 2 }⟩ \"Chính phủ\" 2", "⟨d11, { article := 4, clause := some 2 }⟩ \"Thủ tướng Chính phủ\" 2", T),
 ("D5", "LexProof/Laws/Level2C24.lean", "def basis : Relation := .basedOn ⟨d3, .preamble⟩ d3 d11", "def basis : Relation := .basedOn ⟨d3, .preamble⟩ d3 d3", T),
 ("D6", "LexProof/Laws/Level2Delegation.lean", "[atomSizeDist, atomWarning, atomAgeFilter]", "[atomSizeDist, atomAgeFilter]", T),
 ("D7", "LexProof/Laws/Level2Delegation.lean", "inForce := { since := ⟨2020, 2, 24⟩ }", "inForce := { since := ⟨2020, 1, 1⟩ }", T),
 ("D8", "LexProof/Laws/Level2Delegation.lean", ".details (u2 5 (some 3)) (some \"L44.12.6\") [atomWarning]", ".details (u2 5 (some 3)) (some \"L44.12.3.c\") [atomWarning]", T),
 ("D9", "LexProof/Laws/Level2Fill.lean", "(lr (openAtoms[0]!), .and lt55 (.and (nd 0) (nd 1)))", "(lr (openAtoms[0]!), .and lt55 (nd 0))", T + ["LexProof.Laws.Level2Fill"]),
]
out = ROOT / ("eval/mutation-level2/results.tsv" if not sys.argv[1:] else "eval/mutation-level2/results-rerun.tsv")
rows = ["id\tfile\tresult\tfirst_error_file\tseconds"]
only = set(sys.argv[1:])
for mid, f, old, new, targets in M:
    if only and mid not in only: continue
    p = ROOT / f
    orig = p.read_bytes()
    txt = orig.decode("utf-8")
    if txt.count(old) != 1:
        rows.append(f"{mid}\t{f}\tINVALID(match={txt.count(old)})\t-\t0"); print(rows[-1], flush=True); continue
    p.write_bytes(txt.replace(old, new).encode("utf-8"))
    t0 = time.time()
    try:
        r = subprocess.run(["lake", "build", *targets], capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=1800)
        log = r.stdout + r.stderr
        (ROOT / "eval/mutation-level2/logs").mkdir(exist_ok=True)
        (ROOT / f"eval/mutation-level2/logs/{mid}.log").write_text(f"returncode={r.returncode}\n" + log, encoding="utf-8")
        if r.returncode == 0:
            res, ferr = "SURVIVED", "-"
        else:
            ferr = "-"
            for line in log.splitlines():
                if "error:" in line and ".lean:" in line:
                    ferr = line.split("error:")[1].strip().split(":")[0] if line.strip().startswith("error:") else line.split(":")[0]
                    break
            res = "KILLED_BY_PROOF" if ferr.replace("\\", "/").endswith(f) else "KILLED"
    except subprocess.TimeoutExpired:
        res, ferr = "TIMEOUT", "-"
    finally:
        p.write_bytes(orig)
    rows.append(f"{mid}\t{f}\t{res}\t{ferr}\t{int(time.time()-t0)}"); print(rows[-1], flush=True)
out.write_text("\n".join(rows) + "\n", encoding="utf-8")
