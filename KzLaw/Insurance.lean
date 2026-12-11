import KzLaw.Bilingual
import KzLaw.Acts.Z030000444_.S0

/-! Z030000444_, carrier liability insurance. Art. 12(3–4) versus 16(3).
The tables use different inputs (elapsed time versus term). Equality of the
rates does not identify the two legal operations. This is a sensitivity
analysis for an exact whole-month boundary, without calendar conventions. -/
namespace KzLaw.Insurance
open KzLaw.Bilingual KzLaw.Acts.Z030000444_

theorem locations :
    a12.live "3" = true ∧ a12.live "4" = true ∧ a16.live "3" = true := by decide +kernel

/-- Input is the one-based printed band selected after interpreting dates.
Band 12 is the last open-ended row. No extrapolation to missing rows. -/
def shortTerm (rail shorterThanYear : Bool) (band : Nat) : Option Nat :=
  if rail || !shorterThanYear || band == 0 then none else shortTermRu[band-1]?

/-- Maximum modelled retention before rounding. The first branch uses the
paid premium and days including the day of application. The second uses
the annual premium and the elapsed-time band. Invalid inputs give no value. -/
def retention (sameInsurerNewContract : Bool) (paid annual elapsed days band : Nat) :
    Option (Nat × Nat) :=
  if sameInsurerNewContract then
    if 0 < elapsed ∧ elapsed ≤ days then some (paid * elapsed, days) else none
  else if band == 0 then none
  else retainedRu[band-1]?.map (fun r => (annual * r, 100))

theorem bounded (paid annual elapsed days band n d : Nat)
    (h : retention true paid annual elapsed days band = some (n,d)) :
    0 < d ∧ n ≤ paid * d := by
  simp only [retention, ↓reduceIte] at h
  split at h
  · rename_i hh
    cases h
    exact ⟨Nat.lt_of_lt_of_le hh.1 hh.2, Nat.mul_le_mul_left _ hh.2⟩
  · contradiction

/-- The first eleven rows explicitly include their upper endpoint.
In rows 2–11 "от" is tested inclusively or exclusively. Row 12 says "свыше". -/
def onBoundary (inclusive : Bool) (months : Nat) : List Nat :=
  ((List.range 12).map (· + 1)).filter fun k =>
    if k == 12 then decide (11 < months)
    else decide (months ≤ k) &&
      (k == 1 || if inclusive then decide (k-1 ≤ months) else decide (k-1 < months))

theorem tenOverlaps :
    ((List.range 11).map (· + 1) |>.filter fun m => (onBoundary true m).length > 1) =
       [1,2,3,4,5,6,7,8,9,10] ∧
    ((List.range 11).map (· + 1)).all (fun m => onBoundary false m == [m]) = true := by
  decide +kernel

theorem monthOne :
    onBoundary true 1 = [1,2] ∧ onBoundary false 1 = [1] ∧
    shortTerm false true 1 = some 20 ∧ shortTerm false true 2 = some 30 ∧
    shortTerm true true 1 = none ∧ shortTerm false false 1 = none ∧
    retention true 2000 10000 15 30 1 = some (30000,30) ∧
    retention false 2000 10000 15 30 1 = some (200000,100) := by decide +kernel

end KzLaw.Insurance
