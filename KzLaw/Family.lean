import KzLaw.Checks
import KzLaw.Acts.K1100000518.S0
import KzLaw.Acts.K2300000224.S0
import KzLaw.Acts.Z970000094_.S0
import KzLaw.Acts.Z020000345_.S0
import KzLaw.Acts.Z1500000285.S0

/-! Ages in completed years. The main example is an initial award for a full month.
Inputs are assumed facts, not evidence. Rules on documentation, arrears, changes
during the month, suspension and termination are outside this model. -/
namespace KzLaw.Family
open KzLaw.Acts

theorem locations :
    K1100000518.a1.live "1/8" = true ∧ K1100000518.a1.live "1/17-3" = true ∧
    Z970000094_.a2.live "0/16" = true ∧ Z020000345_.a1.live "0/2" = true ∧
    Z020000345_.a1.live "0/9" = true ∧ Z020000345_.a1.live "0/10" = true ∧
    Z1500000285.a1.live "0/2" = true ∧ Z1500000285.a1.live "0/3" = true ∧
    ["1","2","3","4","8"].all K2300000224.a90.live = true ∧
    K2300000224.a91.live "1" = true := by decide +kernel

def child (years : Nat) : Prop := years < 18
def guardianshipAge (years : Nat) : Prop := years < 14
def trusteeshipAge (years : Nat) : Prop := 14 ≤ years ∧ years < 18
def youth (citizen : Bool) (years : Nat) : Prop := citizen = true ∧ 14 ≤ years ∧ years < 35

/-- Only the age clauses for children, not a determination of guardianship. -/
theorem agePartition (y : Nat) :
    (child y ↔ guardianshipAge y ∨ trusteeshipAge y) ∧
    ¬ (guardianshipAge y ∧ trusteeshipAge y) := by
  unfold child guardianshipAge trusteeshipAge
  omega

theorem youthChild (y : Nat) :
    (youth true y ∧ child y) ↔ trusteeshipAge y := by
  simp [youth,child,trusteeshipAge]
  omega

inductive Parents where
  | spouses (a b : Nat)
  | singleRaisingChild (years : Nat)
  | other

def youngFamily : Parents → Bool
  | .spouses a b => a < 35 && b < 35
  | .singleRaisingChild a => decide (a < 35)
  | .other => false

theorem youngBoundary :
    youngFamily (.spouses 34 34) = true ∧ youngFamily (.spouses 34 35) = false ∧
    youngFamily (.singleRaisingChild 34) = true ∧ youngFamily (.singleRaisingChild 35) = false :=
  by decide +kernel

inductive Status where
  | citizen | kandas | foreign (ratifiedTreatyCovers : Bool) | other

def applicant (permanentResident : Bool) (s : Status) : Bool :=
  permanentResident && match s with
    | .citizen | .kandas => true
    | .foreign covered => covered
    | .other => false

inductive Relation where
  | birth | adopted | ward | step | other

structure Member where
  id : Nat
  age : Nat
  livesTogether : Bool
  /-- On a qualifying full-time programme, before graduation. -/
  studying : Bool := false
  relation : Relation := .birth
  otherHousehold : Bool := false
  rightsRestrictedOrRemoved : Bool := false
  stateMaintained : Bool := false

def Member.student (c : Member) : Bool :=
  decide (18 ≤ c.age) && decide (c.age < 23) && c.studying

/-- Literal co-residence condition read in isolation, without art. 90(8). -/
def Member.general (c : Member) : Bool :=
  c.livesTogether && (decide (c.age < 18) || c.student)

/-- Arts. 90(3–4). Assume the no-double-count clause applies to the
whole list and full public maintenance removes the child from this count. -/
def Member.allowed (c : Member) : Bool :=
  (match c.relation with | .other => false | _ => true) &&
  !c.otherHousehold && !c.rightsRestrictedOrRemoved && !c.stateMaintained

def Member.counted (c : Member) : Bool :=
  c.allowed && (c.general || c.student)

/-- Characterize exactly when the co-residence exception changes the answer. -/
theorem exception_iff (c : Member) :
    (c.counted = true ∧ (c.allowed && c.general) = false) ↔
    (c.allowed = true ∧ c.student = true ∧ c.livesTogether = false) := by
  unfold Member.counted Member.general
  cases c.allowed <;> cases c.student <;> cases c.livesTogether <;> simp

theorem ageLimit (c : Member) (h : c.counted = true) : c.age < 23 := by
  simp only [Member.counted,Member.general,Member.student,Bool.or_eq_true,
    Bool.and_eq_true,decide_eq_true_eq] at h
  omega

/-- Hundredths of one MCI. Zero encodes the below-four branch for arithmetic only. -/
def rate (k : Nat) : Nat :=
  if k < 4 then 0 else if k ≤ 7 then 1603 + 401 * (k - 4) else 400 * k

theorem amounts :
    [3,4,5,6,7,8,9].map rate = [0,1603,2004,2405,2806,3200,3600] := by decide +kernel

theorem monotone {n m : Nat} (h : n ≤ m) : rate n ≤ rate m := by
  unfold rate
  repeat' first | omega | split

theorem stepAmount (n : Nat) (h : 4 ≤ n) :
    rate (n+1) - rate n = if n < 7 then 401 else if n = 7 then 394 else 400 := by
  unfold rate
  repeat' first | omega | split

inductive Assessment where
  | duplicate | outsideScope | belowFour | amount (hundredthsMCI : Nat)
  deriving DecidableEq, Repr

def benefit (resident : Bool) (s : Status) (cs : List Member) : Assessment :=
  if !(applicant resident s) then .outsideScope
  else if (cs.map Member.id).Nodup then
    let n := (cs.filter Member.counted).length
    if n < 4 then .belowFour else .amount (rate n)
  else .duplicate

theorem eligible_iff (r : Bool) (s : Status) (cs : List Member) (k : Nat) :
    benefit r s cs = .amount k ↔
    applicant r s = true ∧ (cs.map Member.id).Nodup ∧
    4 ≤ (cs.filter Member.counted).length ∧ k = rate (cs.filter Member.counted).length := by
  unfold benefit
  dsimp only
  split
  · simp_all
  · split
    · split <;> simp_all [Nat.not_lt]
      · omega
      · exact eq_comm
    · simp_all

def family (years : Nat) (student : Bool) : List Member :=
  [{id:=1,age:=5,livesTogether:=true},{id:=2,age:=9,livesTogether:=true},
   {id:=3,age:=14,livesTogether:=true},{id:=4,age:=years,livesTogether:=false,studying:=student}]

theorem livingAway :
    ((family 22 true).filter Member.general).length = 3 ∧
    benefit true .citizen (family 17 true) = .belowFour ∧
    benefit true .citizen (family 18 true) = .amount 1603 ∧
    benefit true .citizen (family 22 true) = .amount 1603 ∧
    benefit true .citizen (family 23 true) = .belowFour ∧
    benefit true .citizen (family 22 false) = .belowFour ∧
    benefit true (.foreign false) (family 22 true) = .outsideScope ∧
    benefit true (.foreign true) (family 22 true) = .amount 1603 ∧
    benefit true .kandas (family 22 true ++ family 22 true) = .duplicate := by decide +kernel

/-- Gross amount in hundredths of tenge at a given MCI, before rounding. -/
def gross (mci n : Nat) : Nat := mci * rate n

theorem gross2026 :
    [4,5,6,7,8].map (gross KzLaw.Checks.mci) =
    [6932975,8667300,10401625,12135950,13840000] := by decide +kernel

end KzLaw.Family
