import KzLaw.Kernel.Basic

/-! A local monetary expression. The caller establishes applicability and
selects a positive index. Preserve fractions of tenge without rounding. -/
namespace KzLaw.Mci

inductive Op where
  | amount | lt | le | gt | ge
  deriving DecidableEq, Repr

structure Rule where
  op : Op
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

def Rule.valid (r : Rule) : Bool := r.num > 0 && r.den > 0

def Rule.exact (r : Rule) (base : Nat) : Option (Nat × Nat) :=
  if r.valid && base > 0 then some (r.num * base, r.den) else none

def Rule.test (r : Rule) (base value : Nat) : Option Bool := do
  let (n,d) ← r.exact base
  match r.op with
  | .amount => none
  | .lt => some (value * d < n)
  | .le => some (value * d ≤ n)
  | .gt => some (n < value * d)
  | .ge => some (n ≤ value * d)

theorem zeroIndex (r : Rule) (v : Nat) : r.test 0 v = none := by
  simp [Rule.test, Rule.exact]

theorem noComparison (n d b v : Nat) :
    (Rule.mk .amount n d).test b v = none := by
  unfold Rule.test Rule.exact
  split <;> rfl

theorem complements (n d b v : Nat) :
    (Rule.mk .le n d).test b v = ((Rule.mk .gt n d).test b v).map (!·) ∧
    (Rule.mk .lt n d).test b v = ((Rule.mk .ge n d).test b v).map (!·) := by
  simp [Rule.test, Rule.exact, Rule.valid]
  split <;> simp
  constructor <;> apply Bool.eq_iff_iff.mpr <;> simp

theorem strictBoundary :
    (Rule.mk .lt 3 2).test 4325 6487 = some true ∧
    (Rule.mk .lt 3 2).test 4325 6488 = some false ∧
    (Rule.mk .gt 3 2).test 4325 6488 = some true ∧
    (Rule.mk .gt 3 2).test 4325 6487 = some false := by decide +kernel

structure Entry where
  site : Loc
  parsed : Nat
  line : Nat
  hash : Nat
  first : Nat
  stop : Nat
  rule : Rule

def Entry.valid (e : Entry) : Bool :=
  e.site.inForce && e.rule.valid && e.parsed > 0 && e.line > 0 && e.hash > 0 && e.first < e.stop

end KzLaw.Mci
