/-! Computational model of the opening boundary of a provision.
Passing a start test alone never establishes that the provision is applicable:
suspension, repeal, amendments, scope and facts require separate evidence.
Dates in the source index are in the proleptic Gregorian calendar. -/
namespace KzLaw.Effect

structure Date where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def Date.leap (year : Nat) : Bool :=
  year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)

def Date.monthLength (year m : Nat) : Nat :=
  if m == 2 then if leap year then 29 else 28
  else if [4,6,9,11].contains m then 30 else 31

def Date.valid (d : Date) : Bool :=
  decide (1 ≤ d.year ∧ d.year ≤ 9999 ∧ 1 ≤ d.month ∧ d.month ≤ 12 ∧
    1 ≤ d.day ∧ d.day ≤ monthLength d.year d.month)

/-- Rata Die. The first day of year one is day 1. Check validity separately. -/
def Date.ordinal (d : Date) : Nat :=
  let prev := d.year - 1
  let correction := if d.month ≤ 2 then 0 else if leap d.year then 1 else 2
  365 * prev + prev / 4 - prev / 100 + prev / 400 +
    (367 * d.month - 362) / 12 - correction + d.day

inductive Trigger where
  | fixed (d : Date)
  | publication
  | afterDays (n : Nat)
  | afterMonths (n : Nat)
  | signing
  | unknown
  deriving Repr, DecidableEq

/-- All inputs independent. Neither the signing day nor the capture day can
serve as a substitute for first publication. For a month-based delay we
require a separately established last day of the period. -/
structure Evidence where
  published : Option Nat := none
  signed : Option Nat := none
  periodEnd : Nat → Option Nat := fun _ => none

def Trigger.start (e : Evidence) : Trigger → Option Nat
  | .fixed d => if d.valid then some d.ordinal else none
  | .publication => e.published
  | .afterDays n => e.published.map (fun p => p + n + 1)
  | .afterMonths n => do
    let p ← e.published
    let last ← e.periodEnd n
    if p < last then some (last + 1) else none
  | .signing => e.signed
  | .unknown => none

/-- Date bound extracted from an act's general introduction clause.
A provision-specific exception must be resolved first. -/
structure Clause where
  owner : String
  line : Nat
  trigger : Trigger
  qualified : Bool
  expected : Option Nat
  deriving Repr

def Clause.valid (c : Clause) : Bool :=
  c.owner != "" && decide (0 < c.line) &&
  c.trigger.start {} == c.expected &&
  match c.trigger with
  | .fixed d => d.valid
  | .afterDays n | .afterMonths n => decide (0 < n)
  | .unknown => false
  | _ => true

theorem fixed_only (c : Clause) (h : c.valid = true) (day : Nat)
    (hday : c.expected = some day) :
    ∃ d, c.trigger = .fixed d ∧ d.valid = true ∧ d.ordinal = day := by
  have eq : c.trigger.start {} = some day := by
    simp only [Clause.valid,Bool.and_eq_true,beq_iff_eq] at h
    exact h.1.2.trans hday
  cases q : c.trigger <;> simp [q, Trigger.start] at eq
  case fixed d =>
    exact ⟨d,rfl,eq⟩

theorem missing_publication (e : Evidence) (h : e.published = none) (n : Nat) :
    Trigger.start e .publication = none ∧
    Trigger.start e (.afterDays n) = none ∧ Trigger.start e (.afterMonths n) = none := by
  simp [Trigger.start,h]

/-- The waiting period counts full days *after* publication. -/
theorem full_days (p n d : Nat) :
    Trigger.start {published:=some p} (.afterDays n) = some d ↔ d = p + n + 1 := by
  simp [Trigger.start, eq_comm]

inductive Gate where
  | noEvidence | pending | opens | expired | invalid
  deriving Repr, DecidableEq

/-- 'opens' means only that the specified bounds pass.
An unprovided upper bound does not prove that a provision has no end. -/
def window (d : Nat) (start stop : Option Nat) : Gate :=
  match start,stop with
  | some s,some t => if t ≤ s then .invalid else
    if d < s then .pending else if d < t then .opens else .expired
  | some s,none => if d < s then .pending else .opens
  | none,some t => if d < t then .noEvidence else .expired
  | none,none => .noEvidence

theorem half_open (s t d : Nat) :
    window d (some s) (some t) = .opens ↔ s ≤ d ∧ d < t := by
  unfold window
  dsimp only
  repeat' first | split | (simp_all; try omega)

theorem guard_start (d s : Nat) (stop : Option Nat) (h : d < s) :
    window d (some s) stop ≠ .opens := by
  cases stop with
  | none => simp [window,h]
  | some t => exact fun eq => Nat.not_le.mpr h ((half_open s t d).mp eq).1

theorem guard_stop (d t : Nat) (start : Option Nat) (h : t ≤ d) :
    window d start (some t) ≠ .opens := by
  cases start with
  | none => simp [window,Nat.not_lt.mpr h]
  | some s => exact fun eq => Nat.not_lt.mpr h ((half_open s t d).mp eq).2

/-- The entire act's start date is not transferred to an arbitrary subunit
without an explicit check for exceptions. -/
def forUnit (c : Clause) (e : Evidence) (on : Nat) (checkedExceptions : Bool)
    (special : Option Trigger) : Gate :=
  if !checkedExceptions then .noEvidence else
  window on ((special.getD c.trigger).start e) none

theorem override_first (c : Clause) (e : Evidence) (d : Nat) (t : Trigger) :
    forUnit c e d true (some t) = window d (t.start e) none := rfl

end KzLaw.Effect
