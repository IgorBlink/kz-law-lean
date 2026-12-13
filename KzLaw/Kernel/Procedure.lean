import KzLaw.Kernel.Exceptions

/-! Signed propositions, including a distinction between waiver and prohibition.
    Evidence about a guard never by itself proves the contrary application. -/
namespace KzLaw.Procedure
open KzLaw.Exceptions

inductive Action where
  | «apply» | «requirement» | «admissible» | «perform» | «conduct» | «determine» | «set» | «approve» | «issue» | «file» | «submit» | «provide» | «register» | «send» | «review» | «adopt» | «sign» | «notify» | «record» | «indicate» | «compile» | «formalize» | «publish» | «enter» | «include» | «exclude» | «pay» | «returnItem» | «reimburse» | «charge» | «assess» | «calculate» | «retain» | «credit» | «account» | «suspend» | «resume» | «extend» | «terminate» | «cancel»
  deriving DecidableEq, BEq, Repr

inductive Guard where
  | context | «when» | «unless» | limit
  deriving DecidableEq, BEq, Repr

inductive Sign where
  | positive | negative
  deriving DecidableEq, BEq, Repr

inductive Effect where
  | applies | outside | required | waived | permitted | prohibited
  | affirmative (action : Action) | negated (action : Action)
  deriving DecidableEq, BEq, Repr

def effect : Action → Sign → Effect
  | .apply, .positive => .applies
  | .apply, .negative => .outside
  | .requirement, .positive => .required
  | .requirement, .negative => .waived
  | .admissible, .positive => .permitted
  | .admissible, .negative => .prohibited
  | k, .positive => .affirmative k
  | k, .negative => .negated k

theorem waiver_distinct :
    effect .requirement .negative ≠ effect .admissible .negative ∧
    effect .requirement .negative ≠ effect .admissible .positive := by decide

theorem signed (k : Action) : effect k .positive ≠ effect k .negative := by
  cases k <;> decide

def eligibility (g : Guard) (scope test : Evidence) : Evidence :=
  match g with
  | .context => scope
  | .when | .limit => scope.meet test
  | .unless => scope.meet test.flip

theorem available (g : Guard) (b t : Evidence) :
    eligibility g b t = established ↔ b = established ∧
      (match g with
       | .context => True
       | .when | .limit => t = established
       | .unless => t = rejected) := by
  rcases b with ⟨a,b⟩
  rcases t with ⟨c,d⟩
  cases g <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

structure Entry where
  act : String
  article : String
  path : String
  index : Nat
  key : Nat
  line : Nat
  first : Nat
  last : Nat
  lo : Nat
  hi : Nat
  cue : Nat
  after : Nat
  start : Nat
  stop : Nat
  kind : Action
  sign : Sign
  condition : Guard
  deriving Repr

def Entry.valid (p : Entry) : Bool :=
  p.act != "" && p.article != "" && p.path != "" &&
  decide (0 < p.key ∧ 0 < p.line ∧ p.first ≤ p.lo ∧ p.lo ≤ p.cue ∧ p.cue < p.after ∧
    p.after ≤ p.hi ∧ p.hi ≤ p.last ∧ (p.lo < p.cue ∨ p.after < p.hi)) &&
  match p.condition with
  | .context | .limit => p.start == 0 && p.stop == 0 && p.first == p.lo && p.last == p.hi
  | .when | .unless => decide (p.first ≤ p.start ∧ p.start < p.stop ∧ p.stop ≤ p.last ∧
                        (p.stop < p.lo ∨ p.hi < p.start))

def replay (p : Entry) (key : Nat) (reviewed : Bool) (scope test : Evidence) : Option Effect :=
  if p.valid && p.key == key && reviewed &&
    decide (eligibility p.condition scope test = established) then some (effect p.kind p.sign) else none

theorem grounded (p : Entry) (k : Nat) (r : Bool) (s t : Evidence) (e : Effect)
    (h : replay p k r s t = some e) :
    p.valid = true ∧ p.key = k ∧ r = true ∧ s = established ∧ effect p.kind p.sign = e := by
  unfold replay at h
  split at h
  · rename_i good
    simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at good
    exact ⟨good.1.1.1,good.1.1.2,good.1.2,((available _ _ _).mp good.2).1,Option.some.inj h⟩
  · contradiction

theorem unknown_scope (p : Entry) (k : Nat) (r : Bool) (t : Evidence) :
    replay p k r unknown t = none := by
  cases h : replay p k r unknown t with
  | none => rfl
  | some v => exact absurd (grounded _ _ _ _ _ _ h).2.2.2.1 (by decide)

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

end KzLaw.Procedure
