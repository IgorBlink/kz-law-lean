import KzLaw.Lists.R10
import KzLaw.Lists.R13
import KzLaw.Lists.R9
import KzLaw.Checks
import KzLaw.Kernel.Effect
import KzLaw.Acts.K2500000214.S2

/-! A scoped comparison, not advice about registration. Income is supplied
as integer tenge. The examples assume one activity, one tax year, no other
income, and no issue about which amounts belong in which base. No status
is inferred merely from a low income. -/
namespace KzLaw.Business
open KzLaw KzLaw.Lists KzLaw.Effect KzLaw.Acts
open Fact
set_option maxHeartbeats 3500000
set_option maxRecDepth 4000

def trace (g : Group) (a n parent : String) (mode : Kind) (size : Nat) : Bool :=
  g.valid && g.parent.art.act == a && g.parent.art.num == n &&
  g.parent.path == parent && decide (g.kind = mode) && g.items.length == size

theorem traced :
    R9.groups[20]?.any (fun g => trace g "K1500000375" "35" "2" .someOf 2) = true ∧
    R10.groups[0]?.any (fun g => trace g "K1500000375" "35" "3" .exemption 3) = true ∧
    R10.groups[16]?.any (fun g => trace g "K1500000375" "143" "3" .every 4) = true ∧
    R13.groups[5]?.any (fun g => trace g "K1500000414" "27" "" .someOf 3) = true := by
  decide +kernel

theorem exclusions :
    (R10.groups[0]?.map (fun g => g.items.map Item.label)) = some ["1","2","9"] ∧
    R10.groups[0]?.bind (fun g => g.assess 7 .yes .yes) = none ∧
    R10.groups[0]?.bind (fun g => g.assess 13 .yes .yes) = some .exempt ∧
    R13.groups[4]?.bind (fun g => g.assess 38 .yes .no) = none ∧
    R13.groups[4]?.bind (fun g => g.assess 43 .yes .no) = some .breach ∧
    R13.groups[3]?.bind (fun g => g.assess 1 .yes .no) = some .claim := by
  decide +kernel

theorem locations :
    ["1","2","2/1","2/2","3","3/1","3/2","3/9","3-1"].all K1500000375.a35.live = true ∧
    ["1","2","2/1","2/2","2/3"].all K2500000214.a718.live = true ∧
    ["1","2","3","4","5"].all K2500000214.a719.live = true ∧
    ["1","2","3","4"].all K2500000214.a720.live = true ∧
    ["1","2","2/1","2/2","2/3","2/4","3","4"].all K2500000214.a721.live = true ∧
    K1500000414.a26.live "1-1" = true := by decide +kernel

/-- Labour 26(1-1) and 27. 'Personal performance' alone is not the
second sign: submission to work rules is also needed. -/
def labourSign (job personal rules wage : Fact) : Fact :=
  someHold [job,allHold [personal,rules],wage]

def civilProhibition (individual job personal rules wage : Fact) : Fact :=
  allHold [individual,labourSign job personal rules wage]

theorem employment :
    labourSign no yes no no = no ∧ labourSign no yes missing no = missing ∧
    labourSign yes yes yes yes = yes ∧
    civilProhibition yes no yes yes no = yes ∧
    civilProhibition no yes yes yes yes = no ∧
    R13.groups[5]?.map (fun g => g.test [yes,yes,yes]) = some yes := by decide +kernel

/-- Read the two negatives of Entrepreneurial Code 143(3)(3) as separate
checks. Direct connection, checkability and non-duplication are supplied. -/
def checklist (linked inspectable specific noReferral unique : Fact) : Fact :=
  allHold [linked,inspectable,allHold [specific,noReferral],unique]

theorem completeChecklist (a b c d e : Fact) :
    checklist a b c d e = yes ↔ a = yes ∧ b = yes ∧ c = yes ∧ d = yes ∧ e = yes := by
  simp [checklist,every_passes, and_assoc]

def annualLimit (mci : Nat) := mci * 360
def monthLimit (mci : Nat) := mci * 300

/-- Article 35(1): the registration office follows the declared location. -/
def correctOffice (declared office : Nat) : Bool := declared == office

inductive Staff where
  | none | temporary | permanent
  deriving DecidableEq, Repr

/-- Art. 35(2) only. Article 35(3) and (3-1) must be assessed separately. -/
def general (mci annual : Nat) (staff : Staff) : Bool :=
  decide (staff = .permanent ∨ annualLimit mci < annual)

inductive Income where
  | sourceTaxed | assessedByIndividual | confirmedSpecial | other | uncertain
  deriving DecidableEq, Repr

/-- No inference for mixed receipts or incomplete classification.
"confirmedSpecial" is evidence of taxation under the regime, not eligibility.
The energy flag denotes only the activity within the statutory exception. -/
def exemption (staff : Staff) (income : Income) (qualifyingNetEnergy : Bool) : Fact :=
  if qualifyingNetEnergy then yes
  else if staff = .permanent then no
  else match income with
  | .sourceTaxed | .assessedByIndividual | .confirmedSpecial => yes
  | .other => no
  | .uncertain => missing

