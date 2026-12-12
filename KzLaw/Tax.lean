import KzLaw.TaxRows
import KzLaw.Acts.K2500000214.S1
import KzLaw.Acts.K2500000214.S2

/-! The numbers describe the archived tables. Determining liability, interpreting
the two languages and choosing the applicable edition remain separate tasks. -/
namespace KzLaw.Tax
open Acts.K2500000214

theorem sources : a537.live "6/1" && a778.live "1/1" && a778.live "1/2" &&
    a800.live "" && a807.live "2/2" && a807.live "2/3" && a807.live "2/4" &&
    a807.live "2/5" && a808.live "" := by decide

/-! Article 537(6)(1). The units are different. These functions take whole
litres of pure alcohol equivalent for row 8 and of qualifying bulk wine for row 10. -/
inductive Text where | ru | kk deriving DecidableEq, Repr
inductive Product where | pureEquivalent | bulkWine deriving DecidableEq, Repr

def rate (lang : Text) (item : Product) : Nat :=
  (Input.excise[match item with | .pureEquivalent => 0 | .bulkWine => 1]!).getD
    (match lang with | .ru => 0 | .kk => 1) 0

def charge (lang : Text) (item : Product) (units : Nat) := rate lang item * units

theorem printed_rates :
    rate .ru .pureEquivalent = 2805 ∧ rate .kk .pureEquivalent = 2850 ∧
    rate .ru .bulkWine = 187 ∧ rate .kk .bulkWine = 180 := by decide

theorem pure_gap (n : Nat) :
    charge .kk .pureEquivalent n = charge .ru .pureEquivalent n + 45*n := by
  unfold charge
  rw [printed_rates.1, printed_rates.2.1]
  omega

theorem wine_gap (n : Nat) :
    charge .ru .bulkWine n = charge .kk .bulkWine n + 7*n := by
  unfold charge
  rw [printed_rates.2.2.1, printed_rates.2.2.2]
  omega

theorem different_for_positive (item : Product) (n : Nat) (h : 0 < n) :
    charge .ru item n ≠ charge .kk item n := by
  cases item
  · have := pure_gap n
    omega
  · have := wine_gap n
    omega

/-! Article 778(1), before exceptions and coefficients.
Use a first matching, inclusive upper limit, with the final Russian "above" band.
Only listed USD prices are evaluated. The duplicated Kazakh limit is retained. -/
def row (caps : List Nat) (tonnes : Nat) := caps.findIdx fun k => decide (tonnes ≤ k)

def oil26 (tonnes : Nat) := Input.old[row Input.bounds tonnes]?

def bracket (lang : Text) (tonnes : Nat) : Option Nat :=
  match lang with
  | .ru => some (row Input.bounds tonnes)
  | .kk => (List.range Input.kkUpper.length).find? fun i =>
      decide (tonnes ≤ Input.kkUpper[i]!)

def oil27 (lang : Text) (tonnes usd : Nat) : Option Nat := do
  let i ← bracket lang tonnes
  let r ← Input.matrix[i]?
  r[Input.prices.idxOf usd]?

theorem old_limits :
    oil26 10000000 = some 15 ∧ oil26 10000001 = some 18 := by decide

theorem repeated_limit : Input.kkUpper[8]? = some 10000000 ∧
    Input.kkUpper[9]? = some 10000000 ∧
    Input.matrix[8]? ≠ Input.matrix[9]? := by decide

theorem example_boundary :
    oil27 .ru 10000000 190 = some 64 ∧ oil27 .kk 10000000 190 = some 64 ∧
    oil27 .ru 10000001 190 = some 67 ∧ oil27 .kk 10000001 190 = none ∧
    oil27 .ru 10000001 195 = none := by decide

theorem kk_above (t : Nat) (h : t > 10000000) : bracket .kk t = none := by
  have ceilings : ∀ m ∈ Input.kkUpper, m ≤ 10000000 := by decide
  simp only [bracket, List.find?_eq_none]
  intro i hi
  have hidx := List.mem_range.mp hi
  have hm := ceilings _ (List.getElem_mem hidx)
  simp only [getElem!_pos Input.kkUpper i hidx, decide_eq_true_eq]
  omega

theorem above_missing (t p : Nat) (h : t > 10000000) : oil27 .kk t p = none := by
  simp [oil27, kk_above t h]

/-- All 180 horizontal comparisons, indexed from zero. -/
def turns (xs : List Nat) := (List.range (xs.length-1)).filter fun i => xs[i]! > xs[i+1]!

