import KzLaw.Schedules
import KzLaw.Acts.K2500000214.S1
import KzLaw.Acts.K2500000214.S2

/-! K2500000214, selected numerical provisions. These computations assume the
categories, assessed values and facts supplied by the caller. They are not
assessments of liability. The extraction and legal reading need separate review. -/
namespace KzLaw.Tables
open KzLaw.Schedule KzLaw.Acts.K2500000214
set_option maxRecDepth 4096
set_option maxHeartbeats 1500000

theorem locations :
    a576.live "2" = true ∧ a576.live "3" = true ∧ a578.live "1" = true ∧
    a600.live "12" = true ∧ a600.live "12/1" = true ∧ a600.live "12/2" = true ∧
    a602.live "1" = true ∧ a603.live "2" = true ∧ a604.live "1/1" = true ∧
    a604.live "1/2" = true ∧ a615.live "3" = true ∧ a830.live "" = true := by decide +kernel

/-- All 301 adjacent comparisons, including the two distinct categories
100 and over 100. Amounts in hundredths of one tenge per hectare. -/
theorem landAudit :
    steppe.length = 101 ∧ desert.length = 101 ∧ industry.length = 102 ∧
    drops 1 steppe = [] ∧ drops 1 desert = [] ∧
    drops 0 industry = [(46, 237979, 234022)] := by decide +kernel

theorem industrialDip :
    rate 0 industry 46 = some 237979 ∧ rate 0 industry 47 = some 234022 ∧
    234022 + 3957 = (237979 : Nat) := by decide +kernel

theorem landBounds :
    rate 1 steppe 0 = none ∧ rate 1 desert 0 = none ∧
    rate 0 industry 0 = some 4825 ∧ rate 0 industry 101 = some 579000 := by decide +kernel

theorem over100 (s : Nat) (h : 100 < s) :
    rate 1 steppe s = some 101330 ∧ rate 1 desert s = some 25090 ∧
    rate 0 industry s = some 579000 := by
  have m : min s 101 = 101 := Nat.min_eq_right h
  simp only [rate, show ¬ s < 1 by omega, show ¬ s < 0 by omega,
    m]
  decide +kernel

/-- Art. 602(1), the sixteen printed rows in isolation. -/
theorem joins : chain property = true ∧ property.length = 16 ∧ assess 0 property = 0 :=
  by decide +kernel

theorem progressive {x y : Nat} (h : x ≤ y) : assess x property ≤ assess y property :=
  assess_mono h property joins.1

def limit : Nat := 450000000

/-- Art. 600(12), 602(1), 603(2), 604(1)(1). Input: assessed values in whole
tenge for a single owner, eligible properties held throughout the year and
on December 31. Output: ten-thousandths of tenge before rounding or relief. -/
def portfolio (xs : List Nat) : Nat :=
  if xs.sum ≤ limit then (xs.map (fun v => assess v property)).sum
  else 2946600 * 10000 + (xs.sum - limit) * 200

theorem threshold (xs : List Nat) (h : xs.sum = limit) :
    portfolio xs = (xs.map (fun v => assess v property)).sum := by simp [portfolio,h]

theorem aggregate (xs : List Nat) (h : limit < xs.sum) :
    portfolio xs = 2946600 * 10000 + (xs.sum - limit) * 200 := by
  simp [portfolio, Nat.not_le.mpr h]

/-- A one-tenge change. The switch in basis matters for two objects,
whereas one object follows the last marginal rate without that jump. -/
theorem twoObjects :
    portfolio [225000000,225000000] = 26432000000 ∧
    portfolio [225000000,225000001] = 29466000200 ∧
    portfolio [225000000,225000001] - portfolio [225000000,225000000] = 3034000200 ∧
    portfolio [450000001] - portfolio [450000000] = 200 := by decide +kernel

/-- Art. 604(1)(2). For a total above the limit the denominator is positive.
Keep the common denominator rather than round individual allocations. -/
def shares (xs : List Nat) := (xs.map (fun v => portfolio xs * v), xs.sum)

private theorem scale_sum (n : Nat) (xs : List Nat) :
    (xs.map (fun v => n * v)).sum = n * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem conserved (xs : List Nat) (h : limit < xs.sum) :
    0 < (shares xs).2 ∧ (shares xs).1.sum = portfolio xs * (shares xs).2 :=
  ⟨Nat.lt_of_le_of_lt (Nat.zero_le _) h, scale_sum _ _⟩

/-- Table 4 inside art. 615(3). There is no numbered paragraph 4.
Art. 830 is applied on the explicit assumption that it means this table row. -/
theorem tableReference : a615.has "4" = false ∧ a615.live "3" = true := by decide +kernel

inductive Vehicle where
  | electricM1 | ordinaryM1 | commercialOther | tractorN3
  deriving DecidableEq

def fees : Vehicle → List AgeBand
  | .electricM1 => electric
  | .ordinaryM1 => ordinary
  | .commercialOther => commercial
  | .tractorN3 => tractor

theorem continuousAges (v : Vehicle) : validAges 0 (fees v) = true := by
  cases v <;> decide +kernel

/-- Age is supplied counting the year of manufacture. The reading of
"до" is strict. A fee in hundredths of MCI, suspension, and a missing rate
are distinct. This only concerns the selected initial registration charge. -/
inductive Charge where
  | rate (amount : Nat)
  | suspended
  | missing
  deriving DecidableEq

def initialCharge (v : Vehicle) (age year : Nat) (permit : Bool) : Charge :=
  if v = .tractorN3 ∧ age < 7 ∧ year < 2028 ∧ permit = true then .suspended
  else match (fees v).find? (fun b => b.contains age) with
    | some row => .rate row.fee
    | none => .missing

theorem suspension_iff (v : Vehicle) (age year : Nat) (permit : Bool) :
    initialCharge v age year permit = .suspended ↔
      v = .tractorN3 ∧ age < 7 ∧ year < 2028 ∧ permit = true := by
  unfold initialCharge
  split
  · simp_all
  · split <;> simp_all

theorem crossing :
    initialCharge .tractorN3 6 2027 true = .suspended ∧
    initialCharge .tractorN3 6 2027 false = .rate 35000 ∧
    initialCharge .tractorN3 6 2028 true = .rate 35000 ∧
    initialCharge .tractorN3 7 2027 true = .rate 250000 ∧
    initialCharge .commercialOther 6 2027 true = .rate 250000 := by decide +kernel

end KzLaw.Tables
