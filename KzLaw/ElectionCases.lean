import KzLaw.Carveouts
import KzLaw.Acts.Z950002464_.S0

namespace KzLaw.ElectionCases
open KzLaw.Exceptions KzLaw.Carveout

noncomputable def a42 (p : String) (k : Nat) : Loc := ⟨Acts.Z950002464_.«a42»,p,some k⟩
noncomputable def a43 (p : String) (k : Nat) : Loc := ⟨Acts.Z950002464_.«a43»,p,some k⟩

theorem sources :
    [a42 "2" 6,a42 "3" 7,a42 "3-1" 8,a43 "1" 0,a43 "3" 2,a43 "3-1" 3,
     a43 "4" 4,a43 "4/1" 5,a43 "4/2" 6,a43 "4/3" 7,a43 "4-1" 8,
     a43 "4-1/1" 9,a43 "4-1/2" 10,a43 "4-1/2-1" 11,a43 "4-1/3" 12,
     a43 "4-1/4" 13,a43 "4-1/5" 14,a43 "5" 15,a43 "5/1" 16,a43 "5/2" 17,
     a43 "5/3" 18,a43 "5/4" 19,a43 "7" 21,a43 "7-1" 22].all Loc.inForce = true := by decide +kernel

theorem retained_citation :
    (a43 "7-1" 22).inForce = true ∧ (a43 "1" 0).inForce = true ∧
    (a43 "2" 1).valid = true ∧ (a43 "2" 1).inForce = false := by decide +kernel

inductive Race where
  | candidate | party | maslikhat | otherLocal
  deriving Repr, BEq, DecidableEq

-- Article 43(5)(3) is a narrow exception to one invalidity ground.
def overmark (r : Race) (choices : Nat) : Bool :=
  decide (1 < choices) && r != .otherLocal

def evidence (b : Bool) : Evidence := if b then established else rejected

def nestedGround (r : Race) (multiple : Bool) : Evidence :=
  narrow .nested (evidence multiple) (evidence (r == .maslikhat || r == .otherLocal))
    (evidence (r == .maslikhat))

theorem election_exception (r : Race) (n : Nat) :
    nestedGround r (decide (1 < n)) = evidence (overmark r n) := by
  unfold overmark
  cases r <;> cases (decide (1 < n)) <;> decide

theorem actual_nested_rule :
    (Carveouts.C3.b4[14]?).any (fun e => e.act == "Z950002464_" && e.article == "43" &&
      e.path == "5/3" && e.line == 1340 && e.shape == .nested &&
      replay e e.key true established established rejected == some rejected &&
      replay e e.key true established established established == some established) = true := by decide +kernel

structure Paper where
  race : Race
  choices : Nat
  againstAll : Bool
  wrongForm : Bool
  noSignature : Bool
  pencil : Bool
  erasureOrForgery : Bool
  unclearIntent : Bool
  otherCorrection : Bool
  deriving Repr

def otherGrounds (p : Paper) : Bool :=
  p.wrongForm || p.noSignature || p.pencil || p.erasureOrForgery || p.unclearIntent

def listed (p : Paper) : Bool := otherGrounds p || overmark p.race p.choices

-- A non-pencil correction is prohibited by Article 42(3-1). A correction
-- alone is not identified here with an erasure or forgery under Article 43.
def marking (p : Paper) : Bool :=
  !p.pencil && !p.otherCorrection && !p.erasureOrForgery &&
  (if p.againstAll then p.choices == 0 else decide (0 < p.choices) && !overmark p.race p.choices)

inductive Reading where
  | ground | review | clearHere
  deriving Repr, DecidableEq, BEq

def evaluate (p : Paper) : Reading :=
  if listed p then .ground else if marking p then .clearHere else .review

theorem separate_ground (p : Paper) (h : otherGrounds p = true) : evaluate p = .ground := by
  simp [evaluate,listed,h]

theorem must_check_others (p : Paper) (h : p.race = .otherLocal) :
    listed p = otherGrounds p := by
  have self : (Race.otherLocal != Race.otherLocal) = false := rfl
  simp [listed,overmark,h,self]

theorem no_clear_correction (p : Paper) (h : p.otherCorrection = true) :
    evaluate p ≠ .clearHere := by simp [evaluate,marking,h]; split <;> simp

def commission (members support : Nat) : Option Bool :=
  if members = 0 ∨ members < support then none else some (decide (members < 2 * support))

theorem strict (n s : Nat) : commission n s = some true ↔ 0 < n ∧ s ≤ n ∧ n < 2*s := by
  unfold commission
  split <;> simp <;> omega

