import KzLaw.GroupedCases
import KzLaw.Kernel.Citation

namespace KzLaw.GroupReview
open Grouped

def refs (e : Entry) : List (String × String) :=
  (e.targets.filter (fun x => x.state != .live)).map (fun x => (x.article,x.path))

theorem civil :
    [G2.b6[25],G2.b6[28],G2.b6[29]].map refs =
      [[("272","0/3")],[("272","0/6")],[("272","0/7")]] ∧
    Citation.common Acts.K1500000377.«a272» ["3","6","7"] = ["1"] ∧
    ["1/3","1/6","1/7"].all (Acts.K1500000377.«a272».live ·) = true := by decide +kernel

theorem power :
    [G20.b9[11],G20.b9[13]].map refs = [[("12","4")],[("12","4")]] ∧
    (Loc.mk Acts.Z040000588_.«a12» "4" (some 29)).valid = true ∧
    Acts.Z040000588_.«a12».live "4" = false := by decide +kernel

theorem contributions :
    refs G24.b10[5] = [("14","2/10")] ∧
    (Loc.mk Acts.Z1500000405.«a14» "2/10" (some 13)).valid = true ∧
    Acts.Z1500000405.«a14».live "2/10" = false := by decide +kernel

abbrev localAct := "Z1200000056"
abbrev otherAct := "Z030000474_"

inductive Lang where | ru | kk
inductive Edition where | january | july

/-- Two literal scope readings, without resolving legal priority. -/
def citation (l : Lang) (ed : Edition) : String × String × String :=
  let n := match ed with | .january => "9" | .july => "7"
  match l with
  | .ru => (localAct,"14",n)
  | .kk => (otherAct,"9-4",n)

theorem different (ed : Edition) : citation .ru ed ≠ citation .kk ed ∧
    (citation .ru ed).2.2 = (citation .kk ed).2.2 := by cases ed <;> decide +kernel

theorem january :
    refs G23.b0[24] = [("14","9")] ∧
    (Loc.mk Acts.Z1200000056.«a14» "5" (some 4)).inForce = true ∧
    Acts.Z1200000056.«a14».has "9" = false ∧
    (Loc.mk Acts.Z030000474_.«a9-4» "9" (some 19)).inForce = true := by decide +kernel

theorem july_candidates :
    (Loc.mk Acts.Z1200000056.«a14» "7" (some 11)).inForce = true ∧
    (Loc.mk Acts.Z030000474_.«a9-4» "7" (some 17)).inForce = true ∧
    ["7/1","7/2","7/3"].all (Acts.Z1200000056.«a14».live ·) = true := by decide +kernel

inductive Role where | head | member | chiefAccountant
  deriving Repr
inductive Organization where | microfinance | creditPartnership | pawnshop
  deriving Repr
inductive Result where | withheld | exempt | passes | fails
  deriving Repr, DecidableEq

/-- Only the experience requirement in the local paragraph, in completed
years. Other role and licence requirements remain separate. -/
def experience (confirmed : Bool) (org : Organization) (role : Role) (years management : Nat) : Result :=
  if !confirmed || management > years then .withheld else
  match org with
  | .creditPartnership | .pawnshop => .exempt
  | .microfinance =>
    let ok := match role with
      | .head => decide (years ≥ 3 ∧ management ≥ 1)
      | _ => decide (years ≥ 2)
    if ok then .passes else .fails

theorem head_condition (y m : Nat) (h : m ≤ y) :
    experience true .microfinance .head y m = .passes ↔ y ≥ 3 ∧ m ≥ 1 := by
  simp [experience, Nat.not_lt.mpr h]
  omega

theorem exemptions (r : Role) (y m : Nat) (h : m ≤ y) :
    experience true .creditPartnership r y m = .exempt ∧
    experience true .pawnshop r y m = .exempt := by
  simp [experience, Nat.not_lt.mpr h]

theorem unconfirmed (o : Organization) (r : Role) (y m : Nat) :
    experience false o r y m = .withheld := by simp [experience]

theorem boundary :
    experience true .microfinance .head 3 0 = .fails ∧
    experience true .microfinance .head 3 1 = .passes ∧
    experience true .microfinance .member 1 1 = .fails ∧
    experience true .microfinance .member 2 0 = .passes ∧
    experience true .microfinance .chiefAccountant 2 0 = .passes ∧
    experience true .creditPartnership .head 1 2 = .withheld := by decide +kernel

end KzLaw.GroupReview
