/-! Conditional replay of numbered edits. Nothing in this module treats
a snapshot as the predecessor or infers controlling dates from its capture. -/
namespace KzLaw.Insert

structure Address where
  act : String
  article : String
  path : String
  deriving DecidableEq, Repr

inductive Action where
  | add | replace
  deriving DecidableEq, Repr

structure Edit where
  key : Nat
  source : String
  group : Nat
  command : Nat
  first : Nat
  last : Nat
  target : Address
  action : Action
  body : Nat
  deriving Repr

def Edit.valid (e : Edit) : Bool :=
  e.source != "" && e.target.act != "" && e.target.article != "" && e.target.path != "" &&
  e.source != e.target.act &&
  decide (0 < e.key ∧ 0 < e.command ∧ e.command < e.first ∧ e.first ≤ e.last ∧ 0 < e.body)

inductive Prior where
  | unclear | absent | existing (hash : Nat)
  deriving DecidableEq, Repr

structure Review where
  key : Nat
  approved : Bool
  start : Option Nat
  -- `none` means that no end is specified in the reviewed scenario.
  untilDay : Option Nat := none

inductive Outcome where
  | withheld | before | ended | occupied | missing | applied (hash : Nat)
  deriving DecidableEq, Repr

def step (e : Edit) (r : Review) (day : Nat) (prior : Prior) : Outcome :=
  if !(r.approved && r.key == e.key && e.valid) then .withheld
  else match r.start with
  | none => .withheld
  | some d =>
    if d = 0 ∨ day = 0 ∨ (r.untilDay.isSome ∧ r.untilDay.getD 0 ≤ d) then .withheld
    else if day < d then .before
    else if r.untilDay.any (day ≥ ·) then .ended
    else match e.action, prior with
      | _, .unclear => .withheld
      | .add, .absent => .applied e.body
      | .replace, .existing _ => .applied e.body
      | .add, .existing _ => .occupied
      | .replace, .absent => .missing

theorem prerequisite {e : Edit} {r : Review} {d h : Nat} {p : Prior}
    (yes : step e r d p = .applied h) :
    r.approved = true ∧ r.key = e.key ∧ e.valid = true ∧ h = e.body ∧
    (∃ start, r.start = some start ∧ 0 < start ∧ start ≤ d) ∧
    (∀ stop, r.untilDay = some stop → d < stop) ∧
    ((e.action = .add ∧ p = .absent) ∨
     (e.action = .replace ∧ ∃ prev, p = .existing prev)) := by
  unfold step at yes
  split at yes
  · contradiction
  · rename_i auth
    simp only [Bool.not_eq_true, Bool.not_eq_false', Bool.and_eq_true,beq_iff_eq] at auth
    split at yes
    · contradiction
    · rename_i t start
      split at yes
      · contradiction
      · rename_i valid
        split at yes
        · contradiction
        · rename_i early
          split at yes
          · contradiction
          · rename_i late
            have stop : ∀ s, r.untilDay = some s → d < s := by
              intro s bound
              simp [bound] at late
              omega
            refine ⟨auth.1.1, auth.1.2, auth.2, ?_, ⟨t,start,by omega,by omega⟩, stop, ?_⟩ <;>
              split at yes <;> simp_all

theorem no_clobber (e : Edit) (r : Review) (day prior h : Nat) (op : e.action = .add) :
    step e r day (.existing prior) ≠ .applied h := by
  intro bad
  have proof := (prerequisite bad).2.2.2.2.2.2
  simp [op] at proof

theorem cannot_create (e : Edit) (r : Review) (day h : Nat) (op : e.action = .replace) :
    step e r day .absent ≠ .applied h := by
  intro bad
  have proof := (prerequisite bad).2.2.2.2.2.2
  simp [op] at proof

theorem unknown_predecessor (e : Edit) (r : Review) (day h : Nat) :
    step e r day .unclear ≠ .applied h := by
  intro bad
  have proof := (prerequisite bad).2.2.2.2.2.2
  simp at proof

def update (ledger : Address → Prior) (e : Edit) (r : Review) (day : Nat)
    (a : Address) : Prior :=
  if a = e.target then
    match step e r day (ledger a) with
    | .applied h => .existing h
    | _ => ledger a
  else ledger a

theorem other_address (ledger : Address → Prior) (e : Edit) (r : Review) (d : Nat)
    (a : Address) (h : a ≠ e.target) : update ledger e r d a = ledger a := by
  simp [update,h]

theorem distinct_edits_commute (ledger : Address → Prior) (e f : Edit) (r s : Review)
    (d : Nat) (h : e.target ≠ f.target) :
    update (update ledger e r d) f s d = update (update ledger f s d) e r d := by
  funext a
  by_cases x : a = e.target
  · subst a
    rw [other_address _ f _ _ _ h]
    simp [update,h]
  · by_cases y : a = f.target
    · subst a
      rw [other_address _ e _ _ _ h.symm]
      simp [update,h.symm]
    · simp [update,x,y]

def otherSource (e f : Edit) (seen : Nat) : Bool :=
  e.source == f.source && e.group != f.group && e.target.act != f.target.act &&
  e.target.article == f.target.article && e.target.path == f.target.path &&
  seen != e.body && seen == f.body

theorem identified (e f : Edit) (seen : Nat) (ok : otherSource e f seen = true) :
    e.source = f.source ∧ e.group ≠ f.group ∧ e.target.act ≠ f.target.act ∧
    e.target.article = f.target.article ∧ e.target.path = f.target.path ∧
    seen ≠ e.body ∧ seen = f.body := by
  simpa only [otherSource,Bool.and_eq_true,beq_iff_eq,bne_iff_ne,and_assoc] using ok

end KzLaw.Insert
