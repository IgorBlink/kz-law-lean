import KzLaw.Kernel.Lists
import KzLaw.Kernel.Exceptions

/-! Evidence for a signed list predicate. No assumption that failure to
match an item implies the opposite legal result. The target includes the
whole lead with the particular item substituted. The caller must establish
the intended scope, edition, role and independent application of the item. -/
namespace KzLaw.ScopeList
open Lists Exceptions

inductive Kind where
  | status | member | application | subject | accounted | charged | relief
  deriving DecidableEq, Repr

structure Frame where
  parent : Loc
  line : Nat
  sha : Nat
  kind : Kind
  negative : Bool
  first : Nat
  stop : Nat
  size : Nat
  items : List Item

def Frame.child (g : Frame) (i : Item) : Loc :=
  ⟨g.parent.art, (if g.parent.path.isEmpty then "0" else g.parent.path) ++ "/" ++ i.label, some i.index⟩

def Frame.valid (g : Frame) : Bool :=
  g.parent.inForce && !g.items.isEmpty && g.sha != 0 && g.line != 0 &&
  decide (g.first < g.stop ∧ g.stop < g.size) &&
  Group.ordered ((g.parent.idx.map (· + 1)).getD 0) g.line g.items &&
  g.items.all (fun i => i.cue && !i.label.isEmpty && i.fingerprint != 0 && (g.child i).inForce)

theorem anchored (g : Frame) (i : Item) (h : g.valid = true) (m : i ∈ g.items) :
    g.parent.inForce = true ∧ (g.child i).inForce = true := by
  simp only [Frame.valid, Bool.and_eq_true] at h
  have c := List.all_eq_true.mp h.2 i m
  exact ⟨h.1.1.1.1.1.1,(Bool.and_eq_true _ _ |>.mp c).2⟩

/-- Missing evidence for one premise and a negative finding both fail to
supply a positive derivation. A dispute is reported, never resolved here. -/
inductive Finding where
  | outside | missing | disputed | supports | opposes
  deriving DecidableEq, Repr, BEq

def derive (negative : Bool) (scope item : Evidence) : Finding :=
  let e := scope.meet item
  match e.pos,e.neg with
  | true,true => .disputed
  | false,true => .outside
  | false,false => .missing
  | true,false => if negative then .opposes else .supports

def Frame.read (f : Frame) (index : Nat) (checked : Bool)
    (scope item : Evidence) : Option Finding := do
  if !checked then none else
    let _ ← f.items[index]?
    return derive f.negative scope item

theorem unchecked (f : Frame) (k : Nat) (s i : Evidence) :
    f.read k false s i = none := by simp [Frame.read]

theorem absent (f : Frame) (k : Nat) (s i : Evidence) (h : f.items[k]? = none) :
    f.read k true s i = none := by simp [Frame.read,h]

theorem supports_iff (n : Bool) (s i : Evidence) :
    derive n s i = .supports ↔ n = false ∧ s = established ∧ i = established := by
  rcases s with ⟨a,b⟩
  rcases i with ⟨c,d⟩
  cases n <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem opposes_iff (n : Bool) (s i : Evidence) :
    derive n s i = .opposes ↔ n = true ∧ s = established ∧ i = established := by
  rcases s with ⟨a,b⟩
  rcases i with ⟨c,d⟩
  cases n <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem no_default (n : Bool) (s : Evidence) :
    derive n s rejected = .outside ∧ derive n s unknown ≠ .opposes ∧
    derive n s unknown ≠ .supports := by
  rcases s with ⟨a,b⟩
  cases n <;> cases a <;> cases b <;> decide

/-- Evidence from different items can be merged only after matching their
positive target, subject, time and scope. A disputed premise still deserves
a review, kept separate from a conflict of two settled derivations. -/
def conflict (sameTarget : Bool) (a b : Finding) : Bool :=
  sameTarget && decide ((a = .supports ∧ b = .opposes) ∨ (a = .opposes ∧ b = .supports))

theorem collision (agree n m : Bool) (s i u j : Evidence) :
    conflict agree (derive n s i) (derive m u j) = true ↔
      agree = true ∧ n ≠ m ∧ s = established ∧ i = established ∧
      u = established ∧ j = established := by
  simp only [conflict,Bool.and_eq_true,decide_eq_true_eq,supports_iff,opposes_iff]
  cases n <;> cases m <;> simp [and_assoc]

end KzLaw.ScopeList
