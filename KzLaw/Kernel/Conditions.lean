import KzLaw.Kernel.Lists

/-! Local readings of qualifications. The residual premise includes all
unmodelled facts, including validity on the chosen date. An unsuccessful
test rules out this derivation only. It cannot disprove a different basis. -/
namespace KzLaw.Conditions
open Lists Lists.Fact

inductive Sign where
  | onlyIf | unless
  deriving DecidableEq, Repr

def applyTest (s : Sign) (rest fact : Fact) : Fact :=
  let localFact := match s, fact with
    | .unless, yes => no
    | .unless, no => yes
    | _, x => x
  allHold [rest, localFact]

theorem admitted (s : Sign) (r f : Fact) :
    applyTest s r f = yes ↔ r = yes ∧ ((s = .onlyIf ∧ f = yes) ∨ (s = .unless ∧ f = no)) := by
  cases s <;> cases r <;> cases f <;> decide

theorem excepted (r : Fact) : applyTest .unless r yes = no := by
  cases r <;> decide

theorem open_test (s : Sign) (x : Fact) : applyTest s x missing ≠ yes := by
  cases s <;> cases x <;> decide

theorem other_basis (s : Sign) (r f : Fact) (h : applyTest s r f = no) (other : Fact) :
    someHold [applyTest s r f, other] = other := by
  rw [h]
  cases other <;> decide

/-- Locally read the given words. No group-wide default or inference of exclusivity. -/
inductive Relation where
  | functionOf | ground | field | attachment | category | caseOf | purpose | principle
  | carveout | oneChoice | oneOrMore | designation | partOf | means | power | evidence
  deriving Repr, DecidableEq

inductive Reading where
  | pending | outside | attributed | citedGround | listedCase | listedGoal | listedPrinciple
  | included | checkContent | present | absent
  | listedException | optionEntry | alternativeEntry | named | component | methodEntry | powerEntry | dataEntry
  deriving Repr, DecidableEq

def read (k : Relation) (scope observed : Fact) : Reading :=
  match scope with
  | .missing => .pending
  | .no => .outside
  | .yes =>
    match k with
    | .functionOf => .attributed
    | .ground => .citedGround
    | .caseOf => .listedCase
    | .purpose => .listedGoal
    | .principle => .listedPrinciple
    | .category => .included
    | .carveout => .listedException
    | .oneChoice => .optionEntry
    | .oneOrMore => .alternativeEntry
    | .designation => .named
    | .partOf => .component
    | .means => .methodEntry
    | .power => .powerEntry
    | .evidence => .dataEntry
    | .field | .attachment => match observed with
      | .yes => .present
      | .no => .absent
      | .missing => .checkContent

theorem absent_iff (k : Relation) (scope observed : Fact) :
    read k scope observed = .absent ↔
    scope = yes ∧ (k = .field ∨ k = .attachment) ∧ observed = no := by
  cases k <;> cases scope <;> cases observed <;> decide

theorem attributed_iff (k : Relation) (scope observed : Fact) :
    read k scope observed = .attributed ↔ k = .functionOf ∧ scope = yes := by
  cases k <;> cases scope <;> cases observed <;> decide

structure Test where
  sign : Sign
  /-- Positions in the verbatim numbered body (Unicode code points, half-open). -/
  first : Nat
  stop : Nat
  length : Nat
  words : Nat
  deriving Repr

def Test.valid (t : Test) : Bool :=
  decide (t.first < t.stop ∧ t.stop < t.length) && t.words != 0

structure Joined where
  item : Item
  test : Option Test
  deriving Repr

structure Batch where
  parent : Loc
  line : Nat
  words : Nat
  relation : Relation
  rows : List Joined
  deriving Repr

/-- Use the same position checker as the first pass. The dummy Kind
is ignored by Group.valid. Only Relation is used to read these rows. -/
def Batch.positions (b : Batch) : Group :=
  ⟨b.parent,b.line,b.words,.member,b.rows.map Joined.item⟩

def Batch.valid (b : Batch) : Bool :=
  b.positions.valid && b.rows.all fun x => (x.test.map Test.valid).getD true

theorem trace (b : Batch) (x : Joined) (h : b.valid = true) (mem : x ∈ b.rows) :
    b.parent.inForce = true ∧ (b.positions.child x.item).inForce = true :=
  parent_child b.positions x.item ((Bool.and_eq_true _ _).mp h).1 (List.mem_map_of_mem mem)

/-- A refinement of a specific item in the first pass, tied to its text hash. -/
structure Refinement where
  groups : List Group
  offset : Nat
  child : Nat
  words : Nat
  test : Test

def Refinement.valid (r : Refinement) : Bool :=
  match r.groups[r.offset]? with
  | none => false
  | some g => match g.items[r.child]? with
    | none => false
    | some i => i.fingerprint == r.words && r.test.valid &&
                g.kind != .someOf && g.kind != .every

end KzLaw.Conditions
