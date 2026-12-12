import KzLaw.Kernel.Basic
import KzLaw.Kernel.Effect

/-! Ordered payments. Each input is a separately established amount in
the same smallest unit. This model does not assess or create a debt. -/
namespace KzLaw.Priority
open KzLaw.Effect

def pay : Nat → List Nat → List Nat
  | _, [] => []
  | cash, x :: xs => min cash x :: pay (cash - x) xs

theorem length (cash : Nat) (xs : List Nat) : (pay cash xs).length = xs.length := by
  induction xs generalizing cash with
  | nil => rfl
  | cons x xs ih => simp [pay, ih]

theorem total (cash : Nat) (xs : List Nat) : (pay cash xs).sum = min cash xs.sum := by
  induction xs generalizing cash with
  | nil => simp [pay]
  | cons x xs ih =>
    simp only [pay, List.sum_cons, ih]
    omega

/-- Every initial segment receives as much as possible before a later
category gets anything. Includes zero amounts and a surplus. -/
theorem priority (cash k : Nat) (xs : List Nat) :
    ((pay cash xs).take k).sum = min cash (xs.take k).sum := by
  induction xs generalizing cash k with
  | nil => simp [pay]
  | cons x xs ih =>
    cases k with
    | zero => simp
    | succ k =>
      simp only [pay, List.take_succ_cons, List.sum_cons, ih]
      omega

theorem conserve (cash : Nat) (xs : List Nat) :
    (pay cash xs).sum + (cash - xs.sum) = cash := by
  rw [total]
  omega

theorem no_overpayment (cash : Nat) (xs : List Nat) :
    ∀ i : Nat, (pay cash xs)[i]?.getD 0 ≤ xs[i]?.getD 0 := by
  induction xs generalizing cash with
  | nil => simp [pay]
  | cons x xs ih =>
    intro i
    cases i with
    | zero => exact Nat.min_le_right cash x
    | succ i => simpa only [pay, List.getElem?_cons_succ] using ih (cash-x) i

/-- After common arrears, compare giving the penalty priority to
putting current principal and interest first. -/
def difference (cash past penalty current : Nat) : Nat :=
  min (cash-past) penalty - min (cash-past-current) penalty

theorem difference_in_pay (cash p i late a b : Nat) (tail₁ tail₂ : List Nat) :
    (pay cash (p :: i :: late :: a :: b :: tail₁))[2]?.getD 0 -
    (pay cash (p :: i :: a :: b :: late :: tail₂))[4]?.getD 0 =
    difference cash (p+i) late (a+b) := by
  simp [pay, difference, Nat.sub_sub, Nat.add_assoc]

theorem shift_iff (cash past penalty current : Nat) :
    0 < difference cash past penalty current ↔
    0 < penalty ∧ 0 < current ∧ past < cash ∧ cash < past + penalty + current := by
  unfold difference
  omega

theorem shift_equal (cash past penalty current : Nat) :
    difference cash past penalty current =
      min (cash-past) current - min (cash-past-penalty) current := by
  unfold difference
  omega

theorem common_tail (cash past penalty principal interest : Nat) (tail : List Nat) :
    (pay cash (past :: penalty :: principal :: interest :: tail)).drop 4 =
    (pay cash (past :: principal :: interest :: penalty :: tail)).drop 4 := by
  simp only [pay, List.drop_succ_cons, List.drop_zero]
  congr 1
  omega

inductive Bucket where
  | overduePrincipal | overdueInterest | penalty | principal | interest
  | overdueFees | fees | costs | tax | lateCharge | fine | customs
  deriving Inhabited, DecidableEq, Repr

inductive Rule where
  | oldBank | oldLate | oldMortgage | newBank | micro | taxDebt | customsDebt
  deriving Inhabited, DecidableEq, Repr

open Bucket Rule

def order : Rule → List Bucket
  | oldBank | newBank => [overduePrincipal,overdueInterest,penalty,principal,interest,overdueFees,costs]
  | oldLate => [overduePrincipal,overdueInterest,principal,interest,penalty,fees,costs]
  | oldMortgage => [overdueInterest,overdueFees,penalty,interest,fees,costs,overduePrincipal,principal]
  | micro => [overduePrincipal,overdueInterest,penalty,principal,interest,costs]
  | taxDebt => [tax,lateCharge,fine]
  | customsDebt => [customs,lateCharge]

def allocate (r : Rule) (cash : Nat) (amount : Bucket → Nat) : List (Bucket × Nat) :=
  let xs := order r
  xs.zip (pay cash (xs.map amount))

