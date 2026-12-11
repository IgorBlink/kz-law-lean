import KzLaw.Kernel.Basic
import Logic.Kernel.Norm

/-! A reading of one surface phrase. Trigger, party, action, exceptions and cross-sentence
scope are NOT inferred. In particular two rows with the same modal operator do not
necessarily concern the same action. A missing value or a unit mismatch is unknown. -/
namespace KzLaw.Fragment
open Logic

inductive Unit where
  | calendarDay | workingDay | day | day24 | hour | week | month | year | person | percent | mci | tenge | time
  deriving DecidableEq, Repr

inductive Op where
  | modal (n : Norm)
  | floor (u : Unit) (k : Nat)
  | ceiling (u : Unit) (k : Nat)
  deriving Repr

structure Row where
  art : Art
  path : String
  line : Nat
  offset : Nat
  op : Op

structure Quantity where
  unit : Unit
  numerator : Nat
  denominator : Nat

inductive Answer where
  | force (n : Norm)
  | fits (b : Bool)
  deriving Repr, DecidableEq

def Op.run (o : Op) (scope : Bool) (x : Option Quantity) : Option Answer :=
  if !scope then none else
    match o, x with
    | .modal n, _ => some (.force n)
    | .floor u k, some v =>
        if v.unit = u ∧ v.denominator ≠ 0 then some (.fits (decide (k * v.denominator ≤ v.numerator))) else none
    | .ceiling u k, some v =>
        if v.unit = u ∧ v.denominator ≠ 0 then some (.fits (decide (v.numerator ≤ k * v.denominator))) else none
    | _, _ => none

theorem inactive (o : Op) (x : Option Quantity) : o.run false x = none := rfl

theorem floor_iff (u : Unit) (k n d : Nat) (hd : d ≠ 0) :
    (Op.floor u k).run true (some ⟨u,n,d⟩) = some (.fits true) ↔ k*d ≤ n := by
  simp [Op.run, hd]

theorem ceiling_iff (u : Unit) (k n d : Nat) (hd : d ≠ 0) :
    (Op.ceiling u k).run true (some ⟨u,n,d⟩) = some (.fits true) ↔ n ≤ k*d := by
  simp [Op.run, hd]

/-- Only for the same quantity in the same unit and scope. -/
theorem feasible_iff (lo hi : Nat) :
    (∃ n : Nat, lo ≤ n ∧ n ≤ hi) ↔ lo ≤ hi :=
  ⟨fun ⟨_,h,g⟩ => Nat.le_trans h g, fun h => ⟨lo, Nat.le_refl _, h⟩⟩

example : (Op.ceiling .workingDay 5).run true (some ⟨.calendarDay,3,1⟩) = none := by decide
example : (Op.floor .hour 8).run true (some ⟨.hour,15,2⟩) = some (.fits false) := by decide
example : (Op.ceiling .year 2).run true (some ⟨.year,0,0⟩) = none := by decide

def Row.valid (r : Row) : Bool := r.art.live r.path && decide (0 < r.line)
theorem source (rs : List Row) (h : rs.all Row.valid = true) (r : Row) (hr : r ∈ rs) :
    r.art.live r.path = true :=
  by
    have hv := List.all_eq_true.mp h r hr
    simp only [Row.valid, Bool.and_eq_true] at hv
    exact hv.1

end KzLaw.Fragment
