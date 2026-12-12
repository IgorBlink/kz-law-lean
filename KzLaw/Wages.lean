import KzLaw.Kernel.WorkCalendar
import KzLaw.Deadlines.T4

/-! Law 414, articles 61 and 113. The fact of termination, issue of a
document and effective payment are independent evidence. All calendar
computations use the supplied local schedule, starting with the event day. -/
namespace KzLaw.Wages
open Acts.K1500000414 WorkCalendar Deadlines Effect Lists Fact
set_option maxHeartbeats 5000000
set_option maxRecDepth 6000

theorem locations :
    ["1","2","3"].all a61.live ∧ ["1","2","3","4"].all a113.live := by decide +kernel

def finalTerms : Spec := ⟨.work,3,.upper,.after⟩
def copyTerms : Spec := ⟨.work,3,.upper,.fromDay⟩

def matchesSource (s : Span) (art path : String) (line : Nat) (expected : Spec) : Bool :=
  s.valid && s.source.art.act == "K1500000414" && s.source.art.num == art &&
  s.source.path == path && s.line == line && s.spec == expected

theorem registered :
    (T4.spans[56]?.map fun s => matchesSource s "61" "3" 1649 copyTerms) = some true ∧
    (T4.spans[66]?.map fun s => matchesSource s "113" "4" 2519 finalTerms) = some true :=
  by decide +kernel

structure EndFacts where
  household : Fact
  naturalEmployer : Fact
  died : Fact
  declaredDead : Fact
  declaredMissing : Fact

/-- Whether the employer act is required under article 61(1) alone. -/
def needAct (f : EndFacts) : Fact :=
  let event := someHold [f.died,f.declaredDead,f.declaredMissing]
  match someHold [f.household,allHold [f.naturalEmployer,event]] with
  | yes => no
  | no => yes
  | missing => missing

theorem individual :
    needAct ⟨no,yes,no,no,yes⟩ = no ∧ needAct ⟨no,missing,no,no,yes⟩ = missing ∧
    needAct ⟨no,no,missing,missing,missing⟩ = yes ∧ needAct ⟨yes,no,no,no,no⟩ = no :=
  by decide +kernel

def actGround (issued ground specifiedByCode : Fact) : Fact :=
  if issued = yes then allHold [ground,specifiedByCode] else missing

def timely (limit event : Option Nat) : Fact :=
  match limit,event with
  | some t,some d => if d ≤ t then yes else no
  | _,_ => missing

/-- Registered dispatch with notice is dated by dispatch. The receipt
date is not substituted. Each time is an offset from issuing the act.
An ordinary negative finding requires evidence of nonperformance. -/
def copy (limit handover dispatch : Option Nat) (handed sent registered notice : Fact) :=
  someHold [allHold [handed,timely limit handover],
    allHold [sent,registered,notice,timely limit dispatch]]

theorem delivery :
    copy (some 3) none (some 3) no yes yes yes = yes ∧
    copy (some 3) none (some 3) no yes yes no = no ∧
    copy (some 3) (some 3) none yes no no no = yes ∧
    copy (some 3) none none missing missing missing missing = missing := by decide +kernel

/-- Count from the next day under art. 13. Same rule for count, independent
origins. A missing calendar never substitutes a five-day week. -/
def due (d : Date) (ds : List Bool) (forCopy : Bool) :=
  (if forCopy then copyTerms else finalTerms).endOffset d ds 1

theorem counted (d : Date) (h : d.valid = true) (ds : List Bool) (c : Bool) (n : Nat) :
    due d ds c = some (n+1) ↔ (ds.drop 1)[n]? = some true ∧ rank (ds.drop 1) n = 2 := by
  rw [← work_iff]
  cases c <;> simp [due,copyTerms,finalTerms,Spec.endOffset,h,Nat.add_comm] <;>
    cases workOffset ds.tail 2 <;> simp

