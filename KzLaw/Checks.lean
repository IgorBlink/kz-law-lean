import KzLaw.Labour
import KzLaw.Acts.K2500000214.S1
import KzLaw.Acts.Z1500000314.S0

/-! Worked examples from the 2026 snapshots. All amounts are integer tenge.
The tax result is scaled by 100, before rounding. Income here is the taxable base.
These are checks of particular provisions, not a payroll or filing calculator. -/
namespace KzLaw.Checks
open KzLaw.Acts

/-- The paragraphs of art. 439(1) are unnumbered in this reading. -/
theorem tax510 :
    K2500000214.«a510».live "3" = true ∧
    K2500000214.«a439».live "1" = true ∧
    K2500000214.«a439».has "1/3" = false := by decide +kernel

/-- Z2500000239 art. 7(1,4,5), 1 Jan 2026. Pinned separately from the code corpus.
See tools/catalog.py for the check against the budget file. -/
def wage : Nat := 85000
def mci : Nat := 4325
def subsistence : Nat := 50851

theorem budgetCompatible :
    Z1500000314.«a12».live "2" = true ∧
    Labour.Ch08.MinWage.q.answers [1,0,1] = [.atLeast 100] ∧
    Labour.Ch08.MinWage.q.answers [1,1,1] = [] ∧
    subsistence ≤ wage := by decide +kernel

/-- The three standards of TK 9 correspond to the live numbered list of law 314 art. 11(2). -/
theorem socialStandards :
    ([1,2,3].all fun n => decide (Labour.Supplement.Standards.q.answers [n] = [.value 1])) = true ∧
    (["2/1","2/3","2/4"].all fun p => Z1500000314.«a11».live p) = true ∧
    Z1500000314.«a11».live "2/2" = false := by decide +kernel

inductive Category where
  | general | practice | dividend | entrepreneurBeforeRelief
  deriving DecidableEq, Repr

def tax100 (category : Category) (base : Nat) : Nat :=
  let a := 8500 * mci
  let b := 230000 * mci
  match category with
  | .general => 10 * base + 5 * (base - a)
  | .practice => 9 * base
  | .dividend => 5 * base + 10 * (base - b)
  | .entrepreneurBeforeRelief => 10 * base + 5 * (base - b)

theorem taxSources :
    (["0/1","0/2","0/3","0/4"].all fun p => K2500000214.«a363».live p) = true ∧
    K2500000214.«a403».live "" = true := by decide +kernel

/-- Increasing a taxable base never decreases this tax or increases it by more
than 15% of the difference. This includes both sides of every threshold. -/
theorem taxStep (c : Category) (x y : Nat) (h : x ≤ y) :
    tax100 c x ≤ tax100 c y ∧ tax100 c y - tax100 c x ≤ 15 * (y - x) := by
  cases c <;> simp only [tax100, mci] <;> omega

theorem generalBracket :
    tax100 .general 36762500 - tax100 .general 36762499 = 10 ∧
    tax100 .general 36762501 - tax100 .general 36762500 = 15 := by decide +kernel

def basicDeduction (eligibleMonths : Nat) := min (eligibleMonths * 30) 360 * mci

theorem annualCap (months : Nat) : basicDeduction months ≤ 360 * mci :=
  Nat.mul_le_mul_right _ (Nat.min_le_right _ _)

/-- Changing the interpretation of "до" to include the endpoint closes both gaps.
Only the boundary is compared. Neither interpretation is presumed legally binding. -/
theorem boundary50 :
    Labour.Ch22.Service.q.answers [1,50] = [] ∧
    (Labour.le 1 50).eval (Logic.vecFun [1,50]) = true := by decide +kernel

theorem boundary7 :
    Labour.Ch07.Maternity.q.answers [0,0,1,1] = [] ∧
    Labour.Ch07.Maternity.q.answers [0,0,1,0] = [.value 56] := by decide +kernel

end KzLaw.Checks
