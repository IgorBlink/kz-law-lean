import KzLaw.Modalities
import KzLaw.Acts.K2500000214.S1
import KzLaw.Acts.Z060000163_.S0
import KzLaw.Acts.Z1800000133.S0
import KzLaw.Acts.Z1500000383.S0
import KzLaw.Acts.Z2400000103.S0

namespace KzLaw.ModalCases
open KzLaw.Modal

theorem sites :
  ([(⟨Acts.Z060000163_.«a17»,"1/2",some 2⟩ : Loc),
    ⟨Acts.Z060000163_.«a19»,"2",some 7⟩,⟨Acts.Z060000163_.«a19»,"3",some 8⟩,
    ⟨Acts.Z060000163_.«a19»,"5",some 10⟩,⟨Acts.Z060000163_.«a20»,"3",some 2⟩,
    ⟨Acts.Z1800000133.«a12»,"2",some 1⟩,⟨Acts.Z1800000133.«a24»,"4",some 3⟩,
    ⟨Acts.Z1500000383.«a9»,"5",some 6⟩,⟨Acts.Z2400000103.«a15»,"21",some 51⟩] :
    List Loc).all Loc.inForce = true := by decide +kernel

-- Evaluate the actual generated entries, including the unnumbered
-- continuation under Article 19(2). No equivalence of the two roles is assumed.
def memberTest (e : Option Entry) (line : Nat) (q : Force) : Bool :=
  e.any fun p => p.act == "Z060000163_" && p.line == line && p.force == q &&
    replay p ⟨p.key,true,true,true⟩ true == ask [q] true

theorem opposite_order :
    memberTest Modalities.M7.b2[26]? 400 .mayOmit = true ∧
    memberTest Modalities.M7.b2[28]? 418 .barAct = true := by decide +kernel

inductive Office where
  | chair | boardMember
  deriving DecidableEq, Repr

-- Article 19(2)–(3). For the board, charter details cover both size and term.
def appointment (o : Office) (assembly charter : Bool) : Bool :=
  assembly && match o with
  | .chair => true
  | .boardMember => charter

theorem assembly_needed (o : Office) (c : Bool) : appointment o false c = false := rfl

theorem size_and_term (x c : Bool) :
    appointment .boardMember x c = true ↔ x = true ∧ c = true := by simp [appointment]

-- General society membership is a separate question from membership in
-- either body. Article 20(3) cannot by itself confer audit eligibility.
def auditBar (onExecutive onAudit : Bool) : Bool := onExecutive && onAudit

theorem exclusion (e a : Bool) :
    auditBar e a = true ↔ e = true ∧ a = true := by simp [auditBar]

inductive Vote where
  | invalid | noQuorum | unresolved | adopted | rejected
  deriving DecidableEq, Repr

/-- Only a binary vote with all attending members voting is evaluated.
A supplied chair choice is an ordinary vote already counted on that side.
A tie with no confirmed chair choice has no result in this model. -/
def decision (total present yes no : Nat) (chair : Option Bool) : Vote :=
  if total = 0 ∨ present > total ∨ yes + no > present ∨
      (chair = some true ∧ yes = 0) ∨ (chair = some false ∧ no = 0) then .invalid
  else if 2 * present ≤ total then .noQuorum
  else if yes + no ≠ present then .unresolved
  else if yes > no then .adopted
  else if no > yes then .rejected
  else match chair with
    | none => .unresolved
    | some c => if c then .adopted else .rejected

theorem strict_majority (n p y b : Nat) (c : Option Bool)
    (h : decision n p y b c = .adopted) : 2 * p > n ∧ p ≤ n ∧ y + b = p := by
  unfold decision at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · contradiction
  · omega

theorem four_of_seven :
    decision 7 3 3 0 (some true) = .noQuorum ∧
    decision 7 4 2 2 (some true) = .adopted ∧
    decision 7 4 2 2 (some false) = .rejected ∧
    decision 7 4 2 2 none = .unresolved ∧
    decision 7 4 2 1 (some true) = .unresolved := by decide

inductive Limit where
  | noRepeat | twoElections | twoReelections
  deriving DecidableEq, Repr

/-- Prior counts completed consecutive elections to the same post directly
before this proposed election. A first election is not a re-election.
A break or legal equivalence of posts must be confirmed externally. -/
def withinLimit (rule : Limit) (prior : Nat) : Bool :=
  match rule with
  | .noRepeat => decide (prior + 1 < 2)
  | .twoElections => decide (prior + 1 ≤ 2)
  | .twoReelections => decide ((prior + 1) - 1 ≤ 2)

