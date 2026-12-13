import KzLaw.Kernel.Trigger

/-! The subject, object, relevant dates, exceptions and attribution of the
marked expression stay external. A negative conclusion concerns the named
predicate alone. A missing premise never becomes an opposite declaration. -/
namespace KzLaw.Obligation
open Exceptions

inductive Claim where
  | liability | noLiability | release | noRelease | joint | secondary
  | refund | noRefund | free | paid | self | budget | funded
  deriving DecidableEq, Repr

inductive Topic where
  | liable | discharged | reimburse | charge | joint | secondary
  | ownExpense | publicFunds | namedSource
  deriving DecidableEq, Repr

def polarity : Claim → Topic × Bool
  | .liability => (.liable,true)
  | .noLiability => (.liable,false)
  | .release => (.discharged,true)
  | .noRelease => (.discharged,false)
  | .joint => (.joint,true)
  | .secondary => (.secondary,true)
  | .refund => (.reimburse,true)
  | .noRefund => (.reimburse,false)
  | .free => (.charge,false)
  | .paid => (.charge,true)
  | .self => (.ownExpense,true)
  | .budget => (.publicFunds,true)
  | .funded => (.namedSource,true)

inductive Rule where
  | declaration (claim : Claim)
  | condition (kind : Trigger.Kind) (sign : Trigger.Sign) (form : Trigger.Form)
  deriving DecidableEq, Repr

structure Entry where
  act : String
  article : String
  path : String
  index : Option Nat
  key : Nat
  line : Nat
  first : Nat
  last : Nat
  cue : Nat
  after : Nat
  start : Nat
  stop : Nat
  op : Rule
  deriving Repr

def Entry.valid (e : Entry) : Bool :=
  e.act != "" && e.article != "" && e.index.isNone == (e.path == "") &&
  decide (0 < e.key ∧ 0 < e.line ∧ e.first ≤ e.cue ∧ e.cue < e.after ∧ e.after ≤ e.last) &&
  match e.op with
  | .condition .. => e.index.isNone && decide (e.after + 1 = e.start ∧ e.start < e.stop ∧ e.stop ≤ e.last)
  | .declaration _ => decide (e.start = 0 ∧ e.stop = 0 ∧ e.first < e.cue)

def condition (e : Entry) (key : Nat) (reviewed : Option Trigger.Reading)
    (scope : Evidence) (facts : Trigger.Facts) : Option Evidence := do
  let r ← reviewed
  match e.op with
  | .declaration _ => none
  | .condition k s f =>
    if e.valid && key == e.key && facts.kind == k && Trigger.compatible s r then
      some (Trigger.assess r scope (Trigger.qualified f facts))
    else none

def declare (e : Entry) (key : Nat) (confirmed : Bool) (scope applies : Evidence) :
    Option (Topic × Bool) :=
  match e.op with
  | .condition .. => none
  | .declaration c =>
    if e.valid && e.key == key && confirmed && decide (scope.meet applies = established)
    then some (polarity c) else none

/-- Comparison is conditional on the same relation, parties, period and
circumstances. It does not confirm that two sources conflict. -/
def opposed (same : Bool) (x y : Option (Topic × Bool)) : Bool :=
  match x,y with
  | some (a,p),some (b,q) => same && a == b && p != q
  | _,_ => false

theorem comparison (same : Bool) (a b : Topic) (p q : Bool) :
    opposed same (some (a,p)) (some (b,q)) = true ↔ same = true ∧ a = b ∧ p ≠ q := by
  simp [opposed,and_assoc]

theorem different_issues :
    opposed true (some (polarity .liability)) (some (polarity .release)) = false ∧
    opposed true (some (polarity .noRelease)) (some (polarity .noLiability)) = false ∧
    opposed true (some (polarity .budget)) (some (polarity .free)) = false ∧
    opposed true (some (polarity .joint)) (some (polarity .secondary)) = false := by decide

theorem signed :
    opposed true (some (polarity .liability)) (some (polarity .noLiability)) = true ∧
    opposed true (some (polarity .release)) (some (polarity .noRelease)) = true ∧
    opposed true (some (polarity .free)) (some (polarity .paid)) = true ∧
    opposed true (some (polarity .refund)) (some (polarity .noRefund)) = true := by decide

theorem needs_confirmation (e : Entry) (key : Nat) (s a : Evidence) :
    declare e key false s a = none := by cases h : e.op <;> simp [declare,h]

theorem supported (e : Entry) (k : Nat) (c : Bool) (s a : Evidence) (x : Topic × Bool)
    (h : declare e k c s a = some x) :
    e.valid = true ∧ e.key = k ∧ c = true ∧ s = established ∧ a = established := by
  unfold declare at h
  split at h
  · contradiction
  · split at h
    · rename_i ok
      simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,meet_clear] at ok
      exact ⟨ok.1.1.1,ok.1.1.2,ok.1.2,ok.2⟩
    · contradiction

theorem unresolved (e : Entry) (k : Nat) (c : Bool) (s : Evidence) :
    declare e k c s unknown = none ∧ declare e k c s disputed = none := by
  have hx : decide (s.meet unknown = established) = false := by
    apply decide_eq_false
    rw [meet_clear]
    simp [unknown,established]
  have hy : decide (s.meet disputed = established) = false := by
    apply decide_eq_false
    rw [meet_clear]
    simp [disputed,established]
  cases h : e.op <;> simp [declare,h,hx,hy]

theorem wrong (e : Entry) (k : Nat) (h : e.key ≠ k) (s a : Evidence) :
    declare e k true s a = none := by
  cases eq : e.op <;> simp [declare,eq,h]

theorem confirmed_condition (e : Entry) (k : Nat) (r : Trigger.Reading)
    (s : Evidence) (f : Trigger.Facts) (h : condition e k (some r) s f = some established) :
    e.valid = true ∧ k = e.key ∧ s = established := by
  simp only [condition,Option.bind_eq_bind,Option.bind_some] at h
  split at h
  · contradiction
  · split at h
    · rename_i ok
      simp only [Bool.and_eq_true,beq_iff_eq] at ok
      exact ⟨ok.1.1.1,ok.1.1.2,Trigger.scope_needed _ _ _ (Option.some.inj h)⟩
    · contradiction

def bound (e : Entry) (l : Loc) : Bool :=
  e.valid && l.inForce && l.art.act == e.act && l.art.num == e.article &&
    l.path == e.path && l.idx == e.index

def aligned : List Entry → List Loc → Bool
  | [],[] => true
  | e :: es,l :: ls => bound e l && aligned es ls
  | _,_ => false

theorem located (es : List Entry) (ls : List Loc) (h : aligned es ls = true)
    (i : Nat) (e : Entry) (a : es[i]? = some e) :
    ∃ l, ls[i]? = some l ∧ bound e l = true := by
  induction es generalizing ls i with
  | nil => simp at a
  | cons b bs ih =>
    cases ls with
    | nil => contradiction
    | cons l ls =>
      simp only [aligned, Bool.and_eq_true] at h
      cases i with
      | zero => simp at a; subst b; exact ⟨l,rfl,h.1⟩
      | succ i => exact ih _ h.2 i a

end KzLaw.Obligation