inductive Result where
  | belowTrigger | needsReview | requiredByTwo | exceptionOnly | overlap
  deriving DecidableEq, Repr

def readRegistration (duty : Bool) (exc : Fact) : Result :=
  match duty,exc with
  | true, yes => .overlap
  | false, yes => .exceptionOnly
  | true, missing => .needsReview
  | true, no => .requiredByTwo
  | false, _ => .belowTrigger

theorem strict (m a : Nat) :
    general m a .none = true ↔ 360 * m < a := by
  simp [general,annualLimit,Nat.mul_comm]

theorem no_hiding (m a : Nat) (exc : Fact) :
    readRegistration (general m a .none) exc = .overlap ↔
      360 * m < a ∧ exc = yes := by
  cases exc <;> simp [general,annualLimit,readRegistration,Nat.mul_comm] <;>
    split <;> simp_all

/-- Art. 718. The activity list and compliance with the application
procedure are independent inputs, not facts deduced from tax receipts. -/
structure Person where
  citizen : Bool
  kandas : Bool
  registered : Bool
  allowedActivities : Bool
  staff : Staff
  procedureOK : Bool
  deriving Repr

def fitsMonth (mci amount : Nat) (p : Person) : Bool :=
  (p.citizen || p.kandas) && !p.registered && p.allowedActivities &&
  decide (p.staff = .none) && decide (amount ≤ monthLimit mci) && p.procedureOK

def yearTest (mci : Nat) (p : Person) (months : List Nat) : Option Bool :=
  if months.length = 12 then some (months.all (fun v => fitsMonth mci v p)) else none

theorem monthly (m a : Nat) (p : Person) :
    fitsMonth m a p = true ↔
      (p.citizen = true ∨ p.kandas = true) ∧ p.registered = false ∧
      p.allowedActivities = true ∧ p.staff = .none ∧ a ≤ 300 * m ∧ p.procedureOK = true := by
  simp only [fitsMonth, Bool.and_eq_true,Bool.or_eq_true,Bool.not_eq_true',decide_eq_true_eq]
  simp [monthLimit,Nat.mul_comm,and_assoc]

theorem total_bound (m : Nat) (p : Person) (xs : List Nat)
    (h : xs.all (fun v => fitsMonth m v p) = true) :
    xs.sum ≤ xs.length * monthLimit m := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.all_cons,Bool.and_eq_true] at h
    have hx := (monthly m x p).mp h.1
    have le : x ≤ monthLimit m := by
      simpa [monthLimit,Nat.mul_comm] using hx.2.2.2.2.1
    have rest := ih h.2
    rw [List.sum_cons,List.length_cons,Nat.succ_mul]
    omega

def examplePerson : Person := ⟨true,false,false,true,.none,true⟩
def spread := List.replicate 12 200000
def peak := 2400000 :: List.replicate 11 0

theorem edges :
    annualLimit Checks.mci = 1557000 ∧ monthLimit Checks.mci = 1297500 ∧
    general Checks.mci 1557000 .none = false ∧ general Checks.mci 1557001 .none = true ∧
    fitsMonth Checks.mci 1297500 examplePerson = true ∧
    fitsMonth Checks.mci 1297501 examplePerson = false ∧
    fitsMonth Checks.mci 100 {examplePerson with staff := .temporary} = false ∧
    general Checks.mci 100 .temporary = false ∧ general Checks.mci 100 .permanent = true := by
  decide +kernel

theorem same_total :
    spread.sum = peak.sum ∧ spread.sum = 2400000 ∧
    yearTest Checks.mci examplePerson spread = some true ∧
    yearTest Checks.mci examplePerson peak = some false ∧
    readRegistration (general Checks.mci spread.sum .none)
      (exemption .none .confirmedSpecial false) = .overlap ∧
    readRegistration (general Checks.mci spread.sum .none)
      (exemption .none .uncertain false) = .needsReview := by decide +kernel

theorem no_annual_substitute :
    ¬ ∃ f : Nat → Option Bool, ∀ xs : List Nat, xs.length = 12 →
      f xs.sum = yearTest Checks.mci examplePerson xs := by
  rintro ⟨f,h⟩
  have a := h spread (by decide +kernel)
  have b := h peak (by decide +kernel)
  rw [same_total.1,same_total.2.2.1] at a
  rw [same_total.2.2.2.1] at b
  exact (by decide : some true ≠ (some false : Option Bool)) (a.symm.trans b)

/-! Articles 719–721. Inputs refer to one reporting month. The parties,
the personal income tax base and the transfer due dates are separate.
No calculation of social payments or adjustment for non-business days. -/
structure Receipt where
  settlement : Date
  amount : Nat
  listedActivity : Bool
  assignedToAgent : Bool
  deriving Repr

def inPeriod (year month : Nat) (r : Receipt) : Bool :=
  r.settlement.valid && r.settlement.year == year && r.settlement.month == month &&
    r.listedActivity