theorem half_not_enough (n : Nat) (p : 0 < n) : commission (2*n) n = some false := by
  simp [commission]; omega

inductive Edition where
  | june | july
  deriving Repr, DecidableEq, BEq

/-- Two pinned editions only. Dates between and beyond them require
    separate confirmation of the applicable version. -/
def hasSecond (e : Edition) : Bool := e == .june

-- Both texts retain references 1 and 2. The second target is absent in July.
def targets (e : Edition) : List (Nat × Bool) := [(1,true),(2,hasSecond e)]

theorem citation_change :
    targets .june = [(1,true),(2,true)] ∧ targets .july = [(1,true),(2,false)] := by decide

/-- Absolute local minutes from the beginning of the voting day. The
    time at the end of a changed voting schedule is supplied externally.
    Paragraph 2 of the June version concerns a separate Senate procedure. -/
def start (e : Edition) (senate changed : Bool) (close : Option Nat) : Option Nat :=
  if senate && !hasSecond e then none
  else if senate || changed then close.filter (· ≤ 1440) else some 1200

def countWindow (e : Edition) (senate changed : Bool) (close : Option Nat) : Option (Nat × Nat) :=
  if senate then none else (start e senate changed close).map fun x => (x,x+720)

theorem normal_count (e : Edition) :
    countWindow e false false none = some (1200,1920) := by cases e <;> decide

theorem senate_removed (b : Bool) (x : Option Nat) :
    start .july true b x = none := rfl

-- These are the separate prerequisites under Article 43(7-1). Whether
-- the request is timely and the competent commission is acting is external.
def recount (representative written : Bool) (already : Nat) (timely : Option Bool) : Option Bool :=
  if !representative || !written || already != 0 then some false else timely

theorem once_only (a b : Bool) (n : Nat) (t : Option Bool) :
    recount a b (n+1) t = some false := by simp [recount]

theorem timing_unknown : recount true true 0 none = none := rfl

/-- Article 43(3-1), under a confirmed excess test. The correct comparison
    quantities and which election is affected are separate findings. -/
def affected (e : Edition) (standard requests : Nat) (sameElection : Bool) : Bool :=
  decide (standard > requests) && (e == .june || sameElection)

theorem same_box (e : Edition) (s r : Nat) :
    affected e s r true = decide (s > r) := by simp [affected]

theorem scope_change (s r : Nat) :
    affected .june s r false ≠ affected .july s r false ↔ r < s := by
  change (decide (s > r) && (true || false)) ≠ (decide (s > r) && (false || false)) ↔ _
  simp

/-- A single contest and one ballot per voter. The roll, the applications,
    spoiled papers and multiple contests require independent reconciliation.
    Never sum candidate choices to infer participants in a multi-seat race. -/
structure Sheet where
  registered : Nat
  issuedToVoters : Nat
  issuesByMember : List Nat
  extracted : Nat
  invalid : Nat
  againstAll : Nat
  byChoice : List Nat
  supplied : Nat
  cancelled : Nat
  deriving Repr

def included (extracted invalid : Nat) : Option Nat :=
  if invalid ≤ extracted then some (extracted - invalid) else none

def recountIssues (extracted issuedOnRecords : Nat) : Bool := decide (extracted > issuedOnRecords)

def consistent (r : Race) (s : Sheet) : Bool :=
  decide (s.issuedToVoters ≤ s.registered ∧ s.issuesByMember.sum = s.issuedToVoters ∧
          s.extracted + s.cancelled ≤ s.supplied ∧ s.invalid + s.againstAll ≤ s.extracted) &&
  match included s.extracted s.invalid with
  | none => false
  | some people =>
    if r == .otherLocal then
      decide (people ≤ s.byChoice.sum + s.againstAll) &&
      s.byChoice.all fun x => decide (x + s.againstAll ≤ people)
    else s.byChoice.sum + s.againstAll == people

theorem included_eq (x i p : Nat) :
    included x i = some p ↔ p+i=x := by
  unfold included
  split <;> simp <;> omega

theorem no_underflow (x i : Nat) (h : x < i) : included x i = none := by
  simp [included, Nat.not_le.mpr h]

theorem count_people_not_marks :
    let s : Sheet := ⟨12,10,[4,6],10,1,2,[5,6],12,2⟩
    included s.extracted s.invalid = some 9 ∧ consistent .otherLocal s = true ∧
    consistent .maslikhat s = false ∧ recountIssues 10 10 = false ∧ recountIssues 11 10 = true :=
  by decide

end KzLaw.ElectionCases
