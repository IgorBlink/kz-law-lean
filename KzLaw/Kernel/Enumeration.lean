import KzLaw.Kernel.Exceptions

/-! One local consequence of a numbered item under the scope of its lead.
A role is a candidate interpretation. Confirmation is specific to the source
and operator. Silence on another alternative cannot negate a conclusion. -/
namespace KzLaw.Enumeration
open Exceptions

inductive Role where
  | definition | exception | forbidden | outside | mandatory | permitted | power
  | grounds | qualification | purpose | content | method | member | activity
  deriving Repr, BEq, DecidableEq

structure Entry where
  act : String
  article : String
  parent : String
  slot : Option Nat
  item : String
  idx : Nat
  key : Nat
  start : Nat
  stop : Nat
  role : Role
  lhs : Nat
  rhs : Nat
  deriving Repr

def bound (e : Entry) (a : Art) : Bool :=
  e.act == a.act && e.article == a.num && e.key != 0 && e.lhs != 0 && e.rhs != 0 &&
  decide (0 < e.start ∧ e.start < e.stop) &&
  (Loc.mk a e.parent e.slot).inForce && (Loc.mk a e.item (some e.idx)).inForce &&
  (e.slot.all fun j => j < e.idx)

def aligned : List Entry → List Art → Bool
  | [], [] => true
  | e :: es, a :: as => bound e a && aligned es as
  | _, _ => false

theorem located (es : List Entry) (xs : List Art) (h : aligned es xs = true)
    (i : Nat) (e : Entry) (r : es[i]? = some e) :
    ∃ a, xs[i]? = some a ∧ bound e a = true := by
  induction es generalizing xs i with
  | nil => simp at r
  | cons b bs ih =>
    cases xs with
    | nil => contradiction
    | cons a as =>
      simp only [aligned, Bool.and_eq_true] at h
      cases i with
      | zero => simp at r; subst b; exact ⟨a,rfl,h.1⟩
      | succ i => exact ih _ h.2 i r

theorem both_live (e : Entry) (a : Art) (h : bound e a = true) :
    (Loc.mk a e.parent e.slot).inForce = true ∧
    (Loc.mk a e.item (some e.idx)).inForce = true := by
  simp only [bound, Bool.and_eq_true] at h
  exact ⟨h.1.1.2,h.1.2⟩

inductive Effect where
  | term | blocked | breach | excluded | omission | licensed | competence
  | ground | modifier | aim | field | means | included | function
  deriving Repr, BEq, DecidableEq

def effect : Role → Effect
  | .definition => .term
  | .exception => .blocked
  | .forbidden => .breach
  | .outside => .excluded
  | .mandatory => .omission
  | .permitted => .licensed
  | .power => .competence
  | .grounds => .ground
  | .qualification => .modifier
  | .purpose => .aim
  | .content => .field
  | .method => .means
  | .member => .included
  | .activity => .function

/-- Partial evidence for the whole stated limb, including qualifications.
Only a confirmed duty uses failure to perform. An exception defeats one
basis, without granting a positive entitlement. -/
def test (r : Role) (scope limb : Evidence) : Evidence :=
  scope.meet (if r = .mandatory then limb.flip else limb)

structure Review where
  key : Nat
  role : Role
  lhs : Nat
  rhs : Nat
  confirmed : Bool
  deriving Repr

def run (e : Entry) (q : Review) (scope limb : Evidence) : Option (Effect × Evidence) :=
  if q.confirmed && q.key == e.key && decide (q.role = e.role) && q.lhs == e.lhs && q.rhs == e.rhs
  then some (effect e.role, test e.role scope limb)
  else none

theorem requires_review (e : Entry) (q : Review) (s x : Evidence) (y : Effect × Evidence)
    (h : run e q s x = some y) :
    q.confirmed = true ∧ q.key = e.key ∧ q.role = e.role ∧ q.lhs = e.lhs ∧ q.rhs = e.rhs ∧
    y = (effect e.role, test e.role s x) := by
  simp only [run] at h
  split at h
  · rename_i ok
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at ok
    exact ⟨ok.1.1.1.1,ok.1.1.1.2,ok.1.1.2,ok.1.2,ok.2,(Option.some.inj h).symm⟩
  · contradiction

theorem omission_iff (s x : Evidence) :
    test .mandatory s x = established ↔ s = established ∧ x = rejected := by
  cases s; cases x
  simp [test,Evidence.flip,Evidence.meet,established,rejected,and_assoc,and_left_comm,and_comm]

theorem ordinary (r : Role) (s x : Evidence) (h : r ≠ .mandatory) :
    test r s x = established ↔ s = established ∧ x = established := by
  simp [test,h,meet_clear]

theorem unknown_never_suffices (r : Role) (s : Evidence) :
    test r s unknown ≠ established := by
  by_cases h : r = .mandatory
  · subst r; simp [omission_iff,unknown,rejected]
  · rw [Ne,ordinary r s unknown h]; simp [unknown,established]

/-- Combine confirmed predicates for the SAME branch. The caller verifies
the reading and supplies every other premise. An open list has an unknown
tail even after all the extracted candidates failed. -/
inductive Join where
  | any | all
  deriving BEq, DecidableEq, Repr

def combine (j : Join) (complete : Bool) : List Evidence → Evidence
  | [] => if complete then (if j = .any then rejected else established) else unknown
  | z :: zs =>
    let tail := combine j complete zs
    if j = .any then z.either tail else z.meet tail

theorem any_support (c : Bool) (xs : List Evidence) :
    (combine .any c xs).pos = true ↔ ∃ x ∈ xs, x.pos = true := by
  induction xs with
  | nil => cases c <;> simp [combine,rejected,unknown]
  | cons x xs ih => simp [combine,Evidence.either,ih]

theorem all_support (c : Bool) (xs : List Evidence) :
    (combine .all c xs).pos = true ↔ c = true ∧ ∀ x ∈ xs, x.pos = true := by
  induction xs with
  | nil => cases c <;> simp [combine,established,unknown]
  | cons x xs ih => simp [combine,Evidence.meet,ih,and_left_comm]

theorem any_closed_negative (c : Bool) (xs : List Evidence) :
    (combine .any c xs).neg = true ↔ c = true ∧ ∀ x ∈ xs, x.neg = true := by
  induction xs with
  | nil => cases c <;> simp [combine,rejected,unknown]
  | cons x xs ih => simp [combine,Evidence.either,ih,and_left_comm]

def surviving (scope : Evidence) (complete : Bool) (exceptions : List Evidence) :=
  scope.meet (combine .any complete exceptions).flip

theorem exception_limit (s : Evidence) (c : Bool) (xs : List Evidence) :
    (surviving s c xs).pos = true ↔ s.pos = true ∧ c = true ∧ ∀ x ∈ xs, x.neg = true := by
  simp [surviving,Evidence.meet,Evidence.flip,any_closed_negative]

end KzLaw.Enumeration
