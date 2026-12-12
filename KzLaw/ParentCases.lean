import KzLaw.ParentData
import KzLaw.Kernel.Effect
import KzLaw.MciCases
import KzLaw.Acts.K2500000214

/-! Article 55(2) and the two editions of Annex 5 to Order 698.
These are hypothetical numerical tests. The order's reporting criteria
alone establish neither entrepreneurial activity nor a tax liability. -/
namespace KzLaw.ParentCases
open Parent Effect Filing

theorem bankSlots :
    ParentData.P40.plans[22]!.mode = .every ∧
    ParentData.P40.plans[22]!.indices = (List.range 25).map (· + 2) ∧
    Acts.K2500000214.«a55».live "2/1" ∧
    Acts.K2500000214.«a55».live "2/24" ∧
    Acts.K2500000214.«a55».live "2/25" := by decide +kernel

/-- The six unnumbered exclusions following duty 1 require independent
facts. A positive exclusion can excuse only the notice in that item. -/
def openingNotice (covered : Bool) (exceptions : List Bool) (sent : Entry) : Option Entry :=
  if exceptions.length != 6 then none
  else if !covered || exceptions.any id then some .excused else some sent

def bankFacts (notice reporting : Entry) : List (Nat × Entry) :=
  (List.range 25).map fun i =>
    (i + 2, if i == 0 then notice else if i == 23 then reporting else .excused)

def bankResult (notice reporting : Entry) : Option Outcome :=
  let plan := ParentData.P40.plans[22]!
  plan.run ⟨plan.key,true,bankFacts notice reporting⟩

theorem separateDuties :
    openingNotice true [false,false,true,false,false,false] .absent = some .excused ∧
    openingNotice true [false,false,true,false,false] .absent = none ∧
    bankResult .excused .absent = some .gap ∧
    bankResult .excused .unknown = some .pending ∧
    bankResult .excused .present = some .met ∧
    bankResult .excused .excused = some .outside := by decide +kernel

def published : Date := ⟨2026,10,30⟩
def commencement : Option Nat :=
  Trigger.start {published := some published.ordinal} (.afterDays 10)

def revision (d : Date) : Option Bool := do
  let start ← commencement
  if d.year != 2026 || !d.valid then none else some (start ≤ d.ordinal)

theorem dateRule :
    commencement = some (Date.ordinal ⟨2026,11,10⟩) ∧
    revision ⟨2026,11,9⟩ = some false ∧ revision ⟨2026,11,10⟩ = some true ∧
    revision ⟨2026,11,31⟩ = none ∧ revision ⟨2027,1,1⟩ = none := by decide +kernel

/-- The publication trigger is independent of the printed clause number.
Require the language-specific reference to match the checked text. -/
def clauseStart (kazakh : Bool) (label : Nat) : Option Nat :=
  if label == (if kazakh then 3 else 4) then commencement else none

theorem numbering :
    clauseStart true 3 = clauseStart false 4 ∧ clauseStart true 3 ≠ none ∧
    clauseStart false 3 = none ∧ clauseStart true 4 = none := by decide +kernel

def threshold (amended : Bool) : Nat :=
  if amended then 360 * (MciCases.indexAt 2026 1 false).getD 0 else 12 * 85000

theorem thresholds :
    threshold false = 1020000 ∧ threshold true = 1557000 ∧
    threshold true - threshold false = 537000 := by decide +kernel

/-- The inputs count distinct senders separately within each of three
successive calendar months. Amounts are summed across that period. -/
def criterion (amended : Bool) (a b c amount : Nat) : Bool :=
  decide (100 ≤ a ∧ 100 ≤ b ∧ 100 ≤ c ∧ threshold amended < amount)

theorem difference (a b c amount : Nat) :
    criterion false a b c amount = true ∧ criterion true a b c amount = false ↔
    100 ≤ a ∧ 100 ≤ b ∧ 100 ≤ c ∧ 1020000 < amount ∧ amount ≤ 1557000 := by
  simp only [criterion,thresholds.1,thresholds.2.1,decide_eq_true_eq,decide_eq_false_iff_not]
  omega

theorem monotone (a b c t : Nat) (h : criterion true a b c t = true) :
    criterion false a b c t = true := by
  simp only [criterion,thresholds.1,thresholds.2.1,decide_eq_true_eq] at *
  omega

structure Month where
  number : Nat
  senders : List Nat
  tenge : Nat

def Month.count (m : Month) := m.senders.eraseDups.length

/-- A caller supplies sender identifiers already reconciled across the
recipient's qualifying accounts. No automatic choice of edition for
windows spanning the change. Missing scope evidence returns no result. -/
def scenario (amended confirmed : Bool) (xs : List Month) : Option Bool :=
  match xs with
  | [a,b,c] =>
    if confirmed && 1 ≤ a.number && b.number == a.number+1 &&
        c.number == b.number+1 && c.number ≤ 12 then
      some (criterion amended a.count b.count c.count (a.tenge + b.tenge + c.tenge))
    else none
  | _ => none

theorem edges :
    criterion true 100 100 100 1557000 = false ∧
    criterion true 100 100 100 1557001 = true ∧
    criterion true 100 99 101 1557001 = false ∧
    criterion false 100 100 100 1020000 = false ∧
    criterion false 100 100 100 1020001 = true ∧
    Month.count ⟨1,[7,7,8,7],0⟩ = 2 ∧
    scenario true true [⟨1,[],0⟩,⟨3,[],0⟩,⟨4,[],0⟩] = none ∧
    scenario false true [] = none := by decide +kernel

/-- Nominal quarterly date only, before calendar adjustments. -/
def quarterDue : Nat → Option Date
  | 1 => some ⟨2026,4,15⟩
  | 2 => some ⟨2026,7,15⟩
  | 3 => some ⟨2026,10,15⟩
  | 4 => some ⟨2027,1,15⟩
  | _ => none

theorem rollover :
    quarterDue 0 = none ∧ quarterDue 4 = some ⟨2027,1,15⟩ ∧
    quarterDue 5 = none := by decide +kernel

end KzLaw.ParentCases
