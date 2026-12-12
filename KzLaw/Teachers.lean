import KzLaw.CaseSites
import KzLaw.Acts.Z1900000293

/-! Conditional fragments of Law 293 art. 8 and order 191 rules 9, 13, 35.
Monthly load and hours actually taught are distinct units. Values are exact
fractions of an input rate, before any other adjustments or rounding. -/
namespace KzLaw.Teachers
open KzLaw.Acts.Z1900000293 KzLaw.Powers KzLaw.Lists Fact
set_option maxHeartbeats 4000000
set_option maxRecDepth 6000

theorem locations : ["2","3","3/1","3/2","3/3","3/4","3/5"].all a8.live := by decide +kernel

def matchesRole (e : Entry) (m : Mode) : Bool :=
  e.source.art.act == "Z1900000293" && e.source.art.num == "8" &&
  e.line == 179 && e.source.path == "2" && e.source.idx == some 1 &&
  e.mode == m && e.target == .regulator

theorem gates :
    (CaseSites.education.map fun e => matchesRole e .approve) = some true ∧
    (CaseSites.labour.map fun e => matchesRole e .agree) = some true := by decide +kernel

/-- For the same instrument, after checking the identity and competence
of the education and labour bodies, respectively. No historical inference. -/
-- Local action identifiers remain independent of the generated row order.
def actions (educationApproval labourConsent : Fact) : Fact :=
  required [0,1] [
    (0, check yes yes yes .approve (fun _ => educationApproval)),
    (1, check yes yes yes .agree (fun _ => labourConsent))]

theorem both (x y : Fact) : actions x y = yes ↔ x = yes ∧ y = yes := by
  cases x <;> cases y <;> decide +kernel

theorem separate : actions yes missing = missing ∧ actions yes no = no ∧
    required [0,1] [(0,.supported),(0,.supported)] = missing := by decide +kernel

/-- Reader supplies the applicable category, including the role of an
educator in the last two subpoints. No implicit priority for overlapping roles. -/
inductive Role where
  | secondary | technical | additional | specialized | preschool | youthSports
  | boardingEducator | specialEducator
  deriving Repr, DecidableEq

def norm : Role → Nat
  | .secondary => 16
  | .technical | .additional | .specialized => 18
  | .preschool | .youthSports => 24
  | .boardingEducator => 30
  | .specialEducator => 25

theorem positive (r : Role) : 0 < norm r := by cases r <;> decide

inductive Method where
  | hourly | generalFromStart
  deriving Repr, DecidableEq

/-- The duration classification is an external fact about consecutive
calendar months, never a fixed 60-day threshold. -/
def method (overTwoConsecutiveMonths : Fact) : Option Method :=
  match overTwoConsecutiveMonths with
  | missing => none
  | no => some .hourly
  | yes => some .generalFromStart

def forMonth (duration : Fact) (monthIndex : Nat) : Option Method :=
  if monthIndex = 0 then none else method duration

theorem retroactive (m : Nat) :
    forMonth yes (m+1) = some .generalFromStart := by simp [forMonth,method]

theorem boundary : forMonth no 2 = some .hourly ∧ forMonth yes 1 = some .generalFromStart ∧
    forMonth missing 1 = none := by decide +kernel

structure Fraction where
  num : Nat
  den : Nat
  deriving Repr, DecidableEq

def hourly (adjustedPay averageHours actualHours : Nat) : Option Fraction :=
  if averageHours = 0 then none else some ⟨adjustedPay * actualHours, averageHours⟩

theorem no_classes (pay avg : Nat) (h : 0 < avg) :
    hourly pay avg 0 = some ⟨0,avg⟩ := by simp [hourly,Nat.ne_of_gt h]

/-- Only the ordinary teacher branch of paragraph 13 and the normative
load branch of paragraph 35. Eligibility and exclusions are external. -/
def monthly (eligible : Fact) (r : Role) (rate weekly : Nat) : Option Fraction :=
  if eligible = yes ∧ (r = .secondary ∨ r = .additional) then
    some ⟨rate * weekly, norm r⟩ else none

theorem load (r : Role) (h : r = .secondary ∨ r = .additional) (rate : Nat) :
    monthly yes r rate (norm r) = some ⟨rate * norm r,norm r⟩ := by simp [monthly,h]

theorem examples :
    monthly yes .secondary 240000 18 = some ⟨270000*16,16⟩ ∧
    monthly yes .additional 240000 18 = some ⟨240000*18,18⟩ ∧
    monthly yes .technical 240000 18 = none ∧
    monthly missing .secondary 240000 18 = none ∧ hourly 240000 0 1 = none := by decide +kernel

end KzLaw.Teachers
