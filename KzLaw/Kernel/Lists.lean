import KzLaw.Kernel.Basic
import Logic.Kernel.Norm

/-! Semantics of scoped runs of numbered subpoints. An item is an opaque
proposition identified by its source, not a bag of words. Each local guard
includes all prerequisites and exceptions that the reader must supply.
A right, a competence and a positive category entry never imply a duty. -/
namespace KzLaw.Lists
open Logic

inductive Kind where
  | require | forbid | permit | right | contents | competence | member
  | someOf | every | exemption
  deriving Repr, DecidableEq

structure Item where
  label : String
  index : Nat
  line : Nat
  cue : Bool
  fingerprint : Nat
  deriving Repr

structure Group where
  parent : Loc
  line : Nat
  fingerprint : Nat
  kind : Kind
  items : List Item
  deriving Repr

def Group.child (g : Group) (x : Item) : Loc :=
  let point := if g.parent.path.isEmpty then "0" else g.parent.path
  ⟨g.parent.art,point ++ "/" ++ x.label,some x.index⟩

def Group.ordered : Nat → Nat → List Item → Bool
  | _, _, [] => true
  | index, line, x :: tail =>
    decide (index ≤ x.index ∧ line < x.line) && ordered (x.index + 1) x.line tail

def Group.valid (g : Group) : Bool :=
  g.parent.inForce && !g.items.isEmpty && g.line != 0 && g.fingerprint != 0 &&
  ordered (g.parent.idx.map (· + 1) |>.getD 0) g.line g.items &&
  g.items.all (fun x => !x.label.isEmpty && x.fingerprint != 0 && (g.child x).inForce)

theorem parent_child (g : Group) (x : Item) (ok : g.valid = true) (mem : x ∈ g.items) :
    g.parent.inForce = true ∧ (g.child x).inForce = true := by
  simp only [Group.valid,Bool.and_eq_true] at ok
  have step := List.all_eq_true.mp ok.2 x mem
  exact ⟨ok.1.1.1.1.1,(Bool.and_eq_true _ _ |>.mp step).2⟩

/-- Evidence of each proposition. Missing facts are not false. -/
inductive Fact where
  | yes | no | missing
  deriving DecidableEq, Repr

open Fact

def someHold (xs : List Fact) : Fact :=
  if .yes ∈ xs then .yes
  else if xs.isEmpty || xs.contains .missing then .missing else .no

def allHold (xs : List Fact) : Fact :=
  if .no ∈ xs then .no
  else if xs.isEmpty || xs.contains .missing then .missing else .yes

theorem some_iff (xs : List Fact) : someHold xs = yes ↔ yes ∈ xs := by
  unfold someHold
  split <;> simp_all
  split <;> simp

theorem every_fails (xs : List Fact) : allHold xs = no ↔ no ∈ xs := by
  unfold allHold
  split <;> simp_all
  split <;> simp

theorem every_passes (xs : List Fact) :
    allHold xs = yes ↔ xs ≠ [] ∧ ∀ f ∈ xs, f = yes := by
  constructor
  · intro h
    unfold allHold at h
    split at h
    · contradiction
    split at h
    · contradiction
    rename_i hn hm
    simp at hm
    refine ⟨hm.1,?_⟩
    intro f hf
    cases f
    · rfl
    · exact (hn hf).elim
    · exact (hm.2 hf).elim
  · rintro ⟨ne,h⟩
    have n : no ∉ xs := fun hm => by have := h _ hm; contradiction
    have m : missing ∉ xs := fun hm => by have := h _ hm; contradiction
    simp [allHold,n,ne,m]

theorem unknowns :
    someHold [.missing,.no] = .missing ∧ allHold [.yes,.missing] = .missing ∧
    someHold [.yes,.missing] = .yes ∧ allHold [.no,.missing] = .no ∧
    someHold [] = .missing ∧ allHold [] = .missing := by decide +kernel

/-- No Boolean aggregate for independent rights or duties. A missing
or additional input must not accidentally move a fact to the next item. -/
def Group.test (g : Group) (facts : List Fact) : Fact :=
  if facts.length ≠ g.items.length then .missing else
  match g.kind with
  | .someOf => someHold facts
  | .every => allHold facts
  | _ => .missing