def gross (year month : Nat) (rs : List Receipt) :=
  ((rs.filter (inPeriod year month)).map Receipt.amount).sum

def splitBase (gross agent : Nat) : Option Nat :=
  if agent ≤ gross then some (gross - agent) else none

theorem conservation (g a x : Nat) :
    splitBase g a = some x ↔ a + x = g := by
  unfold splitBase
  split <;> simp <;> omega

def personalTax (base : Nat) := base * 0 / 100
theorem zero (base : Nat) : personalTax base = 0 := by simp [personalTax]

inductive Book where
  | application | independent
  deriving DecidableEq, Repr

def bookkeeping (noPublicNetwork : Bool) : Book :=
  if noPublicNetwork then .independent else .application

structure OfflineEntry where
  date : Date
  operation : String
  amount : Option Nat
  daily : Option Nat
  monthly : Option Nat

def OfflineEntry.valid (e : OfflineEntry) : Bool :=
  e.date.valid && !e.operation.isEmpty && e.amount.isSome && e.daily.isSome && e.monthly.isSome

def recognisedOffline (periodOnDocument : Bool) (paid : Nat) : Option Nat :=
  if periodOnDocument then some paid else none

structure Platform where
  linksParties : Bool
  businessOperator : Bool
  providesContact : Bool
  customerRegistered : Bool
  orderPlaced : Bool
  productOwnerBusiness : Bool
  integrationCompliant : Bool
  deriving Repr

def Platform.operator (p : Platform) := p.linksParties && p.businessOperator && p.providesContact
def Platform.integrator (p : Platform) := p.productOwnerBusiness && p.integrationCompliant
def Platform.customer (p : Platform) := p.customerRegistered && p.orderPlaced

def agentDuty (p : Platform) (inRegime listed viaPlatform executor : Bool) : Bool :=
  inRegime && listed && viaPlatform && executor && p.operator

def monthlyBase (year month : Nat) (rs : List Receipt) (agent : Bool) : Option Nat :=
  if !(Date.valid ⟨year,month,1⟩) || !(rs.all fun r => r.settlement.valid) then none
  else
    let assigned := gross year month (rs.filter Receipt.assignedToAgent)
    if !agent && assigned != 0 then none
    else splitBase (gross year month rs) assigned

inductive Payer where
  | individual | agent
  deriving DecidableEq, Repr

def nominalDue (year month : Nat) (who : Payer) : Option Date :=
  let y := if month = 12 then year + 1 else year
  let m := if month = 12 then 1 else month + 1
  let due : Date := ⟨y,m,if who = .agent then 15 else 25⟩
  if (Date.valid ⟨year,month,1⟩) && due.valid then some due else none

def entries : List Receipt :=
  [⟨⟨2026,12,31⟩,450000,true,false⟩,⟨⟨2027,1,1⟩,800000,true,false⟩,
   ⟨⟨2026,12,15⟩,200000,true,true⟩,⟨⟨2026,12,10⟩,10000,false,false⟩]

theorem monthly_example :
    gross 2026 12 entries = 650000 ∧ monthlyBase 2026 12 entries true = some 450000 ∧
    monthlyBase 2026 12 entries false = none ∧ splitBase 9 10 = none ∧
    nominalDue 2026 12 .individual = some ⟨2027,1,25⟩ ∧
    nominalDue 2026 12 .agent = some ⟨2027,1,15⟩ ∧
    nominalDue 2026 13 .agent = none ∧
    recognisedOffline false 500 = none ∧ recognisedOffline true 0 = some 0 := by decide +kernel

theorem labour_link (job personal rules wage : Fact) :
    R13.groups[5]?.map (fun g => g.test [job,allHold [personal,rules],wage]) =
      some (labourSign job personal rules wage) := by rfl

theorem check_link (a b c d e : Fact) :
    R10.groups[16]?.map (fun g => g.test [a,b,allHold [c,d],e]) =
      some (checklist a b c d e) := by rfl

def observed (x : Bool) : Fact := if x then yes else no

theorem annual_link (m a : Nat) (staff : Staff) :
    R9.groups[20]?.map (fun g =>
      g.test [observed (decide (staff = .permanent)),observed (decide (annualLimit m < a))]) =
    some (observed (general m a staff)) := by
  change some (someHold [_,_]) = _
  by_cases s : staff = .permanent <;> by_cases i : annualLimit m < a <;>
    simp [general,s,i,observed,someHold]

theorem staff_effect (m amount : Nat) (income : Income) :
    readRegistration (general m amount .permanent) (exemption .permanent income false) =
      .requiredByTwo ∧ fitsMonth m amount {examplePerson with staff := .permanent} = false := by
  simp [general,exemption,readRegistration,fitsMonth]

theorem classic_overlap (m a : Nat) :
    readRegistration (general m a .none) (exemption .none .confirmedSpecial false) = .overlap ↔
      360 * m < a := by simp [no_hiding,exemption]

end KzLaw.Business
