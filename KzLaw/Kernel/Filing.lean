import KzLaw.Kernel.Lists

/-! Documentary evidence for one edition, person and purpose. The caller
must resolve any conditions within the complete item and establish the
scope separately. "Present" means that the whole applicable test is met. -/
namespace KzLaw.Filing
open Lists

inductive Kind where
  | contents | state | attach | submit | publish | basis
  deriving DecidableEq, Repr

inductive Mode where
  | all | any
  deriving DecidableEq, Repr

structure Frame where
  parent : Loc
  line : Nat
  sha : Nat
  kind : Kind
  mode : Mode
  items : List Item

def Frame.group (f : Frame) : Group :=
  ⟨f.parent, f.line, f.sha, .contents, f.items⟩

def Frame.valid (f : Frame) : Bool :=
  f.group.valid && decide (f.mode = .any ↔ f.kind = .basis)

theorem anchored (f : Frame) (x : Item) (ok : f.valid = true) (m : x ∈ f.items) :
    f.parent.inForce = true ∧ (f.group.child x).inForce = true :=
  Lists.parent_child f.group x ((Bool.and_eq_true _ _).mp ok).1 m

inductive Entry where
  | present | absent | excused | unknown | disputed
  deriving DecidableEq, Repr

inductive Result where
  | met | gap | outside | unknown | disputed
  deriving DecidableEq, Repr

open Entry

/-- Resolve disputes first. An all-excused list gives no positive evidence.
One alternative is enough for a witness. This does not decide whether
submitting several documents is allowed. -/
def assess (mode : Mode) (xs : List Entry) : Result :=
  if disputed ∈ xs then .disputed else
  match mode with
  | .all =>
    if absent ∈ xs then .gap
    else if unknown ∈ xs then .unknown
    else if present ∈ xs then .met else .outside
  | .any =>
    if present ∈ xs then .met
    else if unknown ∈ xs then .unknown
    else if absent ∈ xs then .gap else .outside

theorem all_met (xs : List Entry) :
    assess .all xs = .met ↔ disputed ∉ xs ∧ absent ∉ xs ∧ unknown ∉ xs ∧ present ∈ xs := by
  simp only [assess]
  repeat' split
  all_goals simp_all

theorem any_met (xs : List Entry) :
    assess .any xs = .met ↔ disputed ∉ xs ∧ present ∈ xs := by
  simp only [assess]
  repeat' split
  all_goals simp_all

theorem any_gap (xs : List Entry) :
    assess .any xs = .gap ↔ disputed ∉ xs ∧ present ∉ xs ∧ unknown ∉ xs ∧ absent ∈ xs := by
  simp only [assess]
  repeat' split
  all_goals simp_all

theorem all_gap (xs : List Entry) :
    assess .all xs = .gap ↔ disputed ∉ xs ∧ absent ∈ xs := by
  simp only [assess]
  repeat' split
  all_goals simp_all

theorem excused_neutral (m : Mode) (xs : List Entry) :
    assess m (excused :: xs) = assess m xs := by
  cases m <;> simp [assess]

theorem no_vacuous_success (m : Mode) (n : Nat) :
    assess m (List.replicate n excused) = .outside := by
  induction n with
  | zero => cases m <;> decide
  | succ n ih => rw [List.replicate_succ, excused_neutral, ih]

theorem review_dispute (m : Mode) (xs : List Entry) (h : disputed ∈ xs) :
    assess m xs = .disputed := by simp [assess,h]

/-- Evidence is supplied by source label, in order. A shifted or truncated
vector cannot silently substitute one provision for another. -/
def Frame.check (f : Frame) (scopeConfirmed : Bool) (facts : List (String × Entry)) : Option Result :=
  if scopeConfirmed && f.valid && facts.map Prod.fst == f.items.map Item.label
  then some (assess f.mode (facts.map Prod.snd)) else none

theorem bound (f : Frame) (s : Bool) (facts : List (String × Entry)) (r : Result)
    (h : f.check s facts = some r) :
    s = true ∧ f.valid = true ∧ facts.map Prod.fst = f.items.map Item.label ∧
    assess f.mode (facts.map Prod.snd) = r := by
  simp [Frame.check, and_assoc] at h
  exact h

end KzLaw.Filing
