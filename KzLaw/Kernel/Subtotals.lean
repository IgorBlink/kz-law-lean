import Std

/-! Amounts in annex tables are in thousands of KZT.
For net lending and net financial assets, the second operand is subtracted.
A bilingual comparison has one operand. ID is the stable ordinal in
results/budget_checks.csv for this snapshot. -/
namespace KzLaw.Fiscal

structure Test where
  lhs : Int
  parts : List Int

def residual (t : Test) := t.lhs - t.parts.sum

def mismatches : List Test → Nat → List (Nat × Int)
  | [], _ => []
  | t :: ts, n =>
    if residual t == 0 then mismatches ts (n+1)
    else (n,residual t) :: mismatches ts (n+1)

theorem exact (xs : List Test) (n : Nat) :
    mismatches xs n = [] ↔ ∀ t ∈ xs, t.lhs = t.parts.sum := by
  induction xs generalizing n with
  | nil => simp [mismatches]
  | cons t ts ih =>
    by_cases h : t.lhs = t.parts.sum
    · simp [mismatches, residual, h, ih]
    · have f : t.lhs - t.parts.sum ≠ 0 := by omega
      simp [mismatches, residual, f, h]

theorem located (xs : List Test) (n i : Nat) (d : Int) :
    (i,d) ∈ mismatches xs n ↔ d ≠ 0 ∧
      ∃ j t, i = n+j ∧ xs[j]? = some t ∧ residual t = d := by
  induction xs generalizing n with
  | nil => simp [mismatches]
  | cons a xs ih =>
    have go : (i,d) ∈ mismatches (a::xs) n ↔
        (residual a ≠ 0 ∧ i = n ∧ d = residual a) ∨ (i,d) ∈ mismatches xs (n+1) := by
      by_cases h : residual a = 0 <;> simp [mismatches,h]
    rw [go,ih]
    constructor
    · rintro (⟨ne,rfl,rfl⟩|⟨ne,j,t,h,e,v⟩)
      · exact ⟨ne,0,a,rfl,rfl,rfl⟩
      · exact ⟨ne,j+1,t,by omega,by simpa using e,v⟩
    · rintro ⟨ne,(_|j),t,h,e,v⟩
      · simp at e
        subst t
        exact Or.inl ⟨by rw [v]; exact ne,by omega,v.symm⟩
      · exact Or.inr ⟨ne,j,t,by omega,by simpa using e,v⟩

/-- Given an exhaustive decomposition and all other values fixed,
the missing component has exactly one solution. -/
theorem one_term (parent known x : Int) :
    parent = known + x ↔ x = parent - known := by omega

theorem adjacent (parent others subtotal parts : Int) :
    (parent = others + subtotal ∧ subtotal = parts) ↔
      parent - others = parts ∧ subtotal = parts := by omega

end KzLaw.Fiscal

namespace KzLaw.Fiscal

/-- Conditional on the parser selecting corresponding rows with a complete
set of immediate components, try each printed amount as the unknown. -/
structure Context where
  total : Int
  siblings : List (Int × Int)
  parts : List (Int × Int)
  deriving BEq

def Context.accepts (c : Context) (x : Int) : Bool :=
  c.total == (c.siblings.map Prod.snd).sum + x &&
    (c.parts.isEmpty || x == (c.parts.map Prod.snd).sum)

theorem unique (c : Context) (x y : Int) (a : c.accepts x) (b : c.accepts y) : x = y := by
  simp only [Context.accepts, Bool.and_eq_true, beq_iff_eq] at a b
  exact Int.add_left_cancel (a.1.symm.trans b.1)

/-- Names the value which fits, not the legally controlling language. -/
inductive Fit where | rus | kaz | openCase
  deriving Repr, DecidableEq, BEq

structure Question where
  first : Int
  second : Int
  left : Option Context
  right : Option Context

def resolve (q : Question) : Fit :=
  match q.left, q.right with
  | some a, some b =>
    if a != b || q.first == q.second then .openCase
    else if a.accepts q.first then .rus
    else if a.accepts q.second then .kaz else .openCase
  | _, _ => .openCase

end KzLaw.Fiscal