def checkLimit (rule : Limit) (streak : Option Nat) : Option Bool :=
  streak.map (withinLimit rule)

theorem unknown_history (rule : Limit) : checkLimit rule none = none := rfl

theorem first_limit (n : Nat) :
    withinLimit .noRepeat n = true ↔ n = 0 := by simp [withinLimit]; omega

theorem second_only (n : Nat) :
    withinLimit .twoElections n = true ∧ withinLimit .noRepeat n = false ↔ n = 1 := by
  simp [withinLimit]; omega

theorem third_only (n : Nat) :
    withinLimit .twoReelections n = true ∧ withinLimit .twoElections n = false ↔ n = 2 := by
  simp [withinLimit]; omega

theorem fourth_blocked (n : Nat) (h : 3 ≤ n) (r : Limit) : withinLimit r n = false := by
  cases r <;> simp [withinLimit] <;> omega

-- An independent qualification in Article 24(4) of the Valuation Act.
def eligibleHere (appraiser member : Bool) (n : Nat) : Bool :=
  appraiser && member && withinLimit .noRepeat n

theorem commission_test (a b : Bool) (n : Nat) :
    eligibleHere a b n = true ↔ a = true ∧ b = true ∧ n = 0 := by
  simp [eligibleHere, first_limit, and_assoc]

-- The same phrase about a negative value has different subjects.
-- The post-declaration advance and VAT are distinct amounts.
theorem amounts :
  ([(⟨Acts.K2500000214.«a350»,"4",some 5⟩ : Loc),
    ⟨Acts.K2500000214.«a488»,"1",some 0⟩,⟨Acts.K2500000214.«a488»,"2",some 1⟩] :
      List Loc).all Loc.inForce = true := by decide +kernel

def advanceSign (postAdjustment : Int) : Bool := decide (0 ≤ postAdjustment)

structure SplitVAT where
  credit : Int
  remainder : Int
  denominator : Nat
  deriving Repr, DecidableEq

/-- Inputs use nonnegative turnover after any required separate accounting
exclusions. Absence of sales must be established independently. Numerators
are signed and share an exact denominator. No monetary rounding is assumed. -/
def vat (adjusted : Int) (taxable exempt : Nat) (noSales : Bool) : Option SplitVAT :=
  let total := taxable + exempt
  if noSales then
    if total = 0 then some ⟨adjusted,0,1⟩ else none
  else if total = 0 then none
  else
    let allowed := adjusted * (taxable : Int)
    some ⟨allowed,adjusted * (total : Int) - allowed,total⟩

theorem allocation (x : Int) (t e : Nat) (n : Bool) (s : SplitVAT)
    (h : vat x t e n = some s) :
    0 < s.denominator ∧ s.credit + s.remainder = x * (s.denominator : Int) := by
  simp only [vat] at h
  split at h
  · split at h
    · cases h; simp
    · contradiction
  · split at h
    · contradiction
    · cases h; dsimp; omega

theorem remainder_is_exempt_share (x : Int) (t e : Nat) (s : SplitVAT)
    (h : vat x t e false = some s) : s.remainder = x * (e : Int) := by
  simp only [vat, Bool.false_eq_true, ↓reduceIte] at h
  split at h
  · contradiction
  · cases h
    simp [Int.mul_add]; omega

theorem no_sales (x : Int) :
    vat x 0 0 true = some ⟨x,0,1⟩ ∧ vat x 0 0 false = none := by simp [vat]

theorem zero_base_requires_evidence (x : Int) (t e : Nat) (n : Bool) :
    (vat x t e n).isSome = true ↔ (n = true ↔ t + e = 0) := by
  cases n <;> by_cases h : t + e = 0 <;> simp [vat,h]

theorem negative_example :
    vat (-120) 3 1 false = some ⟨-360,-120,4⟩ ∧
    vat (-120) 0 0 true = some ⟨-120,0,1⟩ ∧ advanceSign (-120) = false ∧
    advanceSign 0 = true := by decide

theorem different_bases :
    let a := Modalities.M3.b5[11]?
    let b := Modalities.M3.b5[17]?
    (a.bind fun e => b.map fun f =>
      e.line == 12514 && e.force == .barAct && f.line == 16895 && f.force == .mayAct &&
      together e f ⟨e.key,true,true,true⟩ ⟨f.key,true,true,true⟩ false true == .withheld) =
      some true := by decide +kernel

end KzLaw.ModalCases
