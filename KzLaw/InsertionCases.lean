import KzLaw.Insertions
import KzLaw.Acts.Z020000284_.S0

namespace KzLaw.InsertionCases
open KzLaw.Insert

/-- Each requested position is identified by its ordinal in the instruction,
including the directive itself. No renumbering follows a removed paragraph. -/
def survive (first : Nat) (items : List String) (removed : List Nat) : List String :=
  (items.zipIdx first).filterMap fun (s,i) => if removed.contains i then none else some s

theorem unchanged (first : Nat) (items : List String) :
    survive first items [] = items := by
  induction items generalizing first with
  | nil => rfl
  | cons a xs ih => simp [survive,List.zipIdx_cons] at *

theorem power :
    survive 5 ["16","17","18","19","20","21","22"] [6,9,10] = ["16","18","19","22"] := by decide

-- Original paragraph ordinals 21–23 cover point 2-3 and 24–26 cover point 2-4.
-- Supply a valid date encoded as YYYYMMDD.
def market (day : Nat) : Option (List String) :=
  if day < 20180101 then none
  else some (survive 21 ["21","22","23","24","25","26"]
            (if day < 20260101 then [24,25,26] else [21,22,23]))

theorem trade :
    market 20171231 = none ∧ market 20180101 = some ["21","22","23"] ∧
    market 20251231 = some ["21","22","23"] ∧
    market 20260101 = some ["24","25","26"] := by decide

/-- A mismatch never licenses an automatic renumbering. -/
def agreed (request quoted : List String) : Option (List String) :=
  if request = quoted then some request else none

theorem agreement (a b z : List String) :
    agreed a b = some z ↔ a = b ∧ a = z := by
  by_cases h : a = b <;> simp [agreed,h]

theorem labels :
    agreed ["1-1","19-2","22-1"] ["1-1","19-1","22-1"] = none ∧
    agreed ["64"] ["65"] = none ∧ agreed ["1-1"] ["1"] = none ∧
    agreed ["18-4","22"] ["18-3","22"] = none ∧
    agreed ["1-1"] ["1-1"] = some ["1-1"] := by decide

-- Both paragraphs are found without encoding any owner-specific match in the scanner.
theorem independently_found :
    let x := Insertions.I19.b4[32]?
    let y := Insertions.I19.b4[33]?
    (x.bind fun e => y.map fun f =>
      e.source == "Z2500000205" && e.group == 18 && f.group == 19 &&
      e.target.act == "Z030000440_" && f.target.act == "Z030000444_" &&
      e.target.article == "4" && e.target.path == "3" &&
      otherSource e f 0xdced4e9e1549710ea223df4929088ade1558c54baedcea79f18f95d661091255) = some true := by decide +kernel

theorem ship_sites :
  ([(⟨Acts.Z020000284_.«a1»,"0/1-1",some 1⟩ : Loc),
    ⟨Acts.Z020000284_.«a95»,"1",some 0⟩,⟨Acts.Z020000284_.«a95»,"2",some 1⟩,
    ⟨Acts.Z020000284_.«a95»,"3",some 2⟩,⟨Acts.Z020000284_.«a95»,"4",some 3⟩,
    ⟨Acts.Z020000284_.«a95»,"5",some 4⟩] : List Loc).all Loc.inForce = true := by decide +kernel

/-- Section 95(1). Each Boolean is a completed factual or documentary
finding. A zero amount is supplied for a charge that does not arise. -/
structure Charges where
  expenses : Nat
  unloadingDelay : Nat
  freight : Nat
  loadingDelay : Nat
  freightClause : Bool
  loadingClause : Bool

def due (c : Charges) : Nat :=
  c.expenses + c.unloadingDelay + (if c.freightClause then c.freight else 0) +
    (if c.loadingClause then c.loadingDelay else 0)

theorem no_clauses (c : Charges) (f : c.freightClause = false) (l : c.loadingClause = false) :
    due c = c.expenses + c.unloadingDelay := by simp [due,f,l]

/-- General average is a shipping term for a loss shared among interests
in a voyage. The model takes that classification as an external fact. -/
def secured (generalAverage deposit adequateSecurity : Bool) : Bool :=
  !generalAverage || deposit || adequateSecurity

theorem security_alternative (a b : Bool) : secured true a b = true ↔ a = true ∨ b = true := by
  simp [secured]

-- A positive result means that this paragraph supplies the indicated ground.
-- Warehouse notice is an additional condition for preserving the right.
def retention (outstanding storedElsewhere immediateNotice : Bool) :=
  outstanding && (!storedElsewhere || immediateNotice)

theorem warehouse (x y : Bool) : retention x true y = true ↔ x = true ∧ y = true := by
  simp [retention]

-- Art. 95(3) carves out a reason for loss of the right to claim. Failure
-- to establish this bar cannot by itself establish a right to recover.
def barred (delivered unpaid unableBeyondControl : Bool) :=
  delivered && unpaid && !unableBeyondControl

theorem independent_cause (d u : Bool) : barred d u true = false := by simp [barred]

-- Art. 95(4) leaves other law to establish the available amount and order.
def fromValue (retained procedureChecked : Bool) (value recognized : Nat) : Option Nat :=
  if retained && procedureChecked then some (min value recognized) else none

theorem limited (r p : Bool) (v a x : Nat) (h : fromValue r p v a = some x) :
    r = true ∧ p = true ∧ x ≤ v ∧ x ≤ a := by
  unfold fromValue at h
  split at h
  · rename_i s
    simp only [Bool.and_eq_true] at s
    cases h
    exact ⟨s.1,s.2,Nat.min_le_left _ _,Nat.min_le_right _ _⟩
  · contradiction

structure Distribution where
  toRecipient : Nat
  shortfall : Nat
  uncoveredCosts : Nat
  deriving DecidableEq, Repr

/-- Article 95(5) compares gross proceeds to amounts due under paragraph 1.
Only the remainder calculation expressly includes sale costs. -/
def distribute (gross charges costs : Nat) : Distribution :=
  ⟨gross - charges - costs, charges - gross, costs - (gross - charges)⟩

theorem gross_test (g d c : Nat) :
    0 < (distribute g d c).shortfall ↔ g < d := by simp only [distribute]; omega

theorem cost_independent (g d c c' : Nat) :
    (distribute g d c).shortfall = (distribute g d c').shortfall := rfl

theorem balance (g d c : Nat) :
    let out := distribute g d c
    g + out.shortfall + out.uncoveredCosts = d + c + out.toRecipient := by
  simp only [distribute]
  omega

theorem exclusive (g d c : Nat) :
    (distribute g d c).toRecipient = 0 ∨ (distribute g d c).shortfall = 0 := by
  simp only [distribute]
  omega

theorem cost_gap :
    distribute 105 100 10 = ⟨0,0,5⟩ ∧ distribute 90 100 10 = ⟨0,10,10⟩ := by decide
end KzLaw.InsertionCases
