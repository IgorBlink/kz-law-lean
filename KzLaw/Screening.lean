import KzLaw.Amendments
import KzLaw.Acts.K1500000414.S0
import KzLaw.Acts.K2000000360.S0

/-! Two articles numbered 87, one employer and one change of version.
The baseline is the supplied consolidated text held constant except for
Z2600000295 art. 1 point 1 subpoint 5 and point 2. Calendar comparisons
represent a two-edition simulation, not the history of earlier legislation. -/
namespace KzLaw.Screening
open KzLaw.Effect KzLaw.Amendment KzLaw.Acts
set_option maxHeartbeats 3000000

def change : Date := ⟨2027,1,1⟩
def exceptions : List Entry :=
  [⟨⟨1,5,false⟩,.fixed change⟩,⟨⟨2,0,false⟩,.fixed change⟩]

def traced (a n : String) (line : Nat) (item : Nat) (w : Witness) : Bool :=
  w.valid && w.owner == "Z2600000295" && w.first == 189 &&
  w.act == a && w.article == n && w.command == line &&
  decide (exceptions[item]? = some w.entry) &&
  w.source.any fun g => g.base.any fun c => decide (c.trigger = .afterDays 60)

theorem traces :
    (KzLaw.Amendments.batch7[44]?).any (traced "K1500000414" "23" 51 0) = true ∧
    (KzLaw.Amendments.batch10[44]?).any (traced "K2000000360" "87" 171 1) = true := by
  decide +kernel

theorem scope :
    resolve exceptions 1 5 = some (.fixed change) ∧
    resolve exceptions 2 0 = some (.fixed change) ∧
    resolve exceptions 1 4 = none ∧ resolve exceptions 1 6 = none ∧
    resolve exceptions 3 0 = none := by decide +kernel

theorem locations :
    K1500000414.a23.live "2/26-1" = true ∧
    ["1","1/1","1/2","2","3","3/1","3/2","4","5","5/1","5/2","5/3",
     "5/4","5/5","5/6","5/7","6"].all K1500000414.a87.live = true ∧
    ["1","2","3","4","5"].all K2000000360.a87.live = true := by decide +kernel

inductive Annual where
  | basic | additional
  deriving DecidableEq, Repr
inductive Social where
  | unpaid | study | birthOrAdoption | unpaidChildcare | screening | prenatal | scientist
  deriving DecidableEq, Repr
inductive Leave where
  | annual (kind : Annual)
  | social (kind : Social)
  deriving DecidableEq, Repr

/-- Classification only. Further eligibility, the authority's procedure,
and statutory exceptions to credit for service are external facts. -/
def address : Leave → String
  | .annual .basic => "3/1"
  | .annual .additional => "3/2"
  | .social .unpaid => "5/1"
  | .social .study => "5/2"
  | .social .birthOrAdoption => "5/3"
  | .social .unpaidChildcare => "5/4"
  | .social .screening => "5/5"
  | .social .prenatal => "5/6"
  | .social .scientist => "5/7"

theorem address_live (l : Leave) : K1500000414.a87.live (address l) = true := by
  cases l with
  | annual k => cases k <;> decide +kernel
  | social k => cases k <;> decide +kernel

inductive Duration where
  | calendar | annualCap (workingDays : Nat) | minimum (workingDays : Nat) | unspecified
  deriving DecidableEq, Repr

def duration : Leave → Duration
  | .annual _ => .calendar
  | .social .screening => .annualCap 3
  | .social .prenatal => .minimum 3
  | _ => .unspecified

/-- For prenatal registration before 12 weeks the minimum is per leave.
Only the screening cap uses days already used during the year. -/
def permittedByDuration (l : Leave) (used requested : Nat) : Option Bool :=
  match duration l with
  | .annualCap n => some (decide (used + requested ≤ n))
  | .minimum n => some (decide (n ≤ requested))
  | _ => none

theorem cap (u r : Nat) :
    permittedByDuration (.social .screening) u r = some true ↔ u + r ≤ 3 := by
  simp [permittedByDuration,duration]

