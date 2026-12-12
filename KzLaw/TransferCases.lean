import KzLaw.TransferData

/-! Case checks on Act 238-VIII and the annual appropriations. -/
namespace KzLaw.TransferCases
open Transfer TransferData

set_option maxHeartbeats 4000000
set_option maxRecDepth 6000

/-- The five local expense schedules in Article 3, in order. -/
inductive Expense where
  | targeted | capital | development | facilitiesMinimum | ruralMinimum
  deriving DecidableEq, Repr

def annex : Expense → Nat
  | .targeted => 1 | .capital => 2 | .development => 3
  | .facilitiesMinimum => 4 | .ruralMinimum => 5

def years : Expense → List Column
  | .targeted => [a1y2026,a1y2027,a1y2028]
  | .capital => [a2y2026,a2y2027,a2y2028]
  | .development => [a3y2026,a3y2027,a3y2028]
  | .facilitiesMinimum => [a4y2026,a4y2027,a4y2028]
  | .ruralMinimum => [a5y2026,a5y2027,a5y2028]

/-- Article 4 applied at whole-year granularity, using the printed annual
columns. A year outside the schedule must not wrap back to the first. -/
def select (kind : Expense) (year : Nat) : Option Column :=
  if year < 2026 then none else (years kind)[year - 2026]?

theorem term (k : Expense) (y : Nat) :
    (select k y).isSome = true ↔ 2026 ≤ y ∧ y ≤ 2028 := by
  have h : (years k).length = 3 := by cases k <;> rfl
  unfold select
  split
  · simp; omega
  · simp [h] <;> omega

def difference (kind : Expense) (year r : Nat) (confirmed : Bool)
    (revisedTo : Option Nat) (paymentPlan : Nat) : Option Nat := do
  if annex kind < 4 then none else
    let c ← select kind year
    minimum c r confirmed revisedTo paymentPlan

theorem outside_minima (k : Expense) (h : annex k < 4) (y r p : Nat) (b : Bool) (v : Option Nat) :
    difference k y r b v p = none := by simp [difference,h]

/-- The first and eighth component groups of Annex 2 have exactly the
same rows, blanks and figures as Annexes 4 and 5. -/
def repeated (a b : Column) (ps : List Column) : Bool :=
  (ps[0]?.map (Column.matches a) == some true) &&
  (ps[7]?.map (Column.matches b) == some true)

theorem duplicated_cells :
    repeated a4y2026 a5y2026 a2y2026Parts = true ∧
    repeated a4y2027 a5y2027 a2y2027Parts = true ∧
    repeated a4y2028 a5y2028 a2y2028Parts = true := by decide +kernel

def combined (k : Expense) : Nat :=
  ((years k).filterMap Column.total).sum

theorem double_count_consequence (capital : Nat) :
    capital + combined .facilitiesMinimum + combined .ruralMinimum =
    capital + 297800531 := by
  have h : combined .facilitiesMinimum + combined .ruralMinimum = 297800531 := by decide +kernel
  rw [Nat.add_assoc,h]

theorem example_2027 :
    a2y2027.total = some 442999963 ∧
    printed [a4y2027.total,a5y2027.total] = some 140103727 ∧
    printed [a2y2027.total,a4y2027.total,a5y2027.total] = some 583103690 := by decide +kernel

theorem unlisted_in_2028 :
    flow y2026.ru 13 = .subvention 7822744 ∧ flow y2027.ru 13 = .subvention 4416154 ∧
    flow y2028.ru 13 = .neither ∧ flow y2028.kk 13 = .neither ∧
    a1y2028.rows.lookup 13 = some (some 21392029) ∧
    a4y2028.rows.lookup 13 = some none ∧ a5y2028.rows.lookup 13 = some (some 4725048) := by
  decide +kernel

theorem reversal :
    flow y2026.ru 12 = .subvention 122677187 ∧ flow y2027.ru 12 = .subvention 78578470 ∧
    flow y2028.ru 12 = .withdrawal 1248369 ∧ flow y2028.kk 12 = .withdrawal 1248369 := by
  decide +kernel

theorem historical_order :
    y2011.annual.map (fun a => a.1.downward.entries == y2011.ru.downward.entries) = some false ∧
    y2011.annual.map (fun a => a.1.downward.agrees y2011.ru.downward) = some true := by
  decide +kernel

theorem national_net :
    [y2026,y2027,y2028].map (fun y => nationalOutflow y.ru) =
      [4291620764,5278020483,5395951752] := by decide +kernel

theorem missing_and_revised :
    difference .ruralMinimum 2027 13 true none 4000000 = some 295498 ∧
    difference .ruralMinimum 2027 13 true (some 4100000) 4000000 = some 100000 ∧
    difference .ruralMinimum 2027 13 true (some 3900000) 4000000 = some 0 ∧
    difference .ruralMinimum 2026 13 true (some 4100000) 4000000 = none ∧
    difference .facilitiesMinimum 2028 13 true none 0 = none ∧
    difference .ruralMinimum 2027 13 false none 0 = none ∧
    planningYear 2026 = 2028 := by decide +kernel

end KzLaw.TransferCases
