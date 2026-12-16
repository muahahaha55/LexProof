import Lean
-- Every module under LexProof/ must be imported here, or the audits below do not
-- see it. `ci/audit-coverage.sh` fails if one is missing.
import LexProof.Basic
import LexProof.Core.Finite
import LexProof.Core.Norm
import LexProof.Core.AtomTable
import LexProof.Verify.Validate
import LexProof.Verify.Conflict
import LexProof.Verify.Projection
import LexProof.Verify.ProjectedCheck
import LexProof.Verify.AnalyzeProjected
import LexProof.Verify.AnalyzeReport
import LexProof.Verify.ClashPairs
import LexProof.Verify.Cases
import LexProof.Core.Render
import LexProof.Laws.AlcoholSale
import LexProof.Laws.AlcoholSaleCases
import LexProof.Verify.CasesScoped
import LexProof.Core.NumericBands
import LexProof.Laws.AlcoholSaleBands
import LexProof.Core.ClauseRef
import LexProof.Laws.AlcoholSaleRefs
import LexProof.Laws.Article19
import LexProof.Laws.Article15
import LexProof.Laws.Article5
import LexProof.Laws.Article10
import LexProof.Laws.Article12
import LexProof.Laws.Article13
import LexProof.Laws.Article14
import LexProof.Laws.Article32
import LexProof.Laws.Article16
import LexProof.Laws.Article17
import LexProof.Laws.Article18
import LexProof.Laws.Article20
import LexProof.Laws.Article21
import LexProof.Laws.Article33
import LexProof.Laws.Article34
import LexProof.Verify.Entail
import LexProof.Verify.EntailTests
import LexProof.Verify.Drafting
import LexProof.Verify.DraftingTests
import LexProof.Laws.Law44
import LexProof.Laws.Law44Drafting
import LexProof.Core.Doc
import LexProof.Verify.Timeline
import LexProof.Verify.TimelineTests
import LexProof.Laws.Level2Alcohol
import LexProof.Verify.Delegation
import LexProof.Verify.DelegationTests
import LexProof.Laws.Level2Delegation
import LexProof.Verify.Fill
import LexProof.Laws.Level2Fill
import LexProof.Verify.Resolve
import LexProof.Verify.ResolveTests
import LexProof.Verify.Standing
import LexProof.Laws.Level2C24
import LexProof.Verify.PartSuspend
import LexProof.Verify.Sunset
import LexProof.Laws.Level2Sunset
import LexProof.Verify.ReportL2
import LexProof.Laws.Level2Report
import LexProof.Verify.ReportL2Tests
import LexProof.Verify.Smoke
import LexProof.Verify.Tests

/-!
# Build-time audits

Two checks that run as part of a plain `lake build`, because `LexProof.lean`
imports this module. Both **fail the build** rather than print a warning.

1. `#audit_axioms` — every declaration of every `LexProof.*` module may depend
   only on `{propext, Classical.choice, Quot.sound}`. Anything else is rejected:
   `sorryAx`, the per-theorem axioms `native_decide` and `bv_decide` generate,
   and any `axiom` declared in our own modules.
2. `#audit_encapsulation` — nothing outside `LexProof.Verify.{Conflict,Tests,
   Smoke}` may mention a `LexProof.Internal.*` constant, so no caller can reach
   the search and skip validation.

Both derive their list of declarations **from the environment**, so there is no
hand-written name list that can rot: a new module or theorem is covered the
moment it is added.

Neither check trusts names. The axiom audit compares the *set* of collected
axioms against the whitelist; it never pattern-matches on axiom names, which
matters because the axiom `native_decide` generates is named after the theorem
it came from, not after any fixed prefix.
-/

open Lean Elab Command

namespace LexProof.Cert

/-- The only axioms a LexProof declaration may rest on. -/
def allowedAxioms : List Name := [``propext, ``Classical.choice, ``Quot.sound]

/-- Modules the audits cover: everything under `LexProof`. -/
def isAuditedModule (m : Name) : Bool :=
  m == `LexProof || (`LexProof).isPrefixOf m

/-- Modules allowed to mention `LexProof.Internal.*`. -/
def internalCallers : List Name :=
  [`LexProof.Verify.Conflict, `LexProof.Verify.Tests, `LexProof.Verify.Smoke]

/-- Every declaration to audit: all declarations of the imported `LexProof.*`
modules, plus everything declared in the file being elaborated (those have no
module index yet). Read off the environment, never a written list. -/
def auditedDecls (env : Environment) : Array (Name × Option Name) := Id.run do
  let hdr := env.header
  let mut out : Array (Name × Option Name) := #[]
  for i in [0 : hdr.moduleNames.size] do
    let m := hdr.moduleNames[i]!
    if isAuditedModule m then
      for d in hdr.moduleData[i]!.constNames do
        out := out.push (d, some m)
  for (d, _) in env.constants.map₂.toList do
    out := out.push (d, none)
  return out

/-! ## 1. Axiom audit -/

elab "#audit_axioms" : command => do
  let env ← getEnv
  let decls := auditedDecls env
  let mut failures : Array MessageData := #[]
  for (d, _) in decls do
    -- An `axiom` declared in our own modules is itself a violation, whatever
    -- it is called.
    if let some (.axiomInfo _) := env.find? d then
      unless allowedAxioms.contains d do
        failures := failures.push m!"  {d} is a declared axiom"
        continue
    let used ← collectAxioms d
    let bad := used.filter fun a => !(allowedAxioms.contains a)
    unless bad.isEmpty do
      failures := failures.push m!"  {d} depends on {bad.toList}"
  if failures.isEmpty then
    logInfo m!"axiom audit: {decls.size} declarations, all within {allowedAxioms}"
  else
    throwError m!"axiom audit FAILED ({failures.size} declaration(s)):\n{
      MessageData.joinSep failures.toList "\n"}"

/-! ## 2. Encapsulation audit -/

/-- Constants a declaration mentions, in its type and in its value. -/
def mentionedConstants (env : Environment) (d : Name) : Array Name :=
  match env.find? d with
  | none => #[]
  | some ci =>
    let fromType := ci.type.getUsedConstants
    match ci.value? with
    | none => fromType
    | some v => fromType ++ v.getUsedConstants

elab "#audit_encapsulation" : command => do
  let env ← getEnv
  let mut failures : Array MessageData := #[]
  for (d, m?) in auditedDecls env do
    -- The Internal namespace may of course mention itself.
    if (`LexProof.Internal).isPrefixOf d then continue
    match m? with
    | some m => if internalCallers.contains m then continue
    | none => pure ()
    let leaks := (mentionedConstants env d).filter fun c =>
      (`LexProof.Internal).isPrefixOf c
    unless leaks.isEmpty do
      failures := failures.push m!"  {d} mentions {leaks.toList}"
  if failures.isEmpty then
    logInfo m!"encapsulation audit: no LexProof.Internal use outside {internalCallers}"
  else
    throwError m!"encapsulation audit FAILED ({failures.size} declaration(s)):\n{
      MessageData.joinSep failures.toList "\n"}"

end LexProof.Cert

#audit_axioms
#audit_encapsulation