theorem opposite :
    permittedByDuration (.social .screening) 2 1 = some true ∧
    permittedByDuration (.social .screening) 2 2 = some false ∧
    permittedByDuration (.social .prenatal) 0 2 = some false ∧
    permittedByDuration (.social .prenatal) 0 4 = some true := by decide +kernel

structure LeaveFacts where
  issued : Bool
  employerAct : Bool
  serviceException : Bool
  credited : Bool
  job : Bool
  averagePay : Bool
  beforeWeek12 : Bool
  eligibleScientist : Bool
  deriving Repr

/-- Selected requirements once leave was granted. Missing evidence of
granting an otherwise due leave is handled separately by employerOK. -/
def recorded (l : Leave) (f : LeaveFacts) : Bool :=
  !f.issued || (f.employerAct && match l with
    | .annual _ => f.job && f.averagePay
    | .social kind =>
      (f.serviceException || f.credited) &&
      match kind with
      | .prenatal => f.beforeWeek12
      | .scientist => f.eligibleScientist
      | .screening => f.job && f.averagePay
      | _ => true)

inductive Duty where
  | attendUnderProcedure | recordInHealthPassport | superviseTimingAndQuality
  | enable | releaseAtWork | paidLeave | directWorker | notifyWorker | informEmployer
  deriving DecidableEq, Repr
inductive Actor where
  | targetPerson | examiningProvider | regulator | employer | attachedProvider
  deriving DecidableEq, Repr

def actor : Duty → Actor
  | .attendUnderProcedure => .targetPerson
  | .recordInHealthPassport => .examiningProvider
  | .superviseTimingAndQuality => .regulator
  | .notifyWorker | .informEmployer => .attachedProvider
  | _ => .employer

structure Facts where
  target : Bool
  worker : Bool
  workHours : Bool
  guaranteed : Bool
  insuredProgram : Bool
  completed : Bool
  leaveDue : Bool -- external assessment under the applicable health rules
  deriving Repr

/-- 'informEmployer' is about persons due for screening. No transmission
of diagnoses or results is inferred from that duty. -/
def duty (d : Nat) (f : Facts) : Duty → Bool
  | .attendUnderProcedure => f.target
  | .recordInHealthPassport => f.completed
  | .superviseTimingAndQuality => true
  | .enable => f.worker && f.target && (f.guaranteed || f.insuredProgram)
  | .releaseAtWork => f.worker && f.target && f.workHours
  | .paidLeave => f.worker && f.leaveDue
  | .directWorker | .notifyWorker | .informEmployer =>
    f.worker && f.target && decide (change.ordinal ≤ d)

def employerOK (d : Nat) (f : Facts) (l : LeaveFacts) (directed : Bool) : Bool :=
  (!duty d f .paidLeave || l.issued) && recorded (.social .screening) l &&
  (!duty d f .directWorker || directed)

theorem synchronized (d : Nat) (f : Facts) :
    duty d f .directWorker = duty d f .notifyWorker ∧
    duty d f .notifyWorker = duty d f .informEmployer ∧
    actor .directWorker ≠ actor .notifyWorker := by
  simp [duty,actor]

theorem transition (d : Nat) (f : Facts) :
    duty d f .directWorker = true ↔
    f.worker = true ∧ f.target = true ∧ change.ordinal ≤ d := by
  simp [duty,and_assoc]

theorem leave_independent (d e : Nat) (f : Facts) :
    duty d f .paidLeave = duty e f .paidLeave := rfl

def sample : Facts := ⟨true,true,true,true,false,false,true⟩
def granted : LeaveFacts := ⟨true,true,false,true,true,true,false,false⟩

theorem change_alone :
    employerOK (Date.ordinal ⟨2026,12,31⟩) sample granted false = true ∧
    employerOK (Date.ordinal ⟨2027,1,1⟩) sample granted false = false ∧
    employerOK (Date.ordinal ⟨2027,1,1⟩) sample granted true = true := by decide +kernel

end KzLaw.Screening