/-- The insufficient-payment premise is strict. The mortgage rule is
a separate comparison. No counterpart is inferred for other instruments. -/
def shortfall (r : Rule) (cash : Nat) (amount : Bucket → Nat)
    (individual pawnshop : Bool) : Bool :=
  match r with
  | taxDebt | customsDebt => false
  | _ => individual && !(r == micro && pawnshop) && decide (cash < ((order r).map amount).sum)

/-- A count of elapsed consecutive calendar days, with day 91 the first
day after ninety. Dates and the fact of non-payment are supplied. -/
def oldOrdinary (day : Nat) : Rule := if 90 < day then oldLate else oldBank

/-- Only the cutoffs on demanding listed charges accrued after a threshold,
for an individual non-business borrower. Never an erasure of accrued debt. -/
def afterCutoff (mortgage : Bool) (dayAccrued : Nat) : Bool :=
  decide ((if mortgage then 180 else 90) < dayAccrued)

/-- General commencement and two delayed repeals in Article 135. -/
inductive EndDate where
  | march | july | january | mixed | excluded
  deriving DecidableEq, Inhabited, Repr

def marchDay : Date := ⟨2026,3,19⟩
def julyDay : Date := ⟨2026,7,1⟩
def januaryDay : Date := ⟨2027,1,1⟩

def stop : EndDate → Option Nat
  | .march => some marchDay.ordinal
  | .july => some julyDay.ordinal
  | .january => some januaryDay.ordinal
  | _ => none

def reached (tag : EndDate) (d : Date) : Option Bool := do
  let n ← stop tag
  if d.valid then some (decide (n ≤ d.ordinal)) else none

/-- Earlier contracts and later legal relations are separate facts.
An event on the commencement day under a prior contract is left open
when the time of the event is unknown. -/
inductive Regime where
  | earlier | newLaw | uncertain | invalid
  deriving DecidableEq, Inhabited, Repr

def regime (contract relation : Date) : Regime :=
  if !contract.valid || !relation.valid || relation.ordinal < contract.ordinal then .invalid
  else if marchDay.ordinal ≤ contract.ordinal then .newLaw
  else if relation.ordinal < marchDay.ordinal then .earlier
  else if marchDay.ordinal < relation.ordinal then .newLaw else .uncertain

end KzLaw.Priority

namespace KzLaw.Priority
open EndDate

/-- Article 135(6). Whole chapters 6-1, 7-2 and 8 in the pinned old law.
A mixed parent needs a more precise address. Repeal leaves questions
of earlier legal relations to the separate Article 135(5) test. -/
def julyWhole : List String :=
  ["17-2","31-1","48-1","59-1","59-2","59-3","61-6","61-7","61-8","61-9",
   "61-10","61-11","61-12","61-13","62","63","64","65","66","67","67-1"]

def classify (article path : String) : EndDate :=
  if ["40-1","40-2","40-3","40-4"].contains article then january
  else if julyWhole.contains article then july
  else if article == "16" then
    if ["","2"].contains path then mixed
    else if ["2/1","2/1-1","3"].contains path then july else march
  else if article == "16-3" then
    if path == "" then mixed
    else if ["2","2/1","2/2","3"].contains path then july else march
  else if article == "17" then
    if path == "" then mixed
    else if ["2","4","4/1","4/2"].contains path then july else march
  else if article == "50" then
    if ["","4"].contains path then mixed
    else if path == "4/6" then july else if path == "7-2" then january else march
  else march

def label (a : Art) (p : String) (s : Status) : EndDate :=
  if a.status == .inForce && s == .inForce then classify a.num p else excluded

def labels (a : Art) : List EndDate :=
  a.subs.map fun (path,s) => label a path s

def digit : EndDate → Nat
  | march => 1
  | july => 2
  | january => 3
  | mixed => 4
  | excluded => 5

def encode : List EndDate → Nat
  | [] => 0
  | x :: xs => digit x + 8 * encode xs

theorem digit_bound (x : EndDate) : 0 < digit x ∧ digit x < 8 := by
  cases x <;> decide

theorem encode_injective (xs ys : List EndDate) (h : encode xs = encode ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys =>
      have := digit_bound y
      simp only [encode] at h
      omega
  | cons x xs ih =>
    have hx := digit_bound x
    cases ys with
    | nil =>
      simp only [encode] at h
      omega
    | cons y ys =>
      have hy := digit_bound y
      simp only [encode] at h
      have eq : digit x = digit y := by omega
      have eq' : x = y := by cases x <;> cases y <;> simp_all [digit]
      have tail := ih ys (by omega)
      rw [eq',tail]

def record (a : Art) : String × EndDate × Nat :=
  (a.num, label a "" a.status, encode (labels a))

end KzLaw.Priority
