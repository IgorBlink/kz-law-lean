import KzLaw.TimeCases
import KzLaw.Deadlines.T25
import KzLaw.Deadlines.T27
import KzLaw.Deadlines.T28

/-! Three changes of interval in a sentence otherwise reproduced exactly.
The opening date is not a conflict-of-laws rule for pending cases.
The Russian replacement and source checks run in tools/revised_times.py. -/
namespace KzLaw.RevisedTimes
open Deadlines TimeCases Effect

inductive Change where
  | party | petition | report
  deriving Repr, DecidableEq

def old : Change → Spec
  | .party => ⟨.months,6,.length,.fromDay⟩
  | .petition => ⟨.work,10,.upper,.fromDay⟩
  | .report => ⟨.work,2,.upper,.fromDate⟩

def edited : Change → Spec
  | .party => ⟨.years,3,.length,.fromDay⟩
  | .petition => ⟨.months,1,.upper,.fromDay⟩
  | .report => ⟨.work,5,.upper,.fromDate⟩

theorem refs :
    traces T25.spans 118 "Z1100000413" "112" "3" (old .party) = true ∧
    traces T25.spans 119 "Z1100000413" "112" "3" ⟨.years,3,.upper,.fromDay⟩ = true ∧
    traces T27.spans 46 "Z1400000176" "7" "3" (old .petition) = true ∧
    traces T28.spans 48 "Z1400000176" "118-1" "2/3" (old .report) = true := by decide +kernel

def firstDay : Change → Nat
  | .party => Date.ordinal ⟨2026,7,11⟩
  | _ => Date.ordinal ⟨2026,10,21⟩

def onDate (c : Change) (day : Nat) : Spec := if day < firstDay c then old c else edited c

theorem starts :
    Trigger.start { published := some (Date.ordinal ⟨2026,1,10⟩)
                    periodEnd := fun n => some (move ⟨2026,1,10⟩ n).ordinal }
      (.afterMonths 6) = some (firstDay .party) ∧
    Trigger.start { published := some (Date.ordinal ⟨2026,8,21⟩) }
      (.afterDays 60) = some (firstDay .petition) ∧
    firstDay .petition = firstDay .report := by decide +kernel

theorem unchanged (c : Change) :
    (old c).relation = (edited c).relation ∧ (old c).anchor = (edited c).anchor ∧
    old c ≠ edited c := by cases c <;> decide

theorem selection (c : Change) (day : Nat) :
    onDate c day = edited c ↔ firstDay c ≤ day := by
  unfold onDate
  split
  · simp [(unchanged c).2.2]; omega
  · simp; omega

/-- The two three-year mentions are scoped differently. The limit for
a nonparty or prosecutor still has a knowledge-based six-month branch
AND a three-year cap measured from signature. Shift rules and other
legal bases, including suspensions, are outside this comparison. -/
def limitFrom (spec : Spec) (d : Date) : Option Nat := do
  let n ← spec.endOffset d [] 1
  return d.ordinal+n

def civilLimit (party : Bool) (textDay : Nat) (signed : Date) (known : Option Date) : Option Nat := do
  if party then limitFrom (onDate .party textDay) signed else
  let knowledge ← known
  if !knowledge.valid || knowledge.ordinal < signed.ordinal then none else
  let learned ← limitFrom (old .party) knowledge
  let absolute ← limitFrom (edited .party) signed
  return min learned absolute

theorem no_spill (early late : Nat) (signed : Date) (known : Option Date) :
    civilLimit false early signed known = civilLimit false late signed known := rfl

theorem no_knowledge (day : Nat) (signed : Date) :
    civilLimit false day signed none = none := rfl

theorem different_parties :
    civilLimit true (firstDay .party - 1) ⟨2026,8,1⟩ none = some (Date.ordinal ⟨2027,2,1⟩) ∧
    civilLimit true (firstDay .party) ⟨2026,8,1⟩ none = some (Date.ordinal ⟨2029,8,1⟩) ∧
    civilLimit false (firstDay .party) ⟨2026,8,1⟩ (some ⟨2026,9,1⟩) =
      some (Date.ordinal ⟨2027,3,1⟩) ∧
    civilLimit false (firstDay .party) ⟨2026,8,1⟩ (some ⟨2029,7,1⟩) =
      some (Date.ordinal ⟨2029,8,1⟩) := by decide +kernel

theorem report_difference (v : Nat) :
    ((old .report).relation.holds (old .report).count v = false ∧
      (edited .report).relation.holds (edited .report).count v = true) ↔ 3 ≤ v ∧ v ≤ 5 := by
  change (decide (v ≤ 2) = false ∧ decide (v ≤ 5) = true) ↔ _
  rw [decide_eq_false_iff_not,decide_eq_true_eq]
  omega

theorem petition_example :
    (old .petition).endOffset ⟨2026,2,2⟩ (week 0 33) 1 = some 14 ∧
    (edited .petition).endOffset ⟨2026,2,2⟩ (week 0 33) 1 = some 28 ∧
    (old .petition).endOffset ⟨2026,2,2⟩ [] 1 = none := by decide +kernel

end KzLaw.RevisedTimes
