import KzLaw.Kernel.Effect
import KzLaw.Kernel.Lists

/-! Anchored temporal predicates. Distances are supplied in the named unit.
A duration, a notice period and a deadline have different types of evidence.
Evaluation determines a time test only. -/
namespace KzLaw.Deadlines
open Lists Lists.Fact Effect

inductive Scale where
  | work | calendar | days | daily | hours | weeks | months | years
  deriving DecidableEq, Repr

inductive Relation where
  | upper | lower | length | noticeMin | noticeMax
  deriving DecidableEq, Repr

inductive Anchor where
  | fromDay | fromDate | fromMoment | after | next | prior
  deriving DecidableEq, Repr

structure Spec where
  scale : Scale
  count : Nat
  relation : Relation
  anchor : Anchor
  deriving DecidableEq, Repr

inductive Measure where
  | elapsed | duration | advance
  deriving DecidableEq, Repr

def Relation.measure : Relation → Measure
  | .length => .duration
  | .noticeMin | .noticeMax => .advance
  | .upper | .lower => .elapsed

def Relation.holds (r : Relation) (n v : Nat) : Bool :=
  match r with
  | .upper | .noticeMax => v ≤ n
  | .lower | .noticeMin => n ≤ v
  | .length => v == n

def Spec.read (s : Spec) (u : Scale) (m : Measure) (v : Option Nat) : Fact :=
  if s.scale != u || s.relation.measure != m then missing else
  match v with
  | none => missing
  | some x => if s.relation.holds s.count x then yes else no

theorem wrong_unit (s : Spec) (u : Scale) (m : Measure) (v : Option Nat) (h : s.scale ≠ u) :
    s.read u m v = missing := by simp [Spec.read,h]

theorem wrong_measure (s : Spec) (m : Measure) (v : Option Nat) (h : s.relation.measure ≠ m) :
    s.read s.scale m v = missing := by simp [Spec.read,h]

theorem answer (s : Spec) (x : Nat) :
    s.read s.scale s.relation.measure (some x) = yes ↔ s.relation.holds s.count x = true := by
  simp [Spec.read]

theorem boundary (r : Relation) (n : Nat) : r.holds n n = true := by
  cases r <;> simp [Relation.holds]

theorem notice (n x : Nat) : Relation.noticeMin.holds n x = true ↔ n ≤ x := by
  simp [Relation.holds]

structure Span where
  source : Loc
  line : Nat
  sha : Nat
  length : Nat
  start : Nat
  stop : Nat
  event : Nat
  spec : Spec

def Span.valid (s : Span) : Bool :=
  s.source.inForce && s.line != 0 && s.sha != 0 &&
  decide (s.start < s.stop ∧ s.stop < s.event ∧ s.event < s.length ∧ 0 < s.spec.count) &&
  ((s.spec.anchor == .prior) == (s.spec.relation.measure == .advance))

theorem sourced (s : Span) (h : s.valid = true) :
    s.source.inForce = true ∧ 0 < s.spec.count := by
  simp only [Span.valid,Bool.and_eq_true,decide_eq_true_eq] at h
  exact ⟨h.1.1.1.1,h.1.2.2.2.2⟩

/-- An observed calendar starting with the first candidate day.
Return a zero-based offset for the (k+1)th working day, or unknown
if there is not enough calendar evidence. -/
def workOffset : List Bool → Nat → Option Nat
  | [], _ => none
  | false :: ds, k => (workOffset ds k).map Nat.succ
  | true :: _, 0 => some 0
  | true :: ds, k+1 => (workOffset ds k).map Nat.succ

def rank : List Bool → Nat → Nat
  | [], _ | _, 0 => 0
  | x::xs, n+1 => (if x then 1 else 0) + rank xs n

/-- Both soundness and completeness: exactly k working days precede
the chosen date, and the chosen date itself must be a working day. -/
theorem work_iff (ds : List Bool) (k d : Nat) :
    workOffset ds k = some d ↔ ds[d]? = some true ∧ rank ds d = k := by
  induction ds generalizing k d with
  | nil => simp [workOffset]
  | cons a ds ih =>
    cases a <;> cases k <;> cases d <;>
      simp [workOffset,rank,Option.map_eq_some_iff,ih]
    intro
    omega

theorem unique_day (ds : List Bool) (k d e : Nat)
    (hd : ds[d]? = some true ∧ rank ds d = k)
    (he : ds[e]? = some true ∧ rank ds e = k) : d = e := by
  exact Option.some.inj (((work_iff ds k d).mpr hd).symm.trans ((work_iff ds k e).mpr he))

