import KzLaw.Kernel.Notice

/-! An instruction in art. 1 can be subject to a whole-point or a
subpoint exception. A paragraph restriction is weaker evidence. No
fallback to the default date on missing or conflicting evidence. -/
namespace KzLaw.Amendment
open KzLaw.Effect KzLaw.Notice

structure Selector where
  point : Nat
  sub : Nat -- 0 denotes the whole point
  paragraph : Bool
  deriving DecidableEq, Repr

structure Entry where
  scope : Selector
  trigger : Trigger
  deriving DecidableEq, Repr

def Selector.matches (s : Selector) (p u : Nat) : Bool :=
  s.point == p && (s.sub == 0 || s.sub == u)

def resolve (entries : List Entry) (p u : Nat) : Option Trigger :=
  let hits := entries.filter (fun e => e.scope.matches p u)
  match hits with
  | [] => none
  | e :: es =>
    if e.scope.paragraph || decide (e.trigger = .unknown) then none
    else if es.all (fun x => !x.scope.paragraph && decide (x.trigger = e.trigger))
      then some e.trigger else none

theorem restricted (s : Selector) (t : Trigger) (p u : Nat)
    (h : s.paragraph = true) : resolve [⟨s,t⟩] p u = none := by
  by_cases k : s.matches p u = true <;> simp [resolve,k,h]

theorem isolated (s : Selector) (t : Trigger) (p u : Nat)
    (h : s.point ≠ p) : resolve [⟨s,t⟩] p u = none := by
  simp [resolve, Selector.matches,h]

theorem conflict (s z : Selector) (t v : Trigger) (p u : Nat)
    (a : s.matches p u = true) (b : z.matches p u = true)
    (h : t ≠ v) : resolve [⟨s,t⟩,⟨z,v⟩] p u = none := by
  simp [resolve,a,b,Ne.symm h]

/-- Each witness cites the pre-existing notice group, one parsed exception,
its heading and the addressed instruction. The parser is outside the kernel.
This is existence of a matching citation, not uniqueness or applicability. -/
structure Witness where
  source : Option Group
  noteLine : Nat
  act : String
  article : String
  owner : String
  first : Nat
  entry : Entry
  heading : Nat
  command : Nat
  target : String
  addressed : String

def Witness.valid (w : Witness) : Bool :=
  w.noteLine != 0 && w.act != "" && w.article != "" &&
  w.target == w.act && w.addressed == w.article &&
  decide (0 < w.heading ∧ w.heading < w.command ∧ w.command < w.first) &&
  w.entry.scope.point != 0 && !w.entry.scope.paragraph &&
  w.source.any fun g =>
    g.owner == w.owner && decide (g.label = .qualification) &&
    g.base.any (fun c => decide (w.command < c.line ∧ c.line ≤ w.first)) &&
    decide (g.note = w.entry.trigger)

theorem justified (w : Witness) (h : w.valid = true) :
    w.target = w.act ∧ w.addressed = w.article ∧ w.entry.scope.paragraph = false ∧
    ∃ g, w.source = some g ∧ g.owner = w.owner ∧ g.note = w.entry.trigger := by
  simp only [Witness.valid,Bool.and_eq_true,beq_iff_eq,Bool.not_eq_true',
    decide_eq_true_eq] at h
  refine ⟨h.1.1.1.1.1.2,h.1.1.1.1.2,h.1.2,?_⟩
  have k := h.2
  cases e : w.source with
  | none => simp [e] at k
  | some g =>
    simp [e] at k
    exact ⟨g,rfl,k.1.1.1,k.2⟩

end KzLaw.Amendment
