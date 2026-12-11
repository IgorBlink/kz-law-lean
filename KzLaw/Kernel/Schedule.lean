/-! Exact arithmetic for the selected schedules. No rounding is applied. -/
namespace KzLaw.Schedule

/-- Starting score, table with one final row for all scores above 100. -/
def rate (start : Nat) (table : List Nat) (score : Nat) : Option Nat :=
  if score < start then none else table[min score 101 - start]?

/-- All adjacent pairs that fail *strict* growth. Includes ties. -/
def drops (score : Nat) : List Nat → List (Nat × Nat × Nat)
  | a :: b :: tail =>
    let rest := drops (score+1) (b :: tail)
    if a < b then rest else (score,a,b) :: rest
  | _ => []

/-- A band is open on the left (zero also admitted for the first row)
and closed on the right. The base is in tenge and slope in basis points. -/
structure Band where
  lo : Nat
  hi : Option Nat
  base : Nat
  slope : Nat

def Band.tax (b : Band) (v : Nat) := b.base * 10000 + (v - b.lo) * b.slope

/-- Audit the whole schedule, including *both* printed endpoints,
agreement of the amounts at each join and order of the marginal rates. -/
def chain : List Band → Bool
  | [] => false
  | [b] => b.hi.isNone
  | a :: b :: tail =>
    a.hi == some b.lo && decide (a.lo < b.lo) && a.tax b.lo == b.tax b.lo &&
    decide (a.slope ≤ b.slope) && chain (b :: tail)

/-- Select the first row whose upper endpoint includes v. -/
def assess (v : Nat) : List Band → Nat
  | [] => 0
  | b :: tail => match b.hi with
    | none => b.tax v
    | some top => if v ≤ top then b.tax v else assess v tail

theorem band_mono (b : Band) {x y : Nat} (h : x ≤ y) : b.tax x ≤ b.tax y :=
  Nat.add_le_add_left (Nat.mul_le_mul_right _ (Nat.sub_le_sub_right h _)) _

theorem at_start (b : Band) (tail : List Band) (h : chain (b :: tail) = true) :
    assess b.lo (b :: tail) = b.tax b.lo := by
  cases tail with
  | nil =>
    simp only [chain, Option.isNone_iff_eq_none] at h
    simp [assess,h]
  | cons c rest =>
    simp only [chain, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
    simp [assess,h.1.1.1.1, Nat.le_of_lt h.1.1.1.2]

/-- Continuity at the joins is sufficient for monotonicity when slopes are natural. -/
theorem assess_mono {x y : Nat} (le : x ≤ y) (bs : List Band)
    (h : chain bs = true) : assess x bs ≤ assess y bs := by
  induction bs generalizing x y with
  | nil => exact Nat.le_refl _
  | cons a tail ih =>
    cases tail with
    | nil =>
      simp only [chain, Option.isNone_iff_eq_none] at h
      simpa [assess,h] using band_mono a le
    | cons b rest =>
      simp only [chain, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
      rw [assess.eq_2, assess.eq_2 y, h.1.1.1.1]
      dsimp only
      by_cases hx : x ≤ b.lo
      · by_cases hy : y ≤ b.lo
        · simpa only [ite_eq_left hx,ite_eq_left hy] using band_mono a le
        · rw [ite_eq_left hx,ite_eq_right hy]
          have m := ih (Nat.le_of_not_ge hy) h.2
          rw [at_start b rest h.2, ← h.1.1.2] at m
          exact Nat.le_trans (band_mono a hx) m
      · have hy : ¬ y ≤ b.lo := fun u => hx (Nat.le_trans le u)
        rw [ite_eq_right hx,ite_eq_right hy]
        exact ih le h.2

structure AgeBand where
  lo : Nat
  stop : Option Nat
  fee : Nat

def AgeBand.contains (b : AgeBand) (age : Nat) : Bool :=
  decide (b.lo ≤ age) && b.stop.all (fun n => decide (age < n))

def validAges (start : Nat) : List AgeBand → Bool
  | [] => false
  | b :: bs => b.lo == start && match b.stop with
    | none => bs.isEmpty
    | some n => decide (start < n) && validAges n bs

end KzLaw.Schedule