theorem no_guess (ds : List Bool) (k : Nat)
    (h : ∀ d, ds[d]? = some true → rank ds d ≠ k) : workOffset ds k = none := by
  cases e : workOffset ds k with
  | none => rfl
  | some d =>
    have w := (work_iff _ _ _).mp e
    exact (h d w.1 w.2).elim

/-- Choose the first working date at or after the raw end. -/
def adjust (days : List Bool) (raw : Nat) :=
  (workOffset (days.drop raw) 0).map (raw + ·)

theorem never_earlier (days : List Bool) (raw d : Nat) (h : adjust days raw = some d) :
    raw ≤ d := by
  obtain ⟨x,_,hx⟩ := Option.map_eq_some_iff.mp h
  omega

/-- Adjacent end dates give the same adjusted date exactly when
the earlier one was closed, assuming the later one is resolved. -/
theorem merge (openToday : Bool) (ds : List Bool) (d : Nat)
    (h : workOffset ds 0 = some d) :
    workOffset (openToday::ds) 0 = some (d+1) ↔ openToday = false := by
  cases openToday <;> simp [workOffset,h]

/-- Move by whole months, clamping the day to the last day of the
target month. The base is the event date supplied for this convention. -/
def move (d : Date) (n : Nat) : Date :=
  let t := d.month - 1 + n
  let y := d.year + t / 12
  let m := t % 12 + 1
  ⟨y,m,min d.day (Date.monthLength y m)⟩

theorem clamp (d : Date) (n : Nat) :
    (move d n).day ≤ d.day ∧
    (move d n).day ≤ Date.monthLength (move d n).year (move d n).month := by
  simp [move]
  omega

theorem leap :
    move ⟨2024,1,31⟩ 1 = ⟨2024,2,29⟩ ∧ move ⟨2024,2,29⟩ 12 = ⟨2025,2,28⟩ ∧
    move ⟨2025,12,31⟩ 2 = ⟨2026,2,28⟩ ∧ move ⟨2099,12,31⟩ 2 = ⟨2100,2,28⟩ :=
  by decide +kernel

/-- Time-only boundary relative to day zero. Day counts use a specified
first offset. Month/year endpoints are anniversaries. Day zero is the
event date, not an inferred legal definition of that event. Dates only
for forward windows. Hours require a separate clock. -/
def Spec.endOffset (s : Spec) (base : Date) (days : List Bool) (first : Nat) : Option Nat := do
  if !base.valid || s.count == 0 || s.anchor == .prior || first > 1 ||
      ((s.anchor == .next || s.anchor == .after) && first == 0) then none else
  match s.scale with
  | .work =>
    let x ← workOffset (days.drop first) (s.count - 1)
    some (first + x)
  | .calendar | .days | .daily => some (first + (s.count - 1))
  | .weeks => some (first + (7 * s.count - 1))
  | .months | .years =>
    let target := move base (if s.scale == .years then s.count * 12 else s.count)
    if target.valid then some (target.ordinal - base.ordinal) else none
  | .hours => none

theorem advance_separate (s : Spec) (d : Date) (xs : List Bool) (i : Nat)
    (h : s.anchor = .prior) : s.endOffset d xs i = none := by simp [Spec.endOffset,h]

theorem next_not_same (s : Spec) (d : Date) (ds : List Bool)
    (h : s.anchor = .next ∨ s.anchor = .after) :
    s.endOffset d ds 0 = none := by
  rcases h with h|h <;> simp [Spec.endOffset,h]

theorem roll_adjacent (days : List Bool) (atDay n : Nat)
    (later : adjust days (atDay + 1) = some n) :
    adjust days atDay = some n ↔ days[atDay]? = some false := by
  unfold adjust at *
  have split : days.drop (atDay + 1) = (days.drop atDay).drop 1 := by
    rw [List.drop_drop]
  rw [split] at later
  have head : days[atDay]? = (days.drop atDay)[0]? := by simp
  rw [head]
  cases ds : days.drop atDay with
  | nil => simp [ds,workOffset] at later
  | cons b tail =>
    rw [ds] at later
    simp only [List.drop_succ_cons,List.drop_zero,Option.map_eq_some_iff] at later
    obtain ⟨d,hd,rfl⟩ := later
    cases b <;> simp [workOffset,hd] <;> omega

theorem example_work :
    workOffset [false,true,false,true,true] 2 = some 4 ∧
    workOffset [true,false,true] 2 = none ∧
    adjust [false,false,true] 0 = some 2 ∧ adjust [false,false,true] 1 = some 2 ∧
    adjust [false,false] 0 = none := by decide +kernel

end KzLaw.Deadlines
