import KzLaw.Kernel.Basic

/-! A comparison or rate from a single expression. The base, its unit,
external negation, conditions and legal effect require separate evidence. -/
namespace KzLaw.Percent

inductive Op where
  | lt | le | gt | ge | rate
  deriving Repr, DecidableEq, BEq

structure Rule where
  op : Op
  n : Nat
  d : Nat
  deriving Repr, DecidableEq

structure Entry where
  site : Loc
  parsed : Nat
  line : Nat
  sha : Nat
  rule : Rule
  deriving Repr

def Entry.valid (r : Entry) : Bool :=
  r.site.inForce && decide (0 < r.parsed ∧ 0 < r.line ∧ 0 < r.sha ∧ 0 < r.rule.d)

/-- Compare part / base with n / (100*d) without rounding. A zero base
cannot support a ratio. Rates have a separate calculation. -/
def Rule.check (r : Rule) (part base : Nat) : Option Bool :=
  if base = 0 ∨ r.d = 0 then none else
  let l := part * (100 * r.d)
  let h := base * r.n
  match r.op with
  | .lt => some (decide (l < h))
  | .le => some (decide (l ≤ h))
  | .gt => some (decide (l > h))
  | .ge => some (decide (l ≥ h))
  | .rate => none

/-- Zero value of the base is meaningful for an amount. The result is
a numerator and denominator in the input unit. -/
def Rule.amount (r : Rule) (base : Nat) : Option (Nat × Nat) :=
  if r.op = .rate ∧ r.d ≠ 0 then some (base * r.n,100 * r.d) else none

theorem provenance (rows : List Entry) (h : rows.all Entry.valid = true)
    (e : Entry) (mem : e ∈ rows) :
    e.site.inForce = true ∧ 0 < e.rule.d := by
  have v := List.all_eq_true.mp h e mem
  simp only [Entry.valid, Bool.and_eq_true, decide_eq_true_eq] at v
  exact ⟨v.1,v.2.2.2.2⟩

theorem missing_base (r : Rule) (p : Nat) : r.check p 0 = none := by simp [Rule.check]

theorem positive_denominator (r : Rule) (b n d : Nat) (h : r.amount b = some (n,d)) :
    0 < d ∧ n = b*r.n ∧ d = 100*r.d := by
  unfold Rule.amount at h
  split at h
  · simp only [Option.some.injEq,Prod.mk.injEq] at h
    omega
  · contradiction

theorem complement (n d part base : Nat) (hd : d > 0) (hb : base > 0) :
    (Rule.mk .lt n d).check part base =
      ((Rule.mk .ge n d).check part base).map (!·) ∧
    (Rule.mk .gt n d).check part base =
      ((Rule.mk .le n d).check part base).map (!·) := by
  simp [Rule.check,Nat.ne_of_gt hd,Nat.ne_of_gt hb]
  constructor <;> apply Bool.eq_iff_iff.mpr <;> simp

theorem boundary (n d part base : Nat) (hd : d > 0) (hb : base > 0) :
    ((Rule.mk .gt n d).check part base ≠ (Rule.mk .ge n d).check part base) ↔
    part*(100*d) = base*n := by
  simp [Rule.check,Nat.ne_of_gt hd,Nat.ne_of_gt hb]
  omega

end KzLaw.Percent