theorem wrong_arity (g : Group) (facts : List Fact) (h : facts.length ≠ g.items.length) :
    g.test facts = .missing := by simp [Group.test,h]

inductive Outcome where
  | outside | pending | duty | ban | breach | met | permitted | claim | authority
  | included | needField | missingField | exempt | predicate
  deriving DecidableEq, Repr

def Kind.read (kind : Kind) (guard action : Fact) : Outcome :=
  match guard with
  | .no => .outside
  | .missing => .pending
  | .yes =>
    match kind with
    | .require => match action with
      | .yes => .met | .no => .breach | .missing => .duty
    | .forbid => match action with
      | .no => .met | .yes => .breach | .missing => .ban
    | .contents => match action with
      | .yes => .met | .no => .missingField | .missing => .needField
    | .permit => .permitted
    | .right => .claim
    | .competence => .authority
    | .member => .included
    | .exemption => .exempt
    | .someOf | .every => .predicate

/-- Only addressable rows can supply a result. Excluded entries and
unknown positions never inherit a parent's force. -/
def Group.assess (g : Group) (i : Nat) (guard action : Fact) : Option Outcome :=
  (g.items.find? (fun x => x.index == i)).map (fun _ => g.kind.read guard action)

theorem no_invention (g : Group) (i : Nat) (guard action : Fact)
    (h : ∀ x ∈ g.items, x.index ≠ i) : g.assess i guard action = none := by
  simp [Group.assess,List.find?_eq_none]
  exact h

theorem breach_iff (k : Kind) (guard action : Fact) :
    k.read guard action = .breach ↔
      guard = yes ∧ ((k = .require ∧ action = no) ∨ (k = .forbid ∧ action = yes)) := by
  cases guard <;> cases k <;> cases action <;> decide +kernel

theorem inactive (k : Kind) (a : Fact) :
    k.read .missing a = .pending ∧ k.read .no a = .outside := ⟨rfl,rfl⟩

theorem permission_is_optional (action : Fact) :
    Kind.permit.read .yes action = .permitted ∧
    Kind.right.read .yes action = .claim := ⟨rfl,rfl⟩

/-- The two-input tables exported to the reader implement the same
nonempty list operations, even with missing data. -/
theorem all_step (x y : Fact) (ys : List Fact) :
    allHold (x :: y :: ys) = allHold [x,allHold (y :: ys)] := by
  cases x <;> cases y <;> by_cases a : no ∈ ys <;> by_cases b : missing ∈ ys <;>
    simp [allHold,a,b]
theorem some_step (x y : Fact) (ys : List Fact) :
    someHold (x :: y :: ys) = someHold [x,someHold (y :: ys)] := by
  cases x <;> cases y <;> by_cases a : yes ∈ ys <;> by_cases b : missing ∈ ys <;>
    simp [someHold,a,b]

theorem folded (x : Fact) (xs : List Fact) :
    allHold (x :: xs) = xs.foldl (fun p q => allHold [p,q]) x ∧
    someHold (x :: xs) = xs.foldl (fun p q => someHold [p,q]) x := by
  induction xs generalizing x with
  | nil => cases x <;> decide +kernel
  | cons y ys ih =>
    have ha : ∀ a b c : Fact, allHold [a,allHold [b,c]] = allHold [allHold [a,b],c] :=
      by intro a b c; cases a <;> cases b <;> cases c <;> decide +kernel
    have hs : ∀ a b c : Fact, someHold [a,someHold [b,c]] = someHold [someHold [a,b],c] :=
      by intro a b c; cases a <;> cases b <;> cases c <;> decide +kernel
    simp only [List.foldl_cons]
    rw [← (ih (allHold [x,y])).1,← (ih (someHold [x,y])).2]
    cases ys with
    | nil => cases x <;> cases y <;> decide +kernel
    | cons z zs =>
      rw [all_step x y,all_step y z,ha,← all_step,some_step x y,some_step y z,hs,← some_step]
      exact ⟨rfl,rfl⟩

end KzLaw.Lists
