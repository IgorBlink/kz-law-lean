import KzLaw.VoteRules
import KzLaw.MeetingSites

/-! Vote totals are integer counts of the specified units. The caller establishes
the edition, statutory exceptions, list of eligible voters and actual motion.
Distinct readings remain visible, including when both routes have a numerical answer. -/
namespace KzLaw.Meetings
open Ballots

/-! Land Code, article 43(2). The secretary has no vote. The counts of listed
representatives are subsets of the respective totals, with no substitutions. -/
structure Commission where
  members : Nat
  listed : Nat
  present : Nat
  listedHere : Nat
  support : Nat
  substitutes : Bool := false
  secretaryVoted : Bool := false
  openVote : Bool := true
  deriving Repr

def Commission.possible (x : Commission) : Bool :=
  decide (x.listed ≤ x.members ∧ x.present ≤ x.members ∧ x.listedHere ≤ x.listed ∧
    x.listedHere ≤ x.present ∧ x.present - x.listedHere ≤ x.members - x.listed ∧ x.support ≤ x.present)

def Commission.formed (x : Commission) : Bool :=
  decide (x.members ≥ 9 ∧ x.members % 2 = 1 ∧ 2*x.listed ≥ x.members)

def Commission.quorum (x : Commission) : Bool :=
  !x.substitutes && decide (3*x.present ≥ 2*x.members ∧ 2*x.listedHere ≥ x.present)

inductive LandResult where
  | impossible | composition | attendance | procedure | both | split | neither
  deriving Repr, DecidableEq

def land (x : Commission) : LandResult :=
  if !x.possible then .impossible
  else if !x.formed then .composition
  else if !x.quorum then .attendance
  else if x.secretaryVoted || !x.openVote then .procedure
  else if 2*x.support > x.members then .both
  else if 2*x.support > x.present then .split else .neither

theorem split_iff (x : Commission) :
    land x = .split ↔ x.possible = true ∧ x.formed = true ∧ x.quorum = true ∧
      x.secretaryVoted = false ∧ x.openVote = true ∧ x.present < 2*x.support ∧ 2*x.support ≤ x.members := by
  simp [land]
  grind

theorem split_minimal (x : Commission) (h : land x = .split) :
    x.members ≥ 9 ∧ x.present ≥ 6 ∧ x.support ≥ 4 ∧ x.present + 2 ≤ x.members := by
  rw [split_iff] at h
  simp only [Commission.formed,Commission.quorum,Bool.and_eq_true,decide_eq_true_eq] at h
  omega

theorem split_exists : land ⟨9,5,6,3,4,false,false,true⟩ = .split ∧
    land ⟨9,5,7,4,4,false,false,true⟩ = .split ∧
    land ⟨9,5,6,3,5,false,false,true⟩ = .both ∧
    land ⟨9,5,6,2,4,false,false,true⟩ = .attendance := by decide +kernel

/-! Joint-Stock Companies Act 415, arts. 1(8), 13, 35, 36, 43, 45 and 50.
The share classes are counted separately. Unidentified nominees in this
input are disjoint from repurchases and exclude cases with a statutory override. -/
structure Shares where
  placed : Nat
  repurchased : Nat
  unknownOwner : Nat
  deriving Repr

def Shares.count (s : Shares) : Option Nat :=
  if s.repurchased + s.unknownOwner ≤ s.placed then some (s.placed - s.repurchased - s.unknownOwner)
  else none

structure Rights where
  limitsRights : Bool
  buybackMethod : Bool
  reorganisation : Bool
  threeMonthsUnpaid : Bool
  nonAccrual22 : Bool
  paidInFull : Bool
  deriving Repr

def Rights.active (r : Rights) : Bool :=
  r.limitsRights || r.buybackMethod || r.reorganisation ||
  (r.threeMonthsUnpaid && !r.nonAccrual22 && !r.paidInFull)

def register (o p : Shares) (r : Rights) : Option (Nat × Nat) := do
  if 4*p.placed > o.placed+p.placed then return ← none
  let a ← o.count
  let b ← p.count
  return (a + (if r.active then b else 0), p.placed - p.repurchased)

theorem class_denominator (o p : Shares) (r : Rights) (v t : Nat)
    (h : register o p r = some (v,t)) :
    4*p.placed ≤ o.placed+p.placed ∧ t = p.placed-p.repurchased := by
  simp [register,Shares.count] at h
  split at h <;> simp_all
  split at h <;> simp_all

theorem repayment (r : Rights) :
    {r with paidInFull := true : Rights}.active =
      (r.limitsRights || r.buybackMethod || r.reorganisation) := by simp [Rights.active]

structure Reduction where
  allHolders : Nat
  numerator : Nat
  denominator : Nat
  deriving Repr

inductive Session where
  | first
  | repeatOrdinary (properCall firstFailedForQuorum firstAbsenteeOnly : Bool)
      (lowerFraction : Option Reduction)
  | repeatFund (firstFailedForQuorum firstAbsenteeOnly : Bool)
  deriving Repr

structure Register where
  holders : Nat
  total : Nat
  presentHolders : Nat
  represented : Nat
  cast : Nat
  yes : Nat
  deriving Repr

def Register.sound (r : Register) : Bool :=
  decide (r.holders > 0 ∧ r.holders ≤ r.total ∧ r.presentHolders ≤ r.holders ∧
          r.presentHolders ≤ r.represented ∧ r.represented ≤ r.total ∧ r.cast ≤ r.represented ∧
          r.yes ≤ r.cast ∧ (r.presentHolders = 0 ↔ r.represented = 0) ∧
          (r.presentHolders = r.holders ↔ r.represented = r.total) ∧
          r.holders-r.presentHolders ≤ r.total-r.represented)

