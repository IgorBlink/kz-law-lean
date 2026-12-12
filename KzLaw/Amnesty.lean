import KzLaw.Headings

/-! Selected tests in Kazakhstan's historical Act 113 of 2006.
The caller establishes sentence classification, all exclusions outside the model,
the effective date and the start of the execution period. No inference about
a real case follows from a positive branch here. -/
namespace KzLaw.Amnesty
open Acts.Z060000113_

theorem locations :
    ["0/1","0/2","0/3","0/4"].all a1.live = true ∧
    [a1,a2,a3,a4,a5,a11,a12,a13,a14,a18,a19].all (fun a => a.live "") = true := by decide

structure Group where
  minor : Bool := false
  womanWithQualifyingDependent : Bool := false
  pregnant : Bool := false
  disabilityIorII : Bool := false
  pensionAgeReached : Bool := false
  deriving Repr

def listed (g : Group) : Bool :=
  g.minor || g.womanWithQualifyingDependent || g.pregnant || g.disabilityIorII || g.pensionAgeReached

theorem included (g : Group) : listed g = true ↔
    g.minor = true ∨ g.womanWithQualifyingDependent = true ∨ g.pregnant = true ∨
    g.disabilityIorII = true ∨ g.pensionAgeReached = true := by
  simp [listed, or_assoc]

inductive Category where | lesser | serious | other deriving DecidableEq, Repr
inductive Result where
  | invalid | blocked | documents | first | second | third | fourth | fifth | outside
  deriving DecidableEq, Repr

/-- Month counts are exact whole months for this example. The served fractions
use the opening date and the remaining term uses the date of review. -/
structure Facts where
  group : Group
  category : Category
  months : Nat
  atStart : Nat
  atReview : Nat
  inWindow : Bool
  firstCustody : Bool
  documented : Bool
  outsideOffence : Bool
  objects : Bool
  deriving Repr

def valid (x : Facts) : Bool := decide (0 < x.months ∧ x.atStart ≤ x.atReview ∧ x.atReview ≤ x.months)

def thirdServed (months served : Nat) : Bool := decide (months ≤ 3*served)
def halfServed (months served : Nat) : Bool := decide (months ≤ 2*served)

def opening (x : Facts) : Option Result :=
  match x.category with
  | .lesser =>
    if listed x.group then some .first
    else if thirdServed x.months x.atStart then some .second else none
  | .serious =>
    if listed x.group && thirdServed x.months x.atStart then some .third
    else if x.firstCustody && halfServed x.months x.atStart then some .fourth else none
  | .other => none

def remaining (x : Facts) : Bool := x.inWindow && decide (x.months - x.atReview < 12)

def decideCase (x : Facts) : Result :=
  if !valid x then .invalid
  else if x.objects || x.outsideOffence then .blocked
  else if listed x.group && !x.documented then .documents
  else (opening x).getD (if remaining x then .fifth else .outside)

/-- Whether the model also releases a still unexecuted additional sentence. -/
def additional (answer : Result) (unexecutedAtStart : Bool) : Bool :=
  match answer with
  | .first | .second | .third | .fourth | .fifth => unexecutedAtStart
  | _ => false

theorem third_exact (n s : Nat) : thirdServed n s = true ↔ (n+2)/3 ≤ s := by
  simp only [thirdServed, decide_eq_true_eq]
  omega

theorem half_exact (n s : Nat) : halfServed n s = true ↔ (n+1)/2 ≤ s := by
  simp only [halfServed, decide_eq_true_eq]
  omega

theorem blocked (x : Facts) (h : valid x = true)
    (stop : x.objects || x.outsideOffence) : decideCase x = .blocked := by
  simp [decideCase,h,stop]

theorem evidence (x : Facts) (h : valid x = true) (consent : x.objects = false)
    (all : x.outsideOffence = false) (g : listed x.group = true) (d : x.documented = false) :
    decideCase x = .documents := by simp [decideCase,h,consent,all,g,d]

theorem frozen (x : Facts) (r : Nat) :
    opening { x with atReview := r } = opening x := by rfl

theorem first_applicable (x : Facts) (h : valid x = true)
    (clear : (x.objects || x.outsideOffence) = false)
    (proof : (listed x.group && !x.documented) = false) (r : Result)
    (early : opening x = some r) : decideCase x = r := by
  simp only [decideCase,h,clear,proof,early]
  rfl

theorem residual (x : Facts) (h : valid x = true)
    (clear : (x.objects || x.outsideOffence) = false)
    (proof : (listed x.group && !x.documented) = false) (miss : opening x = none) :
    decideCase x = .fifth ↔ x.inWindow = true ∧ x.months - x.atReview < 12 := by
  simp only [decideCase,h,clear,proof,miss]
  simp [remaining]

theorem executed (r : Result) : additional r false = false := by cases r <;> rfl

def sample : Facts := ⟨{}, .lesser, 18, 5, 6, true, false, false, false, false⟩

theorem two_clocks :
    decideCase sample = .outside ∧
    decideCase { sample with atReview := 7 } = .fifth ∧
    decideCase { sample with atStart := 6, atReview := 7 } = .second ∧
    decideCase { sample with atReview := 7, inWindow := false } = .outside := by decide

end KzLaw.Amnesty
