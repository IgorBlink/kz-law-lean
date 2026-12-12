import KzLaw.Kernel.Effect

/-! Compare two independently parsed paragraph sets at the same address.
Empty lists represent unknown coverage, never the empty legal scope. -/
namespace KzLaw.Paragraph
open KzLaw.Effect

structure Site where
  owner : String
  point : Nat
  sub : Nat
  deriving DecidableEq, Repr

structure Row where
  line : Nat
  trigger : Trigger
  parts : List Nat
  deriving DecidableEq, Repr

def common (xs ys : List Nat) := xs.filter (fun x => ys.contains x)
def overlap (a b : Row) : Option (List Nat) :=
  if a.parts.isEmpty || b.parts.isEmpty then none
  else some (common a.parts b.parts)

theorem common_iff (a b : List Nat) (n : Nat) :
    n ∈ common a b ↔ n ∈ a ∧ n ∈ b := by simp [common]

theorem safe (a b : Row) (h : overlap a b = some []) (n : Nat) :
    ¬(n ∈ a.parts ∧ n ∈ b.parts) := by
  unfold overlap at h
  split at h
  · contradiction
  · have h' := Option.some.inj h
    rw [← common_iff,h']
    simp

structure Pair where
  site : Site
  left : Row
  right : Row
  expected : Option (List Nat)

def Pair.valid (p : Pair) : Bool :=
  p.site.owner != "" && p.site.point != 0 && p.left.line != 0 &&
  decide (p.left.line < p.right.line) &&
  decide (p.left.trigger ≠ p.right.trigger) &&
  decide (overlap p.left p.right = p.expected)

def Pair.classify (p : Pair) : Nat :=
  match overlap p.left p.right with
  | none => 0
  | some [] => 1
  | some (_ :: _) => 2

end KzLaw.Paragraph