inductive Quorum where
  | invalid | soleOwner | noRepeat | procedure | checkCharter | enough | insufficient
  deriving Repr, DecidableEq

def attendance (r : Register) (s : Session) : Quorum :=
  if !r.sound then .invalid
  else if r.holders = 1 then .soleOwner
  else match s with
  | .first => if 2*r.represented ≥ r.total then .enough else .insufficient
  | .repeatFund failed postal =>
    if postal then .noRepeat else if !failed then .procedure
    else if r.presentHolders ≥ 500 then .enough else .insufficient
  | .repeatOrdinary proper failed postal lower =>
    if postal then .noRepeat else if !(proper && failed) then .procedure
    else match lower with
      | none => if 5*r.represented ≥ 2*r.total then .enough else .insufficient
      | some x =>
        if x.allHolders < r.holders ∨ x.denominator = 0 then .invalid
        else if x.allHolders < 10000 ∨ 20*x.numerator < 3*x.denominator ∨
            5*x.numerator ≥ 2*x.denominator then .checkCharter
        else if x.denominator*r.represented ≥ x.numerator*r.total then .enough else .insufficient

theorem first_quorum (r : Register) (v : r.sound = true) (h : r.holders ≠ 1) :
    attendance r .first = .enough ↔ 2*r.represented ≥ r.total := by simp [attendance,v,h]

theorem repeat_postal (r : Register) (p f : Bool) (c : Option Reduction) :
    attendance r (.repeatOrdinary p f true c) ≠ .enough ∧
    attendance r (.repeatFund f true) ≠ .enough := by
  simp [attendance]
  grind

theorem separate_registers :
    let r : Register := ⟨9999,10000,1499,1500,1500,1500⟩
    attendance r (.repeatOrdinary true true false (some ⟨9999,15,100⟩)) = .checkCharter ∧
    attendance r (.repeatOrdinary true true false (some ⟨10000,15,100⟩)) = .enough ∧
    attendance r (.repeatOrdinary true true false (some ⟨10000,151,1000⟩)) = .insufficient ∧
    attendance r (.repeatOrdinary true true false (some ⟨10000,0,0⟩)) = .invalid := by decide +kernel

inductive Motion where
  | charter | governanceCode | preemption | reorganise | shareCount | buybackMethod
  | perpetualBonds | agenda | exchange | splitPreferred | routine | boardElection
  deriving Repr, DecidableEq

/-- The two fund exceptions use differently worded descriptions in articles
36 and 45. The caller supplies their applicability independently. -/
def test (r : Register) (m : Motion) (converted : Bool) : Answer :=
  match m with
  | .governanceCode | .preemption | .reorganise | .shareCount | .buybackMethod =>
    tally .threeQuarters (if converted then r.represented else r.total) r.yes
  | .perpetualBonds => tally .majority r.total r.yes
  | .agenda => tally .majority r.represented r.yes
  | .boardElection => .wrongBase
  | _ => tally .majority r.cast r.yes

/-- The class tally is a subset of the same vote, not a second packet of
extra votes. Its denominator can include shares excluded from general voting. -/
structure ClassVote where
  placedNet : Nat
  eligible : Nat
  cast : Nat
  yes : Nat

def ClassVote.valid (p : ClassVote) (r : Register) : Bool :=
  decide (0 < p.placedNet ∧ p.eligible ≤ p.placedNet ∧ p.eligible ≤ r.total ∧
    p.yes ≤ p.cast ∧ p.cast ≤ p.eligible ∧ p.cast ≤ r.cast ∧ p.yes ≤ r.yes ∧
    p.cast-p.yes ≤ r.cast-r.yes ∧ r.cast-p.cast ≤ r.total-p.eligible)

inductive Decision where
  | checkAttendance | review | voteShort | classShort | veto | countsMet
  deriving Repr, DecidableEq

def motion (r : Register) (s : Session) (m : Motion) (converted exceptional limits veto : Bool)
    (cls : Option ClassVote) : Decision :=
  if attendance r s ≠ .enough then .checkAttendance
  else if exceptional || decide (m = .boardElection) then .review
  else match test r m converted with
    | .met =>
      if limits || decide (m = .splitPreferred) then
        match cls with
        | none => .review
        | some v =>
          if !v.valid r then .review
          else if 3*v.yes < 2*v.placedNet then .classShort
          else if veto then .veto else .countsMet
      else if veto then .veto else .countsMet
    | .shortBy _ => .voteShort
    | _ => .review

theorem qualified_impossible (r : Register) (small : 4*r.represented < 3*r.total)
    (v : r.sound = true) : test r .reorganise false ≠ .met := by
  simp only [Register.sound, decide_eq_true_eq] at v
  have bound : r.yes < (3*r.total + 3)/4 := by omega
  simp [test,tally,minimum,Nat.not_le.mpr bound]
  split <;> simp

theorem different_bases :
    let r : Register := ⟨100,100,60,60,55,29⟩
    attendance r .first = .enough ∧ test r .charter false = .met ∧
    test r .agenda false = .shortBy 2 ∧ test r .perpetualBonds false = .shortBy 22 ∧
    test r .reorganise false = .shortBy 46 := by decide +kernel

theorem preference_guard :
    let r : Register := ⟨100,100,80,80,80,60⟩
    motion r .first .exchange false false true false (some ⟨15,15,15,9⟩) = .classShort ∧
    motion r .first .exchange false false true false (some ⟨15,15,15,10⟩) = .countsMet ∧
    motion r .first .exchange false false true true (some ⟨15,15,15,10⟩) = .veto := by decide +kernel

end KzLaw.Meetings
