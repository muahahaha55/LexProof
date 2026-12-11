# LexProof

Lean 4 system that checks the logical consistency of legal texts.
Graduation thesis project; research follow-up later. A journal paper has top
priority (first target: Artificial Intelligence and Law). Paper submission
is postponed (2026-11-28): work follows `docs/roadmap.md`; the venue is
chosen later. See `docs/publication-q1.md`.

## Scope
- Level 1 only: consistency WITHIN a single document (conflicting obligation /
  prohibition / permission for the same situation with no clear priority;
  dangling references).
- Also within Level 1, at lower priority (Should, FR14, ADR-0030): drafting
  defects of the encoded part (dead norm, norm covered by another on the same
  act and modality, exception that never fires). Reported apart; never part of
  the consistency conclusion; an item without a witness is «unknown», never a
  proven defect.
- Level 2 (next level, open since ADR-0032; defined in ADR-0035, Accepted):
  consistency ACROSS documents, at a point in time. Question: for a situation
  `s` at time `t`, which norms are in force and apply; if they clash, do the
  collision rules decide it (M1 higher rank wins, M2 later wins within the
  same issuer, M3 in-document priority, M4 self-declared priority), and does
  deciding it expose a cross-document defect (X1 unresolved, X2 hierarchy
  violation, X3 implicit repeal, X4 collision rules disagree -> unknown,
  X5 dangling delegation/reference, X6 beyond delegated scope, X7 diverging
  definitions). Ranks, dates, relations and cross-document atom identity are
  sourced, human-reviewed data, never inferred by an LLM. The tool never
  declares a document invalid. Until theorems L2-a (time segmentation),
  L2-b (projection) and L2-c (resolution) are proven, Level 2 results are
  candidates only, reported apart from Level 1 conclusions. Design the `Core`
  extension in an ADR before writing code. Corpus: `docs/corpus-level2.md`.
- Focus of the project: verification and repair proposals (ADR-0034):
  (b) repair of the encoding, where the kernel proves the patch valid, fixing
  the triggering case, local and non-regressing before a human reviews it;
  (c) amendment proposals for the legal text, each with a kernel proof that
  the conflict is gone and the exact list of situations whose outcome
  changes. The tool never picks an amendment; proposals never enter `Laws`.
  A chatbot is only an interface for lawyers, not a contribution. Since
  ADR-0040 (2026-12-10) the local web system may take a question in words:
  the model (Qwen3.5-9B) only maps it to facts from the reviewed atom table,
  the user confirms them, and the answer is always the deterministic one the
  case runner computes. No free-form model answer.
- Domain: legal texts in general (Vietnamese). Not university training regulations.

## Top priority: correctness
- Two kinds of correctness: soundness (Lean kernel accepts the proof) and
  faithfulness (the encoding matches the law; checked only by human review and
  expert test cases). Do not blur them.
- Results are three-valued: conflict found / consistent on the encoded part /
  unknown. Never claim a whole document is "correct". Always report what was
  encoded and reviewed.
- Fail closed: if unsure, return unknown. Never silently skip a provision.
- A case result `noNormApplies` is never shown alone: always with its scope status (clause encoded, or `outOfScope`
  because the clause is in `notEncoded`). `outOfScope` is not a pass and says nothing about the law.
- Reports (`reports/`) are produced only by `python pipeline/report.py` and are never edited by hand. A `reviewed` report
  is refused unless the case review sheet is complete and names the sha256 of the module file it was reviewed against.
- In a new `Laws` module a clause is referred to at the most specific unit the norm or case tests (e.g. a branch, not the
  whole clause when only the branch is encoded). A clause is referred to by a `ClauseRef` (`Core/ClauseRef.lean`), never by a free string:
  strings that do not parse are findings, and scope (`outOfScope`) is decided from references, not from an override table.
- Open-textured concepts ("hợp lý", "nghiêm trọng") are explicit parameters.
  The system never decides them.
- No `sorry`, no extra axioms, no `native_decide` in anything that backs a
  conclusion. Allowed axioms: propext, Classical.choice, Quot.sound
  (check with `#print axioms`).
- Every formalized rule keeps the ID of its source article.

## Layout
- `LexProof/` (Lean library): `Core` (Norm, modality, condition, exception,
  priority, source), `Laws` (one module per document), `Verify` (conflict
  checks, counterexamples), `Cert` (axiom audit).
