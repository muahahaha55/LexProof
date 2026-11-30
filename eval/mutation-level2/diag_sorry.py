import subprocess, sys, pathlib, re
sys.stdout.reconfigure(encoding='utf-8')
ROOT = pathlib.Path.cwd()
T = ["LexProof.Verify.TimelineTests", "LexProof.Verify.DelegationTests", "LexProof.Verify.ResolveTests",
     "LexProof.Laws.Level2Alcohol", "LexProof.Laws.Level2Delegation", "LexProof.Laws.Level2C24"]
def swap_proof(txt, header, until):
    i = txt.index(header); j = txt.index(":= by", i) + len(":= by"); k = txt.index(until, j)
    return txt[:j] + "\n  sorry\n\n" + txt[k:]
cases = {
 "C1": [("LexProof/Core/Doc.lean", lambda t: t.replace("decide (i.since.key ≤ k) && (match", "decide (i.since.key < k) && (match")),
        ("LexProof/Verify/Timeline.lean", lambda t: swap_proof(t, "theorem Interval.containsKey_congr", "theorem Relation.blocksAt_congr"))],
 "C2": [("LexProof/Core/Doc.lean", lambda t: t.replace("some u => !decide (u.key ≤ k))", "some u => !decide (u.key < k))")),
        ("LexProof/Verify/Timeline.lean", lambda t: swap_proof(t, "theorem Interval.containsKey_congr", "theorem Relation.blocksAt_congr"))],
 "C9": [("LexProof/Verify/Resolve.lean", lambda t: swap_proof(t.replace("grantee == dx.issuer && window.containsKey k &&", "grantee == dx.issuer &&"), "theorem resolve_congr", "end LexProof"))],
}
for mid, edits in cases.items():
    origs = {}
    try:
        for f, fn in edits:
            p = ROOT / f
            origs.setdefault(p, p.read_bytes())
            p.write_bytes(fn(p.read_bytes().decode("utf-8")).encode("utf-8"))
        r = subprocess.run(["lake", "build", *T], capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=1800)
        errs = [l for l in (r.stdout + r.stderr).splitlines() if l.startswith("error:") and ".lean:" in l]
        print(mid, "rc=", r.returncode, "|", errs[:2], flush=True)
    finally:
        for p, b in origs.items(): p.write_bytes(b)
