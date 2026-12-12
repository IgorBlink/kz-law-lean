import KzLaw.Kernel.Lists

/-! One *local* dependency, conditional on positive applicability and identification
of the exact target. The leading words of a phrase do not identify an individual
authority, all applicable sources, whether an order is already in force, or
whether article 11(3) of the Law on Legal Acts applies. -/
namespace KzLaw.Powers
open Lists Fact

inductive Mode where
  | accord | basis | procedure | terms | agree | joint | request | approve | setBy
  deriving DecidableEq, Repr

inductive Target where
  | regulator | government | president | bank | state | minister | council | court
  | localGov | management | constitution | present | laws | code | legislation
  | regulation | rules | treaty | contract | judgment | decision | pin
  deriving DecidableEq, Repr

def actor : Target → Bool
  | .regulator | .government | .president | .bank | .state | .minister | .council
  | .court | .localGov | .management => true
  | _ => false

def compatible (m : Mode) (t : Target) : Bool :=
  match m with
  | .agree | .joint | .request => actor t
  | .accord | .basis => !actor t
  | .approve => actor t || [.regulation,.rules,.decision,.present,.laws].contains t
  | _ => true

structure Entry where
  source : Loc
  line : Nat
  sha : Nat
  mode : Mode
  target : Target
  length : Nat
  first : Nat
  stop : Nat
  atPos : Nat
  finish : Nat

def Entry.valid (r : Entry) : Bool :=
  r.source.inForce && r.line != 0 && r.sha != 0 && compatible r.mode r.target &&
  decide (r.first < r.stop ∧ r.stop + 1 = r.atPos ∧ r.atPos < r.finish ∧ r.finish ≤ r.length)

theorem anchored (r : Entry) (ok : r.valid = true) :
    r.source.inForce = true ∧ compatible r.mode r.target = true ∧ r.atPos < r.finish := by
  simp only [Entry.valid,Bool.and_eq_true,decide_eq_true_eq] at ok
  exact ⟨ok.1.1.1.1,ok.1.2,ok.2.2.2.1⟩

inductive Test where
  | conformity | basisExists | process | terms | consent | coaction | proposal | approval | determination
  deriving DecidableEq, Repr

/-- Each mode asks for separate evidence. Agreement with a text, approval
of it and joint adoption cannot be substituted for one another. -/
def ask : Mode → Test
  | .accord => .conformity
  | .basis => .basisExists
  | .procedure => .process
  | .terms => .terms
  | .agree => .consent
  | .joint => .coaction
  | .request => .proposal
  | .approve => .approval
  | .setBy => .determination

theorem distinct (m n : Mode) : ask m = ask n ↔ m = n := by
  cases m <;> cases n <;> decide

inductive Finding where
  | outside | checkScope | checkTarget | checkSource | needEvidence | unmet | supported
  deriving DecidableEq, Repr

/-- For instruments the source includes the relevant version and legal basis,
for an actor the correct authority and its competence. A negative prerequisite
does not establish a substantive violation on an independent ground. -/
def check (scope target source : Fact) (m : Mode) (facts : Test → Fact) : Finding :=
  if scope = no then .outside
  else if scope ≠ yes then .checkScope
  else if target ≠ yes then .checkTarget
  else if source ≠ yes then .checkSource
  else match facts (ask m) with
    | yes => .supported
    | no => .unmet
    | missing => .needEvidence

theorem positive (a b c : Fact) (m : Mode) (f : Test → Fact) :
    check a b c m f = .supported ↔ a = yes ∧ b = yes ∧ c = yes ∧ f (ask m) = yes := by
  cases a <;> cases b <;> cases c <;> cases h : f (ask m) <;> simp [check,h]

theorem negative (a b c : Fact) (m : Mode) (f : Test → Fact) :
    check a b c m f = .unmet ↔ a = yes ∧ b = yes ∧ c = yes ∧ f (ask m) = no := by
  cases a <;> cases b <;> cases c <;> cases h : f (ask m) <;> simp [check,h]

theorem consent_not_joint :
    let f : Test → Fact := fun x => if x = .consent then yes else missing
    check yes yes yes .agree f = .supported ∧ check yes yes yes .joint f = .needEvidence ∧
    check yes yes yes .approve f = .needEvidence := by decide +kernel

/-- Used only for an explicitly conjunctive collection of requirements.
No conclusion for an empty set. Match the addresses before aggregation. -/
def together (xs : List Finding) : Fact :=
  if .unmet ∈ xs then no
  else if xs ≠ [] ∧ xs.all (· == .supported) then yes else missing

theorem together_iff (xs : List Finding) :
    together xs = yes ↔ xs ≠ [] ∧ ∀ x ∈ xs, x = .supported := by
  unfold together
  split
  · rename_i h
    simp only [reduceCtorEq, false_iff]
    intro z
    have := z.2 .unmet h
    contradiction
  · simp

def required (ids : List Nat) (xs : List (Nat × Finding)) : Fact :=
  if ids.Nodup ∧ xs.map Prod.fst = ids then together (xs.map Prod.snd) else missing

theorem inputs_checked (ids : List Nat) (xs : List (Nat × Finding)) (h : required ids xs = yes) :
    ids.Nodup ∧ xs.map Prod.fst = ids ∧ xs.length = ids.length := by
  unfold required at h
  split at h
  · rename_i z
    exact ⟨z.1,z.2,by rw [←z.2,List.length_map]⟩
  · contradiction

end KzLaw.Powers