- `pipeline/` (Python, untrusted): segmenter, LLM translation.
- `data/`, `review/`, `eval/`, `reports/`, `docs/`.
- Trust boundary: everything outside Lean is untrusted. LLM output must be
  approved by a human before it enters `Laws`.

## Docs
Documentation lives in `docs/`. Do not restate its content here; update the
file and leave this list as pointers only.
- `docs/requirements.md` — FR/NFR (ISO/IEC/IEEE 29148, ISO/IEC 25010), each with
  acceptance criterion, verification method and status.
- `docs/architecture.md` — HLD (arc42 + C4): the 4 tiers, trust boundary,
  Loop A (translate/repair) and Loop B (counterexample), risks.
- `docs/design-core.md` — LLD of `Core` and `Verify`, written from the code:
  every declaration, the two linking theorems, and what is *not* proven.
- `docs/decisions/` — one ADR per decision (MADR), `README.md` is the index.
- `docs/traceability.md` — requirement → design → Lean declaration → test, plus
  the G1/G2/G3 claims table and the **trust base** list.
- `docs/plan.md` — task-level progress tracker (status, owner, milestone); update it
  whenever a task changes state.
- `docs/roadmap.md` — goal, progress estimate (%), roadmap steps, parked items.
- `docs/conventions.md` — standards, repo layout, review checklists, and how to
  run the build and the axiom audit.
- `docs/corpus-level2.md` — Level 2 corpus (alcohol cluster D0–D11), delegation
  map, relation kinds R1–R7; AI draft.
- `docs/related-work.md` — literature survey 2019–2026 (abstracts only) and
  candidate research directions; not a decision.
- `docs/thesis-outline.md` — outline of the khóa luận (built on the project
  report) and defence slides, each chapter pointing to its sources in the repo.
- `docs/publication-q1.md` — Q1 journal targets, publication process, and the
  gap between the current evidence and the Q1 bar; not a decision.
- `docs/research-plan.md` — phase 2: contribution claim, RQ1–RQ6, evaluation
  design, risks, Level 2 research ideas I1–I8 (§8); not a decision. Workstreams and open decisions: `docs/roadmap.md`.
- `docs/report/` — project report: short version (about 10 pages, updated 2026-12-11) and the detailed 2026-11 version, and the shared HLD/LLD
  figures (`fig-*.tex`).

Read first: `docs/traceability.md` for what is actually proven versus trusted —
in particular the trust base, which includes `Atoms.valid`. Priority-cycle
detection is now proved in both directions (`cycle_of_validate_finding`,
`cycle_finding_of_reaches`) and is no longer trusted.

Entry point: `LexProof.analyze` validates before it searches. The search and
everything under it live in `LexProof.Internal` and must not be called directly.

Laws modules (atom tables + readers + norms) must go through `analyzeP` / `analyzeReport`
(`Verify/AnalyzeProjected.lean`, `Verify/AnalyzeReport.lean`); they check table and reader
findings that `analyze` does not. `analyze` is for atoms built from functions (tests, `Smoke`).
Always print the `analyzeReport` render, not only the core result: it carries the review status
(`DRAFT, NOT HUMAN REVIEWED`) and the vacuity flag (a `consistentOn` over a module with no possible
modality clash says nothing about the conditions).

`lake build` covers every module and runs two build-time audits from
`LexProof/Cert/Audit.lean`: `#audit_axioms` (whitelist only; rejects sorryAx,
native_decide/bv_decide axioms and any declared axiom) and
`#audit_encapsulation` (no `LexProof.Internal.*` use outside
`Verify.{Conflict,Tests,Smoke}`). A violation makes the build fail.

## Working decisions (not final)
- Situations are modeled over a finite domain (Bool / enum / bounded values) so
  conflicts can be found automatically. Keep `Core` extensible beyond this.
- No Mathlib for now.

## Working rules
- Run `lake build` before saying a change is done.
- Keep changes small and targeted. Do not generate code beyond what was asked.
- Ask before adding dependencies, restructuring directories, or editing
  `lakefile.toml` / `lean-toolchain`.
- Explain Lean errors in plain Vietnamese. Code and identifiers in English.
- Environment: Windows, PowerShell, repo at D:\LexProof.