theorem august_case :
    due ⟨2026,8,26⟩ (august .published .five) false = some 6 ∧
    due ⟨2026,8,26⟩ (august .july .five) false = some 5 ∧
    due ⟨2026,8,26⟩ (august .published .six) false = some 3 ∧
    due ⟨2026,8,26⟩ (august .july .six) false = some 3 ∧
    due ⟨2026,8,27⟩ ((august .july .five).drop 1) true = some 5 := by decide +kernel

/-- Per month, after establishing the applicable contractual payday and
the obligation. The 10th is a ceiling, not an inferred contractual date. -/
def regularTerms (money nationalCurrency contractual : Fact) (payments : Nat)
    (salaryMonth agreed : Date) : Fact :=
  if !salaryMonth.valid || !agreed.valid then missing else
  let ten := { move salaryMonth 1 with day := 10 }
  allHold [money,nationalCurrency,contractual,if payments ≥ 1 then yes else no,
    if agreed.ordinal ≤ ten.ordinal then yes else no]

/-- Evidence is supplied in reverse order, agreed day first. Consecutive
closures are treated as one closed interval in the illustrated schedule. -/
def earlierPay (reverseDays : List Bool) := workOffset reverseDays 0

theorem previous (xs : List Bool) (k : Nat) :
    earlierPay xs = some k ↔ xs[k]? = some true ∧ rank xs k = 0 :=
  work_iff xs 0 k

theorem two_directions :
    regularTerms yes yes yes 1 ⟨2026,4,1⟩ ⟨2026,5,10⟩ = yes ∧
    regularTerms yes yes yes 1 ⟨2026,4,1⟩ ⟨2026,5,11⟩ = no ∧
    earlierPay [false,false,true] = some 2 ∧ adjust [false,false,true] 0 = some 2 ∧
    earlierPay [false,false] = none := by decide +kernel

structure Details where
  writing : Fact
  electronic : Fact
  everyMonth : Fact
  eachWorker : Fact
  components : Fact
  withheldAmounts : Fact
  withheldGrounds : Fact
  pensionWithheld : Fact
  pensionSent : Fact
  net : Fact

def statement (s : Details) : Fact :=
  allHold [someHold [s.writing,s.electronic],s.everyMonth,s.eachWorker,s.components,
           s.withheldAmounts,s.withheldGrounds,s.pensionWithheld,s.pensionSent,s.net]

theorem necessary (s : Details) (h : statement s = yes) :
    (s.writing = yes ∨ s.electronic = yes) ∧ s.pensionSent = yes ∧ s.net = yes := by
  simp [statement,every_passes,some_iff] at h
  exact ⟨by simpa only [eq_comm] using h.1,h.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2⟩

/-- Day after the due day through the actual payment day inclusive.
Use one outstanding amount per run. For partial payments split the debt.
The day-count denominator and rounding are not provided by art. 113. -/
def lateDays (deadline paid : Nat) := paid - deadline

theorem delay (t p : Nat) : lateDays t p = 0 ↔ p ≤ t := by unfold lateDays; omega

theorem include_payment (deadline p : Nat) (h : deadline ≤ p) :
    lateDays deadline (p+1) = lateDays deadline p + 1 := by unfold lateDays; omega

def penalty (debt deadline paid : Nat) (baseOnPayment : Nat → Option Nat)
    (yearDays : Option Nat) : Option (Nat × Nat) := do
  let days := lateDays deadline paid
  if days = 0 || debt = 0 then return (0,1)
  let rate ← baseOnPayment paid
  let divisor ← yearDays
  if divisor = 0 then none
  else some (debt * days * 5 * rate, 4 * 10000 * divisor)

theorem one_day :
    lateDays 5 6 = 1 ∧ lateDays 6 6 = 0 ∧
    penalty 100000 5 6 (fun d => if d = 6 then some 1500 else none) (some 365) =
      some (750000000,14600000) ∧
    penalty 100000 5 6 (fun _ => none) (some 365) = none ∧
    penalty 100000 5 6 (fun _ => some 1500) none = none := by decide +kernel

end KzLaw.Wages
