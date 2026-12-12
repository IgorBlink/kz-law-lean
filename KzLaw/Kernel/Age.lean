import KzLaw.Kernel.Basic

/-! Numerical age conditions under a completed-age convention. A person,
event date, applicability and outer qualifications remain separate. -/
namespace KzLaw.Age

inductive Op where
  | below | atLeast | range | through | older | inclusive
  deriving Repr, DecidableEq

structure Rule where
  op : Op
  low : Nat
  months : Nat
  deriving Repr, DecidableEq

def Rule.valid (r : Rule) : Bool :=
  decide (0 < r.months ∧ r.months ≤ 1200 ∧ r.low < r.months) &&
  match r.op with
  | .range | .through => r.low > 0 && r.months % 12 == 0
  | .older | .inclusive => r.low == 0 && r.months % 12 == 0
  | _ => r.low == 0

/-- Only an unqualified range has an adjustable upper endpoint.
"Through age n" includes the whole completed year n. -/
def Rule.test (r : Rule) (age : Nat) (closed : Bool) : Bool :=
  match r.op with
  | .below => age < r.months
  | .atLeast => r.months ≤ age
  | .older => r.months + 12 ≤ age
  | .inclusive => age < r.months + 12
  | .through => r.low ≤ age && age < r.months + 12
  | .range => r.low ≤ age && age < r.months + (if closed then 12 else 0)

def Rule.answer (r : Rule) (age : Option Nat) : Option Bool := do
  let x ← age
  if !r.valid || r.test x false != r.test x true then none else some (r.test x false)

theorem sensitive (lo hi a : Nat) (h : lo < hi) :
    (Rule.mk .range lo hi).test a false ≠ (Rule.mk .range lo hi).test a true ↔
    hi ≤ a ∧ a < hi + 12 := by
  unfold Rule.test
  rw [Ne, Bool.eq_iff_iff]
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.false_eq_true, ↓reduceIte]
  omega

theorem complementary (n age : Nat) (b : Bool) :
    (Rule.mk .below 0 n).test age b = !((Rule.mk .atLeast 0 n).test age b) := by
  rw [Bool.eq_iff_iff]
  simp [Rule.test]

theorem definite (r : Rule) (age : Nat) (result : Bool)
    (h : r.answer (some age) = some result) :
    r.valid = true ∧ r.test age false = result ∧ r.test age true = result := by
  simp [Rule.answer] at h
  grind

theorem missing (r : Rule) : r.answer none = none := rfl

theorem endpoints :
    (Rule.mk .range 210 312).answer (some 209) = some false ∧
    (Rule.mk .range 210 312).answer (some 210) = some true ∧
    (Rule.mk .range 210 312).answer (some 312) = none ∧
    (Rule.mk .range 210 312).answer (some 324) = some false ∧
    (Rule.mk .through 210 312).answer (some 323) = some true := by decide +kernel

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

end KzLaw.Age
