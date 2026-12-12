import KzLaw.Kernel.Effect

/-! Compare the printed opening expressions, not the legal dates of each change.
A later date for a part of an act is possible. In particular a note and
the general clause may use different triggers for the same calendar day. -/
namespace KzLaw.Notice
open KzLaw.Effect

inductive Comparison where
  | agrees | unparsed | noClause | qualification | needsAnchor | different
  deriving DecidableEq, Repr

def compare (note : Trigger) (base : Option Clause) : Comparison :=
  if note = .unknown then .unparsed
  else match base with
  | none => .noClause
  | some c =>
    if note = c.trigger then .agrees
    else if c.qualified then .qualification
    else match note,c.trigger with
    | .fixed _,.fixed _ | .afterDays _,.afterDays _ | .afterMonths _,.afterMonths _ => .different
    | _,_ => .needsAnchor

structure Group where
  owner : String
  note : Trigger
  base : Option Clause
  count : Nat
  label : Comparison

def Group.valid (g : Group) : Bool :=
  decide (0 < g.count) && g.base.all (fun c => c.owner == g.owner) &&
  decide (compare g.note g.base = g.label)

theorem agrees (n : Trigger) (base : Option Clause) (h : compare n base = .agrees) :
    ∃ c, base = some c ∧ n = c.trigger := by
  unfold compare at h
  split at h
  · contradiction
  cases base with
  | none => contradiction
  | some c =>
    refine ⟨c,rfl,?_⟩
    dsimp only at h
    split at h
    · assumption
    · split at h
      · contradiction
      · split at h <;> contradiction

theorem agrees_on_evidence (g : Group) (h : g.valid = true)
    (same : g.label = .agrees) (e : Evidence) :
    ∃ c, g.base = some c ∧ c.owner = g.owner ∧
      g.note.start e = c.trigger.start e := by
  simp only [Group.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨c,t,k⟩ := agrees g.note g.base (h.2.trans same)
  have id := h.1.2
  simp [t] at id
  exact ⟨c,t,id,by rw [k]⟩

end KzLaw.Notice
