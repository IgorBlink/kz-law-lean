import KzLaw.Kernel.Basic

/-!
# Faults of reference

Each fault is a reference read from the words that does not lead where it should, with the evidence that shows it from
the structure (`Evidence.check`, decided by the kernel). The kinds follow `UsLaw.Kernel.Fault` of lexifina/lean-us-law:

* `danglingRef`: the words cite an article no act they name has (`missingArt`), or a point or subpoint the article does
  not have (`missing`), or one that falls in a gap of the article's own numbering (`gap`: the units before and after
  it are printed, it is not, and no note says it was excluded);
* `refToInactive`: the cited article or unit exists and was excluded or has expired (`inactive`), or the act named is
  repealed (`repealedAct`);
* `wrongReference`: the words name a level at which the designation does not exist, and another level has it
  (`levelSlip`: "пунктах 5 и 7 статьи 170" where 5) and 7) are subpoints of its point 1).

A fault is a fact about the consolidated text as it was captured: each carries the capture date of the citing act and
of the cited act, because a reference can fail only because the two were captured at different dates.
-/

namespace KzLaw

inductive FaultKind where
  | danglingRef | refToInactive | wrongReference
  deriving DecidableEq, Repr, Inhabited

inductive Evidence where
  /-- no act among `acts` (the act the words name; both parts of the Civil Code for "Гражданского кодекса") has an
  article numbered `num` -/
  | missingArt (acts : List Act) (num : String)
  /-- the cited unit does not exist in the cited article -/
  | missing (s : Art) (path : String)
  /-- the cited unit `skipped` does not exist, and its neighbours `before` and `after` in the same list do -/
  | gap (s : Art) (before skipped after : String)
  /-- the cited article or unit exists and is not in force (excluded, expired) -/
  | inactive (s : Art) (path : String)
  /-- the act named is repealed -/
  | repealedAct (a : Act)
  /-- the words name `said`, which does not exist; `fits` (the same designation one level down) does -/
  | levelSlip (s : Art) (said fits : String)

instance : Repr Evidence := ⟨fun _ _ => "evidence"⟩

/-- What the kernel checks about a piece of evidence: the fault itself, from the structure. -/
def Evidence.check : Evidence → Bool
  | .missingArt as n => !as.isEmpty && as.all (·.lacks n)
  | .missing s p => !s.has p
  | .gap s a p b => s.has a && !s.has p && s.has b
  | .inactive s p => s.has p && !s.live p
  | .repealedAct a => a.status == .repealed
  | .levelSlip s a b => !s.has a && s.has b

structure Fault where
  /-- stable id: the citing place and the cited one -/
  id : String
  kind : FaultKind
  /-- where the faulty words are -/
  site : Loc
  /-- the words, quoted from the consolidated text -/
  words : String
  evidence : Evidence
  /-- capture dates of the citing and the cited act's text -/
  captured : String
  note : String := ""

/-- The fault holds: its site exists and its evidence checks. -/
def Fault.ok (f : Fault) : Bool := f.site.valid && f.evidence.check

end KzLaw
