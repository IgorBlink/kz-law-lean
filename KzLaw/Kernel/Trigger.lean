import KzLaw.Kernel.Exceptions

/-! Signed prerequisites for one reviewed branch in one edition.
Missing evidence cannot establish absence. A waiver removes the need to
supply an input, but does not establish that the input was absent. -/
namespace KzLaw.Trigger
open Exceptions

inductive Kind where
  | consent | approval | request | application | initiative | decision | basis
  | participation | presence | receipt | compliance | limits | terms | consideration
  deriving DecidableEq, Repr

inductive Sign where
  | positive | absent | optional | dispensed
  deriving DecidableEq, Repr

inductive Form where
  | plain | written | prior | priorWritten
  deriving DecidableEq, Repr

inductive Reading where
  | present | missing | waived
  deriving DecidableEq, Repr

/-- Version, act, path, normalized sentence and offsets are bound by a key.
The end of the complement window need not be its grammatical boundary. -/
structure Entry where
  act : String
  article : String
  path : String
  index : Nat
  key : Nat
  line : Nat
  first : Nat
  last : Nat
  cue : Nat
  after : Nat
  start : Nat
  stop : Nat
  kind : Kind
  sign : Sign
  form : Form
  deriving Repr

def Entry.valid (e : Entry) : Bool :=
  e.act != "" && e.article != "" && e.path != "" &&
  decide (0 < e.key ∧ 0 < e.line ∧ e.first ≤ e.cue ∧ e.cue < e.after ∧
    e.after + 1 = e.start ∧ e.start < e.stop ∧ e.stop ≤ e.last)

def compatible : Sign → Reading → Bool
  | .positive,.present | .absent,.missing | .dispensed,.waived => true
  | .optional,.missing | .optional,.waived => true
  | _,_ => false

structure Facts where
  kind : Kind
  event : Evidence
  written : Evidence
  prior : Evidence
  deriving Repr

def qualified (f : Form) (x : Facts) : Evidence :=
  match f with
  | .plain => x.event
  | .written => x.event.meet x.written
  | .prior => x.event.meet x.prior
  | .priorWritten => (x.event.meet x.written).meet x.prior

def assess (r : Reading) (scope fact : Evidence) : Evidence :=
  match r with
  | .present => scope.meet fact
  | .missing => scope.meet fact.flip
  | .waived => scope

def evaluate (e : Entry) (key : Nat) (review : Option Reading)
    (scope : Evidence) (x : Facts) : Option Evidence := do
  let r ← review
  if e.valid && e.key == key && e.kind == x.kind && compatible e.sign r then
    some (assess r scope (qualified e.form x))
  else none

theorem prior_written (x : Facts) :
    qualified .priorWritten x = established ↔
    x.event = established ∧ x.written = established ∧ x.prior = established := by
  simp [qualified,meet_clear,and_assoc]

theorem only_present (s t : Evidence) :
    assess .present s t = established ↔ s = established ∧ t = established := by
  simp [assess,meet_clear]

theorem absence (s t : Evidence) :
    assess .missing s t = established ↔ s = established ∧ t = rejected := by
  rw [assess, meet_clear]
  cases t with
  | mk p n => cases p <;> cases n <;> simp [Evidence.flip,established,rejected]

theorem unknown_is_not_absence (s : Evidence) :
    assess .missing s unknown ≠ established ∧ assess .missing s disputed ≠ established := by
  simp [absence,unknown,disputed,rejected]

theorem waiver (s x y : Evidence) :
    assess .waived s x = s ∧ assess .waived s x = assess .waived s y := by
  exact ⟨rfl,rfl⟩

theorem distinguishing_input :
    assess .missing established established = rejected ∧
    assess .waived established established = established ∧
    assess .missing established unknown = unknown := by decide

theorem scope_needed (r : Reading) (s t : Evidence)
    (h : assess r s t = established) : s = established := by
  cases r with
  | present => exact ((only_present _ _).mp h).1
  | missing => exact ((absence _ _).mp h).1
  | waived => exact h

theorem no_default (e : Entry) (k : Nat) (s : Evidence) (x : Facts) :
    evaluate e k none s x = none := rfl

theorem wrong_kind (e : Entry) (k : Nat) (r : Reading) (s : Evidence) (x : Facts)
    (h : e.kind ≠ x.kind) : evaluate e k (some r) s x = none := by
  simp [evaluate,h]

theorem wrong_source (e : Entry) (k : Nat) (r : Reading) (s : Evidence) (x : Facts)
    (h : e.key ≠ k) : evaluate e k (some r) s x = none := by
  simp [evaluate,h]

theorem accepted (e : Entry) (k : Nat) (r : Reading) (s : Evidence) (x : Facts)
    (h : evaluate e k (some r) s x = some established) :
    e.valid = true ∧ e.key = k ∧ e.kind = x.kind ∧ compatible e.sign r = true ∧ s = established := by
  simp only [evaluate,Option.bind_eq_bind,Option.bind_some] at h
  split at h
  · rename_i good
    simp only [Bool.and_eq_true,beq_iff_eq] at good
    exact ⟨good.1.1.1,good.1.1.2,good.1.2,good.2,scope_needed _ _ _ (Option.some.inj h)⟩
  · contradiction

def bound (e : Entry) (l : Loc) : Bool :=
  e.valid && l.inForce && l.art.act == e.act && l.art.num == e.article &&
    l.path == e.path && l.idx == some e.index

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

end KzLaw.Trigger
