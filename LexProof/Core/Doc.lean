import LexProof.Core.Norm
import LexProof.Core.ClauseRef

/-!
# Level 2: documents, dates, intervals, relations (ADR-0036, step S1)

Level 2 wraps the Level 1 `Norm` without changing it (ADR-0036, option B). This module only holds
**data shapes**; the time slicing and its theorem (L2-a) are in `Verify/Timeline.lean`.

Every value of these types that enters a `Laws` module is sourced data: a document's rank, its validity
interval and every relation carry the place in a document text that creates them (`SrcRef`). None of it is
inferred by an LLM (CLAUDE.md, ADR-0035 §2).

S1 implements the relations needed for time slicing (`repeals`, `suspends`); S2 adds `delegates` and `details`
(a law gives the content of some atoms to another issuer; a lower document's unit gives it). S3 adds `amends`,
`authorizesOverride`, `declaresPriority` and `tags` (sourced scope labels of a unit). `cites` is not done yet.
-/

namespace LexProof

namespace Date

/-- A total order key for dates: `year·10000 + month·100 + day`. It orders valid dates correctly
(month < 100, day < 100); `valid` is what makes that true, and the validator rejects invalid dates. -/
def key (d : Date) : Nat := d.year * 10000 + d.month * 100 + d.day

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

def daysIn (y m : Nat) : Nat :=
  match m with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if isLeap y then 29 else 28
  | _ => 0

/-- A real calendar date. `⟨2026, 2, 29⟩` and `⟨2026, 13, 1⟩` are not. -/
def valid (d : Date) : Bool :=
  decide (1 ≤ d.month) && decide (d.month ≤ 12) && decide (1 ≤ d.day) && decide (d.day ≤ daysIn d.year d.month)

end Date

/-- A half-open interval `[since, until?)` of dates; `until? = none` means no end date is known.
The text form «đến hết ngày D» is recorded in the data as `until? = some (D + 1 day)`, with its source; the
tool never reads the wording itself. -/
structure Interval where
  since : Date
  until? : Option Date := none
  deriving Repr, DecidableEq

/-- `k` (a `Date.key`) lies in the interval. -/
def Interval.containsKey (i : Interval) (k : Nat) : Bool :=
  decide (i.since.key ≤ k) && (match i.until? with | none => true | some u => !decide (u.key ≤ k))

/-- The keys where membership can change. -/
def Interval.endpoints (i : Interval) : List Nat := i.since.key :: (i.until?.map Date.key).toList

/-- The interval contains at least one day. -/
def Interval.nonempty (i : Interval) : Bool :=
  match i.until? with
  | none => true
  | some u => decide (i.since.key < u.key)

abbrev DocId := String
abbrev IssuerId := String

/-- A place in a document: an article-level unit, or a path inside an annex
(e.g. `["Phụ lục I.2", "Mục 3", "Tiểu mục 3.2", "B", "I"]`), which `ClauseRef` cannot express. -/
inductive Loc
  | unit (r : ClauseRef)
  | annex (path : List String)
  /-- The preamble: the legal-basis clauses («Căn cứ …») before Điều 1. -/
  | preamble
  deriving Repr, DecidableEq

/-- The place in a text that a datum comes from. -/
structure SrcRef where
  doc : DocId
  loc : Loc
  deriving Repr, DecidableEq

/-- A unit of a document that norms and relations attach to. -/
structure UnitRef where
  doc : DocId
  ref : ClauseRef
  deriving Repr, DecidableEq

/-- `t` is `u` or a unit that contains it (an article contains its clauses, a clause its points). -/
def UnitRef.covers (t u : UnitRef) : Bool :=
  t.doc == u.doc && (t.ref == u.ref || t.ref.isAncestorOf u.ref)

/-- Review status of a group of Level 2 data. -/
inductive DataStatus
  | proposed
  | reviewed (by_ : String) (on : Date)
  deriving Repr, DecidableEq

/-- A document of the corpus. `rank`: smaller is higher, taken from the clause of the law on legal documents
that lists the system of documents (`rankSource`). `inForce`: from the document's own effect clause
(`inForceSource`), never from web page metadata. -/
structure Doc where
  id : DocId
  docType : DocType
  issuer : IssuerId
  rank : Nat
  rankSource : SrcRef
  issued : Date
  inForce : Interval
  inForceSource : SrcRef
  deriving Repr, DecidableEq

/-- An atom of a document's atom table, by name. -/
structure AtomRef where
  doc : DocId
  name : String
  deriving Repr, DecidableEq

/-- A scope label of a unit («thủ tục hành chính», «điều kiện kinh doanh», «quyền cơ bản của công dân» …).
Which units carry which label is reviewed data (`Relation.tags`), never decided by the tool. -/
abbrev DomainTag := String

/-- A relation between documents, with the place in a text that creates it (see module doc for the subset). -/
inductive Relation
  /-- `target` (and every unit it contains) stops having effect from `since`. -/
  | repeals (src : SrcRef) (target : UnitRef) (since : Date)
  /-- `target` (and every unit it contains) has no effect during `during`, and has effect again after it. -/
  | suspends (src : SrcRef) (target : UnitRef) (during : Interval)
  /-- Unit `unit` gives issuer `to` the content of `scope` (encoded open atoms of its own document; `[]` when the
  delegated content has no encoded atom). The unit is the place in the text, so it is the source. -/
  | delegates (id : String) (unit : UnitRef) (to : IssuerId) (scope : List AtomRef)
  /-- Unit `unit` of a lower document gives the content of delegation `fills` for `atoms`. `fills = none`: the
  document says it details the law (its own scope clause) but no delegating unit is identified. -/
  | details (unit : UnitRef) (fills : Option String) (atoms : List AtomRef)
  /-- `target` (and every unit it contains) is replaced from `since`: the old text stops having effect; the new
  text is encoded as norms placed at the amending unit `src`. -/
  | amends (src : SrcRef) (target : UnitRef) (since : Date)
  /-- Unit `unit` lets issuer `grantee` adjust documents of rank `≥ overRankAtLeast` (rank: smaller is higher)
  during `window`, except units labelled with a tag in `excluded`; `conditions` are facts outside the texts
  (e.g. «đã báo cáo Ủy ban Thường vụ Quốc hội») that the tool never checks (example: Nghị quyết 206/2025/QH15
  Điều 4 khoản 2). -/
  | authorizesOverride (unit : UnitRef) (grantee : IssuerId) (overRankAtLeast : Nat) (window : Interval)
      (excluded : List DomainTag) (conditions : List String)
  /-- Unit `unit` says its document prevails, during `during`, over other documents on units labelled with a tag
  in `scope`; `basis` lists the documents its own legal-basis clause names (example: Nghị quyết 66.18 Điều 7
  khoản 3, căn cứ Nghị quyết 206/2025/QH15). -/
  | declaresPriority (unit : UnitRef) (scope : List DomainTag) (during : Interval) (basis : List DocId)
  /-- Unit `unit` (and every unit it contains) carries the labels `tags`; `src` is the reviewer's source. -/
  | tags (src : SrcRef) (unit : UnitRef) (tags : List DomainTag)
  /-- Document `doc` names `basis` in its legal-basis clause («Căn cứ …») at `src`. Used to tell whether an act of
  a lower document on a higher one rests on an authorization (`Verify/Standing.lean`). -/
  | basedOn (src : SrcRef) (doc : DocId) (basis : DocId)
  /-- The words `phrase` inside `target` have no effect during `during`; the unit itself stays in force. How the
  norms of `target` read without the phrase is an encoding datum (`Verify/PartSuspend.lean`, ADR-0037). -/
  | suspendsPart (src : SrcRef) (target : UnitRef) (during : Interval) (phrase : String)
  deriving Repr, DecidableEq

def Relation.src : Relation → SrcRef
  | .repeals s _ _ => s
  | .suspends s _ _ => s
  | .delegates _ u _ _ => ⟨u.doc, .unit u.ref⟩
  | .details u _ _ => ⟨u.doc, .unit u.ref⟩
  | .amends s _ _ => s
  | .authorizesOverride u .. => ⟨u.doc, .unit u.ref⟩
  | .declaresPriority u .. => ⟨u.doc, .unit u.ref⟩
  | .tags s _ _ => s
  | .basedOn s _ _ => s
  | .suspendsPart s _ _ _ => s

/-- The unit the relation acts on (for `delegates` and `details`: their own unit). -/
def Relation.target : Relation → UnitRef
  | .repeals _ t _ => t
  | .suspends _ t _ => t
  | .delegates _ u _ _ => u
  | .details u _ _ => u
  | .amends _ t _ => t
  | .authorizesOverride u .. => u
  | .declaresPriority u .. => u
  | .tags _ u _ => u
  | .basedOn _ _ b => ⟨b, { article := 0 }⟩
  | .suspendsPart _ t _ _ => t

/-- The keys where the relation can start or stop blocking a unit. -/
def Relation.endpoints : Relation → List Nat
  | .repeals _ _ d => [d.key]
  | .suspends _ _ i => i.endpoints
  | .delegates .. => []
  | .details .. => []
  | .amends _ _ d => [d.key]
  | .authorizesOverride _ _ _ w _ _ => w.endpoints
  | .declaresPriority _ _ i _ => i.endpoints
  | .tags .. => []
  | .basedOn .. => []
  | .suspendsPart _ _ i _ => i.endpoints

/-- The relation keeps unit `u` from having effect at key `k`. -/
def Relation.blocksAt (u : UnitRef) (k : Nat) : Relation → Bool
  | .repeals _ t d => t.covers u && decide (d.key ≤ k)
  | .suspends _ t i => t.covers u && i.containsKey k
  | .delegates .. => false
  | .details .. => false
  | .amends _ t d => t.covers u && decide (d.key ≤ k)
  | .authorizesOverride .. => false
  | .declaresPriority .. => false
  | .tags .. => false
  | .basedOn .. => false
  | .suspendsPart .. => false

/-- The relation acts on its target at `k` (a repeal or amendment from its date, a suspension inside its interval). -/
def Relation.actsAt (k : Nat) : Relation → Bool
  | .repeals _ _ d | .amends _ _ d => decide (d.key ≤ k)
  | .suspends _ _ i | .suspendsPart _ _ i _ => i.containsKey k
  | _ => false

/-- A Level 1 norm placed in a unit of a document. `norm` is unchanged. -/
structure DocNorm where
  unit : UnitRef
  norm : Norm

/-- A Level 2 corpus: documents and the relations between them. -/
structure Corpus where
  docs : List Doc
  rels : List Relation
  deriving Repr

/-- Place the norms of one document. A norm whose `source.article` does not parse to a `ClauseRef`, or whose
`source.docId` is not `doc`, is not placed and is reported: it is never placed at a guessed unit. -/
def docNormsOf (doc : DocId) (ns : List Norm) : List DocNorm × List String :=
  ns.foldr (fun n (acc : List DocNorm × List String) =>
    if n.source.docId != doc then (acc.1, s!"{n.id}: source.docId «{n.source.docId}» ≠ «{doc}»" :: acc.2)
    else match parseRef n.source.article with
      | .ok r => (⟨⟨doc, r⟩, n⟩ :: acc.1, acc.2)
      | .error e => (acc.1, s!"{n.id}: {e}" :: acc.2)) ([], [])

end LexProof
