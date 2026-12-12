import KzLaw.Kernel.Conditions

/-! A local reading of exactly one predicate and two opaque spans.
The premise supplied by the reader must include temporal scope, any
implicit facts and any qualifications still inside the operands. -/
namespace KzLaw.Clauses
open Lists Lists.Fact

inductive Mode where
  | ban | duty | may | claim | admit | subjectTo | notSubjectTo | deemed | notDeemed
  | applies | notApplies | defines | approves | performs
  deriving DecidableEq, Repr

inductive Test where
  | plain | given | unless
  deriving DecidableEq, Repr

structure Entry where
  source : Loc
  line : Nat
  sha : Nat
  kind : Mode
  test : Test
  length : Nat
  start : Nat
  first : Nat
  stop : Nat
  finish : Nat
  fromPos : Nat
  toPos : Nat

def Entry.valid (r : Entry) : Bool :=
  r.source.inForce && r.line != 0 && r.sha != 0 &&
  decide (r.start ≤ r.first ∧ r.first < r.stop ∧ r.stop ≤ r.finish ∧ r.finish < r.length) &&
  ((r.start < r.first && r.stop < r.finish) ||
    ((r.kind == .ban || r.kind == .admit) && (r.start < r.first || r.stop < r.finish))) &&
  match r.test with
  | .plain => r.fromPos == 0 && r.toPos == 0
  | _ => decide (r.fromPos < r.toPos ∧ r.toPos < r.length ∧
      (r.toPos < r.start ∨ r.finish < r.fromPos))

theorem located (r : Entry) (h : r.valid = true) : r.source.inForce = true := by
  simp only [Entry.valid, Bool.and_eq_true] at h
  exact h.1.1.1.1.1

def Test.scope (t : Test) (rest localTest : Fact) : Fact :=
  match t with
  | .plain => rest
  | .given => Conditions.applyTest .onlyIf rest localTest
  | .unless => Conditions.applyTest .unless rest localTest

theorem scope_iff (t : Test) (r x : Fact) :
    t.scope r x = yes ↔ r = yes ∧ (t = .plain ∨ t = .given ∧ x = yes ∨ t = .unless ∧ x = no) := by
  cases t <;> cases r <;> cases x <;> decide

inductive Output where
  | outside | pending | duty | ban | breach | satisfied | allowed | entitled | admissible
  | subjectTo | notSubjectTo | deemed | notDeemed | applies | notApplies | defines | approves | performs
  deriving Repr, DecidableEq

def decideLocal (k : Mode) (scope observed : Fact) : Output :=
  match scope with
  | .no => .outside
  | .missing => .pending
  | .yes => match k with
    | .duty => match observed with
      | .yes => .satisfied | .no => .breach | .missing => .duty
    | .ban => match observed with
      | .yes => .breach | .no => .satisfied | .missing => .ban
    | .may => .allowed
    | .claim => .entitled
    | .admit => .admissible
    | .subjectTo => .subjectTo
    | .notSubjectTo => .notSubjectTo
    | .deemed => .deemed
    | .notDeemed => .notDeemed
    | .applies => .applies
    | .notApplies => .notApplies
    | .defines => .defines
    | .approves => .approves
    | .performs => .performs

def Entry.read (r : Entry) (other localTest action : Fact) : Output :=
  decideLocal r.kind (r.test.scope other localTest) action

theorem breach_iff (k : Mode) (s a : Fact) :
    decideLocal k s a = .breach ↔
    s = yes ∧ (k = .duty ∧ a = no ∨ k = .ban ∧ a = yes) := by
  cases k <;> cases s <;> cases a <;> decide

theorem uncovered (r : Entry) (p x : Fact) : r.read missing p x ≠ .breach := by
  intro h
  exact Fact.noConfusion ((scope_iff _ _ _).mp ((breach_iff _ _ _).mp h).1).1

theorem exception (k : Mode) (other action : Fact) :
    decideLocal k (Test.unless.scope other yes) action = .outside := by
  cases other <;> rfl

theorem no_default (k : Mode) (x : Fact) :
    decideLocal k (Test.given.scope yes missing) x = .pending ∧
    decideLocal k (Test.unless.scope yes missing) x = .pending := by
  constructor <;> rfl

/-- Same act of conduct, simultaneous applicability, no priority rule.
This holds for every completed observation. Unknown conduct cannot give
a witness. Two permissions would not prove this theorem. -/
theorem opposed (action : Fact) (h : action ≠ missing) :
    (decideLocal .ban yes action = .breach ∧ decideLocal .duty yes action = .satisfied) ∨
    (decideLocal .duty yes action = .breach ∧ decideLocal .ban yes action = .satisfied) := by
  cases action <;> first | contradiction | decide

end KzLaw.Clauses
