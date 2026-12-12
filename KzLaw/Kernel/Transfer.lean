import KzLaw.Kernel.Basic

/-! All amounts are thousands of tenge. Annual and three-year publications
are compared by jurisdiction. The printed order can differ. These are
appropriation tests. Execution and actual cash movements are outside them. -/
namespace KzLaw.Transfer

abbrev Entries := List (Nat × Nat)
structure Schedule where
  total : Nat
  entries : Entries
  deriving Repr

def Schedule.valid (s : Schedule) : Bool :=
  !s.entries.isEmpty && decide (s.entries.map Prod.fst).Nodup &&
  s.entries.all (fun e => e.1 > 0 && e.1 ≤ 22) && (s.entries.map Prod.snd).sum == s.total

def Schedule.agrees (a b : Schedule) : Bool :=
  a.total == b.total && a.entries.all (fun e => b.entries.contains e) &&
  b.entries.all (fun e => a.entries.contains e)

theorem same_figure (a b : Schedule) (ok : a.agrees b = true) (r v : Nat) :
    (r,v) ∈ a.entries ↔ (r,v) ∈ b.entries := by
  simp only [Schedule.agrees, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem] at ok
  exact ⟨ok.1.2 (r,v),ok.2 (r,v)⟩

theorem accounted (s : Schedule) (h : s.valid = true) :
    (s.entries.map Prod.snd).sum = s.total := by
  simp only [Schedule.valid, Bool.and_eq_true, beq_iff_eq] at h
  exact h.2

structure Pair where
  upward : Schedule
  downward : Schedule

def Pair.valid (p : Pair) : Bool :=
  p.upward.valid && p.downward.valid &&
  p.upward.entries.all fun x => !(p.downward.entries.map Prod.fst).contains x.1

def Pair.agrees (p q : Pair) : Bool :=
  p.upward.agrees q.upward && p.downward.agrees q.downward

inductive Flow where
  | withdrawal (amount : Nat)
  | subvention (amount : Nat)
  | neither
  | both
  deriving DecidableEq, Repr

def flow (p : Pair) (region : Nat) : Flow :=
  match p.upward.entries.lookup region, p.downward.entries.lookup region with
  | some x, none => .withdrawal x
  | none, some y => .subvention y
  | none, none => .neither
  | some _, some _ => .both

theorem silent_iff (p : Pair) (r : Nat) :
    flow p r = .neither ↔ p.upward.entries.lookup r = none ∧
      p.downward.entries.lookup r = none := by
  unfold flow
  cases p.upward.entries.lookup r <;> cases p.downward.entries.lookup r <;> simp

def nationalOutflow (p : Pair) : Int :=
  (p.downward.total : Int) - p.upward.total

theorem net_from_rows (p : Pair) (h : p.valid = true) :
    nationalOutflow p =
      ((p.downward.entries.map Prod.snd).sum : Int) - (p.upward.entries.map Prod.snd).sum := by
  simp only [Pair.valid,Bool.and_eq_true] at h
  rw [accounted _ h.1.1,accounted _ h.1.2]
  rfl

/-- An annual budget is required only where the comparison has that year.
The model explicitly omits the unavailable annual 2027 and 2028 checks. -/
structure Year where
  year : Nat
  ru : Pair
  kk : Pair
  annual : Option (Pair × Pair)

def Year.valid (y : Year) : Bool :=
  y.ru.valid && y.kk.valid && y.ru.agrees y.kk &&
  match y.annual with
  | none => decide (y.year = 2027 ∨ y.year = 2028)
  | some (a,b) => decide (2005 ≤ y.year ∧ y.year ≤ 2026) && a.valid && b.valid &&
    a.agrees b && y.ru.agrees a && y.kk.agrees b

/-- A cell can be present but blank. A missing row has no cell at all. -/
abbrev Cells := List (Nat × Option Nat)
structure Column where
  total : Option Nat
  rows : Cells
  deriving Repr

def printed (xs : List (Option Nat)) : Option Nat :=
  let vs := xs.filterMap id
  if vs.isEmpty then none else some vs.sum

