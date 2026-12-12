import KzLaw.AgeData
import KzLaw.Kernel.Effect

/-! Age and tenure predicates. The input month counts below describe exact
whole-month examples. They must not be rounded down from longer service.
Neither meeting an age condition nor passing a screen awards a benefit. -/
namespace KzLaw.AgeCases
open KzLaw.Age KzLaw.Acts KzLaw.Effect KzLaw.AgeData
set_option maxRecDepth 5000
set_option maxHeartbeats 8000000

theorem addresses :
    ["1","3"].all K2300000224.a199.live = true ∧
    ["1","1/1","1/2","1/3","1/4","1/5","2","2/1","2/2"].all K2300000224.a200.live = true ∧
    K2300000224.a205.live "0/2" = true ∧ K2300000224.a206.live "1" = true ∧
    ["1","2","2/1","2/2","3","4"].all K2300000224.a207.live = true ∧
    Z2400000103.a30.live "2" = true ∧ ["1","3"].all Z2400000103.a31.live = true :=
  by decide +kernel

/-- Whole anniversary months. For a shorter target month, use its last
day. This convention is a parameter of the examples. -/
def completed (birth asOf : Date) : Option Nat :=
  if !birth.valid || !asOf.valid || asOf.ordinal < birth.ordinal then none
  else
    let m := (12 * asOf.year + asOf.month) - (12 * birth.year + birth.month)
    let day := min birth.day (Date.monthLength asOf.year asOf.month)
    some (if asOf.day < day then m-1 else m)

theorem month_end :
    completed ⟨2000,2,29⟩ ⟨2018,2,27⟩ = some 215 ∧
    completed ⟨2000,2,29⟩ ⟨2018,2,28⟩ = some 216 ∧
    completed ⟨2000,8,31⟩ ⟨2004,2,29⟩ = some 42 ∧
    completed ⟨2001,2,29⟩ ⟨2018,2,28⟩ = none ∧
    completed ⟨2031,1,1⟩ ⟨2029,1,1⟩ = none := by decide +kernel

/-- Numeric schedule printed in Article 207(1), including historical
entries. A historical age calculation says nothing about the start of
the Social Code itself. -/
def threshold (woman : Bool) (asOf : Date) : Option Nat :=
  if !asOf.valid || asOf.ordinal < (Date.mk 2001 7 1).ordinal then none
  else if !woman then some 756
  else some (if asOf.year < 2018 then 696
    else if asOf.year < 2023 then 702 + 6 * (asOf.year - 2018)
    else if asOf.year < 2028 then 732
    else min 756 (738 + 6 * (asOf.year - 2028)))

def regular (woman : Bool) (birth asOf : Date) : Option Bool := do
  let age ← completed birth asOf
  let n ← threshold woman asOf
  return decide (n ≤ age)

theorem table :
    (allRules.drop 309 |>.take 12) =
      [756,696,702,708,714,720,726,732,738,744,750,756].map (fun m => ⟨.atLeast,0,m⟩) ∧
    ([2002,2018,2019,2020,2021,2022,2023,2028,2029,2030,2031].map
      (fun y => threshold true ⟨y,1,1⟩)) =
      [696,702,708,714,720,726,732,738,744,750,756].map some :=
  by decide +kernel

theorem one_day :
    regular true ⟨1966,12,31⟩ ⟨2027,12,31⟩ = some true ∧
    regular true ⟨1967,1,1⟩ ⟨2028,1,1⟩ = some false ∧
    regular true ⟨1967,1,1⟩ ⟨2028,6,30⟩ = some false ∧
    regular true ⟨1967,1,1⟩ ⟨2028,7,1⟩ = some true := by decide +kernel

/-- Re-testing only today's cut can lose an earlier positive answer.
Do not use this function to cancel an existing right or payment. -/
theorem retest :
    regular true ⟨1966,12,31⟩ ⟨2027,12,31⟩ = some true ∧
    regular true ⟨1966,12,31⟩ ⟨2028,1,1⟩ = some false := by decide +kernel

