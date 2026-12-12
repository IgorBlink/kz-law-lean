import KzLaw.Kernel.Effect
import KzLaw.Kernel.Basic

/-! A dated boundary has two addresses: the clause imposing it and
the provision it concerns. Bounds on a smaller span such as an unnumbered
paragraph are never applied to the enclosing numbered provision. -/
namespace KzLaw.Effect

inductive Direction where
  | start | stop
  deriving DecidableEq, Repr

structure Bound where
  provision : Loc
  source : Loc
  direction : Direction
  date : Date
  day : Nat
  qualifier : String
  deriving Repr

def Bound.valid (b : Bound) : Bool :=
  b.source.inForce && b.provision.valid &&
  b.source.art.act == b.provision.art.act && b.date.valid &&
  b.date.ordinal == b.day

def Bound.blocks (b : Bound) (on : Nat) : Bool :=
  b.qualifier == "" && match b.direction with
    | .start => decide (on < b.day)
    | .stop => decide (b.day ≤ on)

theorem span_only (b : Bound) (h : b.qualifier ≠ "") (d : Nat) :
    b.blocks d = false := by simp [Bound.blocks,h]

theorem supported (bs : List Bound) (h : bs.all Bound.valid = true)
    (b : Bound) (hm : b ∈ bs) :
    b.source.inForce = true ∧ b.provision.valid = true ∧
    b.source.art.act = b.provision.art.act ∧ b.date.ordinal = b.day := by
  have ok := List.all_eq_true.mp h b hm
  simp only [Bound.valid,Bool.and_eq_true,beq_iff_eq] at ok
  exact ⟨ok.1.1.1.1,ok.1.1.1.2,ok.1.1.2,ok.2⟩

theorem stop_exclusive (b : Bound) (q : b.qualifier = "") (k : b.direction = .stop) :
    b.blocks b.day = true := by simp [Bound.blocks,q,k]

theorem start_inclusive (b : Bound) (k : b.direction = .start) :
    b.blocks b.day = false := by simp [Bound.blocks,k]

end KzLaw.Effect