theorem printed_blank (n : Nat) : printed (List.replicate n none) = none := by
  have h : (List.replicate n (none : Option Nat)).filterMap id = [] := by
    induction n with
    | zero => rfl
    | succ n ih => simp [List.replicate_succ,ih]
  simp [printed,h]

theorem zero_is_explicit : printed [some 0,none] = some 0 ∧ printed [none] = none := by decide

def Column.valid (c : Column) : Bool :=
  !c.rows.isEmpty && decide (c.rows.map Prod.fst).Nodup &&
  c.rows.all (fun e => e.1 > 0 && e.1 ≤ 20) &&
  printed (c.rows.map Prod.snd) == c.total

def Column.matches (a b : Column) : Bool := a.total == b.total && a.rows == b.rows

def reconciles (headline : Column) (parts : List Column) : Bool :=
  !parts.isEmpty && printed (parts.map Column.total) == headline.total &&
  headline.rows.all (fun e =>
    printed (parts.map fun g => (g.rows.lookup e.1).join) == e.2) &&
  parts.all (fun p => p.rows.all (fun r => (headline.rows.map Prod.fst).contains r.1))

theorem region_total (h : Column) (ps : List Column) (ok : reconciles h ps = true)
    (r : Nat) (v : Option Nat) (mem : (r,v) ∈ h.rows) :
    printed (ps.map fun g => (g.rows.lookup r).join) = v := by
  simp only [reconciles,Bool.and_eq_true,List.all_eq_true,beq_iff_eq] at ok
  exact ok.1.2 (r,v) mem

/-! Budget Code 79 and 80, in the edition used for the 2026 example. -/
inductive Tier where
  | nationalRegion | regionDistrict | districtLocal
  deriving DecidableEq, Repr

inductive Instrument where
  | nationalAct | regionalDecision | districtBudget
  deriving DecidableEq, Repr

def route : Tier → Instrument
  | .nationalRegion => .nationalAct
  | .regionDistrict => .regionalDecision
  | .districtLocal => .districtBudget

def permittedRoute (t : Tier) (i : Instrument) (changesRegionalAmount : Bool) : Bool :=
  decide (i = route t ∧ (t = .districtLocal → changesRegionalAmount = false))

theorem district_limit (i : Instrument) : permittedRoute .districtLocal i true = false := by
  cases i <;> decide

def planningYear (firstYear : Nat) : Nat := firstYear + 2

theorem following_period (y : Nat) : planningYear y + 1 = y + 3 := by rfl

/-- Art. 79(3). Use the enacted minimum as adjusted during execution.
The year-end amount is the consolidated annual payments plan. The positive
difference is considered next period. No automatic cut is inferred. -/
def shortfall (adjusted yearEnd : Nat) : Nat := adjusted - yearEnd

theorem below_iff (a b : Nat) : 0 < shortfall a b ↔ b < a := by
  unfold shortfall
  omega

theorem conserved (a b : Nat) : shortfall a b + min a b = a := by
  unfold shortfall
  omega

theorem zero_at_or_above (a b : Nat) (h : a ≤ b) : shortfall a b = 0 := by
  unfold shortfall
  omega

def minimum (c : Column) (r : Nat) (scope : Bool) (approvedRevision : Option Nat)
    (plan : Nat) : Option Nat := do
  if !scope then none else
    let some original ← c.rows.lookup r | none
    return shortfall (approvedRevision.getD original) plan

theorem unchecked (c : Column) (r p : Nat) (a : Option Nat) :
    minimum c r false a p = none := by simp [minimum]

theorem missing_minimum (c : Column) (r p : Nat) (a : Option Nat)
    (h : c.rows.lookup r = some none ∨ c.rows.lookup r = none) :
    minimum c r true a p = none := by
  rcases h with h|h <;> simp [minimum,h]

theorem revised (c : Column) (r orig actual plan : Nat)
    (h : c.rows.lookup r = some (some orig)) :
    minimum c r true (some actual) plan = some (actual - plan) := by
  simp [minimum,h,shortfall]

end KzLaw.Transfer