/-- Article 207(2). Months are verified in the specified zones during
29 August 1949 through 5 July 1963. -/
def residence (woman citizen : Bool) (age monthsInScope : Nat) : Bool :=
  citizen && 60 ≤ monthsInScope && (if woman then 540 else 600) ≤ age

/-- Number of qualifying children born or adopted and raised to age eight. -/
def family (woman : Bool) (age raised : Nat) : Bool :=
  woman && 5 ≤ raised && 636 ≤ age

def judicialBar (termExpired retiredJudge maintenance : Bool) :=
  (termExpired || retiredJudge) && maintenance

def agePaths (ordinary zone children bar : Bool) :=
  (ordinary || zone || children) && !bar

/-- Only Article 205(2). Its independent exclusions must be checked
separately. Earlier awards under item 1 are outside this test. -/
def basicAgePath (ordinary exclusions : Bool) := ordinary && !exclusions

theorem special :
    residence true true 540 60 = true ∧ residence true true 540 59 = false ∧
    residence false true 599 60 = false ∧ residence false true 600 60 = true ∧
    family true 636 5 = true ∧ family true 636 4 = false ∧
    agePaths false false true false = true ∧ basicAgePath false false = false :=
  by decide +kernel

theorem barred (a b c : Bool) : agePaths a b c true = false := by simp [agePaths]

/-- Article 206(1), percentage of the applicable subsistence minimum.
Use separately established years of participation, not elapsed employment. -/
def rate (year years : Nat) : Option Nat :=
  if year < 2023 then none
  else
    let floorRate := if year = 2023 then 60 else if year = 2024 then 65 else 70
    let cap := if year = 2023 then 100 else if year = 2024 then 105 else
      if year = 2025 then 110 else if year = 2026 then 118 else 120
    some (min cap (floorRate + 2 * (years - 10)))

theorem cap2026 (years : Nat) :
    rate 2026 years = some 118 ↔ 34 ≤ years := by
  simp [rate, Nat.min_def]
  omega

theorem cap2027 (years : Nat) :
    rate 2027 years = some 120 ↔ 35 ≤ years := by
  simp [rate, Nat.min_def]
  omega

theorem change (years : Nat) :
    rate 2026 years ≠ rate 2027 years ↔ 35 ≤ years := by
  simp [rate, Nat.min_def]
  split <;> split <;> omega

/-- Articles 199 and 200. Each field stands for a verified circumstance
under the corresponding point, including required exceptions. -/
structure Application where
  filedByEligiblePerson : Bool
  filedByRepresentative : Bool
  agencyConfirmation : Bool
  incomplete : Bool
  expired : Bool
  expiresOnDecision : Bool
  identityMismatch : Bool
  replacementVerified : Bool
  noRight : Bool
  consentMissing : Bool
  documentFalse : Bool
  dataFalse : Bool
  applicantFails : Bool
  documentsFail : Bool

def intakeGrounds (f : Application) : List Bool :=
  [f.agencyConfirmation, f.incomplete || f.expired || f.expiresOnDecision,
   f.identityMismatch && !f.replacementVerified, f.noRight, f.consentMissing]

def decisionGrounds (f : Application) : List Bool :=
  [f.documentFalse || f.dataFalse, f.applicantFails || f.documentsFail]

/-- The application date is registration with required documents, if the
independent award and filing predicates have been verified. -/
def startIfAwarded (f : Application) (award : Bool) (registration : Option Date) : Option Date := do
  let day ← registration
  if day.valid && award && (f.filedByEligiblePerson || f.filedByRepresentative) &&
      !(intakeGrounds f).any id && !(decisionGrounds f).any id then some day else none