theorem grid_shape :
    Input.matrix.length = 10 ∧ Input.prices = (List.range 19).map (fun i => 20+10*i) ∧
    Input.matrix.all (fun v => v.length == 19) = true := by decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1200000 in
theorem final_column :
    Input.matrix.all (fun v => turns v == [17] && v[17]! == v[18]! + 1) = true := by decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1200000 in
theorem larger_volume :
    (List.range 9).all (fun i => (List.range 19).all (fun j =>
      Input.matrix[i]![j]! < Input.matrix[i+1]![j]!)) = true := by decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1200000 in
theorem common_offsets : Input.matrix =
    Input.old.map (fun r => Input.matrix[0]!.map (fun b => b + r - 5)) := by decide

/-! Articles 800, 807(2) and 808. Row seven actually cites 761(2)(2).
The evaluator explicitly selects the allocation in 807(2)(2).
N and D are nonnegative net income and deductions already computed under
the relevant rules. Level 1 uses its cap at equality by conservation. -/
theorem reference_exists : a761.live "2/2" && a807.live "2/2" := by decide

theorem printed_scale : Input.widths = [25,5,10,10,10,10] ∧
    Input.percents = [0,10,20,30,40,50,60] := by decide

/-- Inputs and output in hundredths of the monetary unit. -/
def slice (x lo hi : Nat) := min (x-lo) (hi-lo)

theorem slice_eq (x lo hi : Nat) (h : lo ≤ hi) :
    slice x lo hi + (x-hi) = x-lo := by unfold slice; omega

theorem slice_mono {x y : Nat} (h : x ≤ y) (lo hi : Nat) :
    slice x lo hi ≤ slice y lo hi := by unfold slice; omega

def allocation (n d : Nat) : List Nat :=
  let x := 100*n
  [min x (25*d), slice x (25*d) (30*d), slice x (30*d) (40*d),
   slice x (40*d) (50*d), slice x (50*d) (60*d), slice x (60*d) (70*d), x-70*d]

def base100 (n d : Nat) := 100*n-25*d

theorem conservation (n d : Nat) :
    (allocation n d).sum = 100*n ∧ (allocation n d).tail.sum = base100 n d := by
  have := slice_eq (100*n) (25*d) (30*d) (by omega)
  have := slice_eq (100*n) (30*d) (40*d) (by omega)
  have := slice_eq (100*n) (40*d) (50*d) (by omega)
  have := slice_eq (100*n) (50*d) (60*d) (by omega)
  have := slice_eq (100*n) (60*d) (70*d) (by omega)
  simp only [allocation, List.sum_cons, List.sum_nil, List.tail_cons, base100]
  omega

theorem first_forced (n d f : Nat) (h : 100*n = 25*d)
    (all : f + (allocation n d).tail.sum = 100*n) : f = 25*d := by
  rw [(conservation n d).2, base100] at all
  omega

/-- Divide by 10,000 once after summing. No intermediate rounding. -/
def levy10000 (n d : Nat) :=
  ((allocation n d).zipWith (· * ·) Input.percents).sum

theorem expanded (n d : Nat) : levy10000 n d =
    slice (100*n) (25*d) (30*d)*10 + slice (100*n) (30*d) (40*d)*20 +
    slice (100*n) (40*d) (50*d)*30 + slice (100*n) (50*d) (60*d)*40 +
    slice (100*n) (60*d) (70*d)*50 + (100*n-70*d)*60 := by
  simp only [levy10000, allocation, printed_scale.2, List.zipWith, List.sum_cons, List.sum_nil]
  omega

theorem levy_bounds (n d : Nat) :
    10 * base100 n d ≤ levy10000 n d ∧ levy10000 n d ≤ 60 * base100 n d := by
  rw [expanded, ← (conservation n d).2]
  simp only [allocation, List.tail_cons, List.sum_cons, List.sum_nil]
  omega

theorem threshold (n d : Nat) : levy10000 n d = 0 ↔ 100*n ≤ 25*d := by
  have := levy_bounds n d
  unfold base100 at *
  omega

theorem monotone (n m d : Nat) (h : n ≤ m) :
    levy10000 n d ≤ levy10000 m d := by
  rw [expanded,expanded]
  have step := slice_mono (x := 100*n) (y := 100*m) (by omega)
  have := step (25*d) (30*d)
  have := step (30*d) (40*d)
  have := step (40*d) (50*d)
  have := step (50*d) (60*d)
  have := step (60*d) (70*d)
  omega

theorem example_80 : allocation 80 100 = [2500,500,1000,1000,1000,1000,1000] ∧
    levy10000 80 100 = 205000 := by decide

end KzLaw.Tax
