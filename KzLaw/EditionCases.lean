import KzLaw.Series
import KzLaw.Acts.Z030000423_
import KzLaw.Kernel.Effect

/-! Financial Market Act, article 9-5 and Act 352, article 1(14)(4).
The original article and the patch stay separate. We test only the references
and the copy of the payment document. No finding on whether a fee is due. -/
namespace KzLaw.EditionCases
open Effect

inductive Route where
  | gift | resident | holding
  deriving Repr, DecidableEq

def original : Route → List String
  | .gift => ["8/3","8/4","8/5","8/6","8/7"]
  | .resident => ["8/1","8/3","8/4","8/7"]
  | .holding => Series.chain9.tail.map Prod.fst

def amended (r : Route) := (original r).filter (· != "8/7")

theorem archiveSites :
    Series.valid Acts.Z030000474_.«a9-5»
      [("9/2",23),("8/3",16),("8/4",17),("8/5",18),("8/6",19),("8/7",20)] = true ∧
    Series.valid Acts.Z030000474_.«a9-5»
      [("10/4",31),("8/1",14),("8/3",16),("8/4",17),("8/7",20)] = true ∧
    Series.chain9.head? = some ("13",43) ∧
    Acts.Z030000423_.«a4-1».live "4" ∧ Acts.Z030000474_.«a9-4».live "1/1" := by decide +kernel

theorem exactRemoval (r : Route) (q : String) :
    q ∈ amended r ↔ q ∈ original r ∧ q ≠ "8/7" := by simp [amended]

theorem removedOnce (r : Route) :
    (original r).length = (amended r).length + 1 ∧ "8/7" ∈ original r := by
  cases r <;> decide +kernel

theorem sameNumber :
    amended .holding = ["8/4","10/1","10/2","10/6","10/7","11/3","11/4"] ∧
    "10/7" ∈ amended .holding ∧ "8/7" ∉ amended .holding := by decide +kernel

/-- These are the numbered lines within the single amendment to article 9-5.
Only lines 15 to 17 receive the immediate exception in article 2(1)(1). -/
def start (line : Nat) : Option Nat :=
  if line < 1 || 17 < line then none else
    Trigger.start {published := some (Date.mk 2026 8 21).ordinal}
      (if line ≥ 15 then .publication else .afterDays 60)

def edit : Route → Nat
  | .gift => 12
  | .resident => 13
  | .holding => 14

theorem alignedDates (r : Route) :
    start (edit r) = start 10 ∧ start 10 = some (Date.mk 2026 10 21).ordinal ∧
    start 15 = some (Date.mk 2026 8 21).ordinal ∧ start 18 = none := by
  cases r <;> decide +kernel

/-- Compare this one change within the model window. Later acts and
transitional circumstances require independent review. -/
def changed (line : Nat) (d : Date) : Option Bool := do
  let day ← start line
  if !d.valid || d.year != 2026 || d.ordinal < (Date.mk 2026 9 9).ordinal then none
  else some (day ≤ d.ordinal)

def requirements (r : Route) (d : Date) : Option (List String) := do
  let patch ← changed (edit r) d
  return if patch then amended r else original r

theorem cutover (r : Route) :
    requirements r ⟨2026,10,20⟩ = some (original r) ∧
    requirements r ⟨2026,10,21⟩ = some (amended r) ∧
    requirements r ⟨2026,9,31⟩ = none ∧ requirements r ⟨2027,1,1⟩ = none := by
  cases r <;> decide +kernel

/-- For paragraph 8 only, the old text excuses the copy for an applicable
gateway payment or the specified portfolio-manager case. Unknown facts are
distinct from a known negative. The amendment removes this document item. -/
inductive Copy where
  | removed | excused | required | unclear
  deriving Repr, DecidableEq

def copy (newText : Bool) (gateway portfolio : Option Bool) : Copy :=
  if newText then .removed
  else if gateway == some true || portfolio == some true then .excused
  else if gateway == some false && portfolio == some false then .required
  else .unclear

theorem noRevival (g p : Option Bool) : copy true g p = .removed := by rfl

theorem oldCopy (g p : Option Bool) :
    copy false g p = .required ↔ g = some false ∧ p = some false := by
  cases g with
  | none => simp [copy]; split <;> simp
  | some g =>
    cases g <;> cases p with
    | none => decide
    | some p => cases p <;> decide

/-- A missing copy affects only the three selected sets of references.
Other evidence may cover any remaining path. -/
def completeRefs (xs : List String) (has : String → Bool) := xs.all has

theorem delta (r : Route) (has : String → Bool) :
    completeRefs (original r) has = true ↔
      completeRefs (amended r) has = true ∧ has "8/7" = true := by
  simp only [completeRefs,List.all_eq_true]
  constructor
  · intro h
    exact ⟨fun x hx => h x ((exactRemoval r x).mp hx).1,h _ (removedOnce r).2⟩
  · rintro ⟨h,k⟩ x hx
    by_cases e : x = "8/7"
    · exact e.symm ▸ k
    · exact h x ((exactRemoval r x).mpr ⟨hx,e⟩)

/-! Insurance Payments Guarantee Fund, article 4-1(1). Only members
of the executive body appear in this list. Counts refer to courses
in one confirmed minimum programme. A roster must be complete. -/
structure Training where
  attended : Nat
  documented : Bool
  deriving Repr

def training (total : Nat) (roster : List Training) : Option Bool :=
  if total == 0 || roster.isEmpty || roster.any (·.attended > total) then none
  else some (roster.any fun m => m.documented && 2*m.attended ≥ total)

theorem oneMember (total : Nat) (xs : List Training) (ok : training total xs = some true) :
    ∃ m ∈ xs, m.documented = true ∧ 2*m.attended ≥ total := by
  unfold training at ok
  split at ok
  · contradiction
  · simpa using ok

theorem separatePeople :
    Acts.Z030000423_.«a4-1».live "1" ∧ Acts.Z030000423_.«a4-1».live "1/2" ∧
    training 10 [⟨3,true⟩,⟨3,true⟩] = some false ∧
    training 10 [⟨5,true⟩] = some true ∧
    training 11 [⟨5,true⟩,⟨6,false⟩] = some false ∧
    training 11 [⟨6,true⟩] = some true ∧
    training 11 [⟨12,true⟩] = none ∧ training 0 [] = none := by decide +kernel

end KzLaw.EditionCases
