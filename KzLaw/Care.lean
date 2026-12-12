import KzLaw.Family
import KzLaw.Restrictions
import KzLaw.Kernel.Effect

/-! Conditional readings of the two definitions of a child without
parental care, orphanhood and the mentoring provisions. Nothing here
determines a person's legal status or confers an appointment. -/
namespace KzLaw.Care
open KzLaw.Acts KzLaw.Effect KzLaw.Restrictions
set_option maxHeartbeats 5000000

theorem locations :
    ["1/5","1/8","1/17"].all K1100000518.a1.live = true ∧
    ["0/1-1","0/2","0/8","0/8-1","0/8-2"].all Z020000345_.a1.live = true ∧
    ["1","2","3","3/1","3/2","3/3","3/4","3/5","3/6","3/7","3/8",
     "3/9","3/10","3/11","3/12","3/13","3/14"].all Z020000345_.«a28-2».live = true :=
  by decide +kernel

def parentAt (rows : List (Option Reading)) (i : Nat) : Option (String × String) := do
  let some r ← rows[i]? | none
  let e ← r.first.parent
  return (e.site.art.act,e.site.path)

theorem two_owners :
    parentAt R1.rows 64 = some ("K1100000518","1/8") ∧
    parentAt R23.rows 32 = some ("Z020000345_","0/2") := by decide +kernel

/-- Each parent is counted once. Unknown family structure is not treated
as evidence that a parent died. -/
def orphan (age parents deceased : Nat) : Option Bool :=
  if (parents = 1 ∨ parents = 2) ∧ deceased ≤ parents then
    some (decide (age < 18 ∧ parents = deceased))
  else none

theorem orphan_iff (y p d : Nat) :
    orphan y p d = some true ↔ Family.child y ∧ (p = 1 ∨ p = 2) ∧ d = p := by
  unfold orphan Family.child
  split <;> simp <;> omega

/-- Compare only the last additional condition. The caller has established
loss of care of the sole parent or both parents on a ground common to
both texts. A need for protection is an independent fact in this reading. -/
def rightsAct (age : Nat) (loss : Bool) : Bool := decide (age < 18) && loss
def familyCode (age : Nat) (loss needsProtection : Bool) : Bool :=
  rightsAct age loss && needsProtection

theorem extra_condition (y : Nat) (loss need : Bool) :
    rightsAct y loss ≠ familyCode y loss need ↔
      y < 18 ∧ loss = true ∧ need = false := by
  cases loss <;> cases need <;> simp [familyCode,rightsAct]

def recipient (age : Nat) (orphanhood loss atSchool : Bool) : Bool :=
  decide (10 ≤ age ∧ age < 18) && (orphanhood || loss) && atSchool

theorem recipient_iff (age : Nat) (o l s : Bool) :
    recipient age o l s = true ↔
      (10 ≤ age ∧ age < 18) ∧ (o = true ∨ l = true) ∧ s = true := by
  simp [recipient,and_assoc]

def identity (adult citizen : Bool) : Bool := adult && citizen
def listedBar (adult citizen : Bool) : Bool := !citizen && !adult

theorem standalone_gap (adult citizen : Bool) :
    ((!listedBar adult citizen) ≠ identity adult citizen) ↔ adult ≠ citizen := by
  cases adult <;> cases citizen <;> decide

theorem both_provisions (adult citizen : Bool) :
    (identity adult citizen && !listedBar adult citizen) = identity adult citizen := by
  cases adult <;> cases citizen <;> decide

/-- Article 1 uses the standard agreement. Article 28-2(1) specifies
unpaid service. Other grounds are evaluated separately. -/
def core (adult citizen standardAgreement unpaid : Bool) :=
  identity adult citizen && standardAgreement && unpaid && !listedBar adult citizen

theorem core_requires_all (a c s u : Bool) :
    core a c s u = true ↔ a = true ∧ c = true ∧ s = true ∧ u = true := by
  cases a <;> cases c <;> cases s <;> cases u <;> decide

def firstPublication := Date.ordinal ⟨2025,12,5⟩
def change := Date.ordinal ⟨2026,2,4⟩

theorem commencement :
    Trigger.start {published := some firstPublication} (.afterDays 60) = some change ∧
    Trigger.start {published := some (Date.ordinal ⟨2025,12,8⟩)} (.afterDays 60) =
      some (Date.ordinal ⟨2026,2,7⟩) ∧
    Date.ordinal ⟨2026,2,3⟩ < change ∧ change < Date.ordinal ⟨2026,3,5⟩ := by decide +kernel

/-- Only the point 7(2) edit is replayed. The old and new text of 10 and
12 must have separate evidence. Removal of 13 does not imply admission. -/
inductive Change where
  | original | replaced | absent
  deriving Repr, DecidableEq

def edition (amended : Bool) (n : Nat) : Change :=
  if n < 1 ∨ n > 14 ∨ (amended = true ∧ n = 13) then .absent
  else if amended = true ∧ (n = 10 ∨ n = 12) then .replaced
  else .original

def household (amended : Bool) : List Nat :=
  if amended then [4,5,6,10,12] else [4,5,6,10,12,13]

def affected (amended coResident : Bool) : List Nat :=
  if coResident then household amended
  else (List.range' 1 14).filter fun n => decide (edition amended n ≠ .absent)

theorem transition :
    affected true false = [1,2,3,4,5,6,7,8,9,10,11,12,14] ∧
    affected true true = [4,5,6,10,12] ∧
    (List.range' 1 14).filter (fun n => decide (edition true n = .replaced)) = [10,12] ∧
    affected (decide (change ≤ Date.ordinal ⟨2026,2,3⟩)) true = [4,5,6,10,12,13] ∧
    affected (decide (change ≤ Date.ordinal ⟨2026,2,4⟩)) true = [4,5,6,10,12] :=
  by decide +kernel

theorem no_deleted_item (h : Bool) : 13 ∉ affected true h := by cases h <;> decide

/-- Each applicable item is a separately assessed proposition. In particular
we do not infer the new text of 10 from evidence about old 10 or old 13. -/
def flagged (amended householdMember : Bool) (prior current : Nat → Bool) :=
  (affected amended householdMember).filter fun i =>
    match edition amended i with
    | .original => prior i
    | .replaced => current i
    | .absent => false

theorem changed_evidence :
    flagged true true (fun i => i == 13) (fun i => i == 10) = [10] ∧
    flagged true true (fun i => i == 13) (fun _ => false) = [] ∧
    flagged false true (fun i => i == 13) (fun _ => false) = [13] :=
  by decide +kernel

end KzLaw.Care