theorem registration (f : Application) (award : Bool) (d : Date)
    (h : startIfAwarded f award (some d) = some d) :
    d.valid = true ∧ award = true ∧ (intakeGrounds f).any id = false ∧
    (decisionGrounds f).any id = false := by
  simp [startIfAwarded] at h
  simp
  grind

theorem no_award (f : Application) (d : Option Date) : startIfAwarded f false d = none := by
  cases d <;> simp [startIfAwarded]

theorem replacement (f : Application) :
    (intakeGrounds f)[2]? = some true ↔
    f.identityMismatch = true ∧ f.replacementVerified = false := by
  change some (f.identityMismatch && !f.replacementVerified) = some true ↔ _
  simp

/-- Science Act. Earlier rows 697–699 contain the repeated age test. The
amendment introduces Article 1(27-1) outside the old article structure. -/
theorem old_limits :
    ([697,698,699].map fun i => allRules[i]?) =
    [some ⟨.inclusive,0,480⟩,some ⟨.inclusive,0,480⟩,some ⟨.inclusive,0,480⟩] :=
  by decide +kernel

def scienceDay := Date.mk 2026 8 25

theorem amendment :
    (Trigger.afterDays 60).start {published := some (Date.mk 2026 6 25).ordinal} =
    some scienceDay.ordinal ∧
    (Trigger.afterDays 60).start {} = none := by decide +kernel

structure Research where
  ageMonths : Nat
  service : Nat
  care : Nat
  active : Bool
  obtains : Bool
  implements : Bool
  earlierStatus : Bool
  deriving Repr

/-- Service is gross qualifying experience. Care is the verified overlap
of that service with eligible childcare time before a child turns three.
Both are supplied as exact whole months. -/
def researcher (revised : Bool) (f : Research) : Option Bool :=
  if revised then
    if f.service < f.care then none else
      some (decide (f.ageMonths < 540 ∧ f.service - f.care ≤ 120) &&
            f.active && f.obtains && f.implements)
  else some (f.earlierStatus && f.ageMonths < 492)

def onDay (d : Date) (f : Research) : Option Bool :=
  if d.valid then researcher (decide (scienceDay.ordinal ≤ d.ordinal)) f else none

inductive Track where | housing | grant | endowment deriving Repr, DecidableEq

/-- Only the young-scientist route. Housing service is a separate
qualifying input. An award remains discretionary. -/
def track (t : Track) (status : Option Bool) (mainJob : Bool) (housingService : Nat)
    (participates recognised fund : Bool) : Option Bool :=
  status.map fun s => s && match t with
    | .housing => mainJob && housingService ≥ 36
    | .grant => participates && recognised
    | .endowment => fund

theorem revised_iff (f : Research) :
    researcher true f = some true ↔
    f.care ≤ f.service ∧ f.ageMonths < 540 ∧ f.service ≤ f.care + 120 ∧
    f.active = true ∧ f.obtains = true ∧ f.implements = true := by
  simp only [researcher, ↓reduceIte]
  split
  · simp; omega
  · simp only [Option.some.injEq, Bool.and_eq_true, decide_eq_true_eq]
    have e : f.service - f.care ≤ 120 ↔ f.service ≤ f.care + 120 := by omega
    simp only [e, and_assoc]
    grind

theorem changes_both_ways :
    let older : Research := ⟨528,120,0,true,true,true,true⟩
    let longer : Research := ⟨480,121,0,true,true,true,true⟩
    onDay ⟨2026,8,24⟩ older = some false ∧ onDay scienceDay older = some true ∧
    onDay ⟨2026,8,24⟩ longer = some true ∧ onDay scienceDay longer = some false ∧
    onDay scienceDay {longer with care := 1} = some true ∧
    onDay scienceDay {longer with care := 122} = none := by decide +kernel

theorem housing_floor (s : Option Bool) (n : Nat) (a b c d : Bool)
    (h : track .housing s a n b c d = some true) : n ≥ 36 := by
  cases s <;> simp [track] at h
  exact h.2.2

end KzLaw.AgeCases
