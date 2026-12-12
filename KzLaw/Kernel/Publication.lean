import KzLaw.Kernel.Effect
import KzLaw.Acts.Z1600000480

/-! Separate the tests of arts. 11, 34, 35-1, 37, 42 (archived edition).
The identity and temporal applicability of the edition are inputs. Newspaper
metadata is never treated as evidence of the first *official* publication. -/
namespace KzLaw.Publication
open KzLaw.Acts.Z1600000480 Effect
set_option maxHeartbeats 4000000
set_option maxRecDepth 6000

theorem locations :
    ["2/6","2/7","2/8","2/9"].all a7.live ∧
    ["1","2","3"].all a11.live ∧ a34.live "3" ∧
    ["1","2","2/1","2/2","3","3/1","3/2","3/3","3/4","3/4-1","3/4-2","3/5","5"].all «a35-1».live ∧
    ["1","3","6"].all a37.live ∧ ["1","2"].all a42.live := by decide +kernel

inductive Route where
  | pending | special | direct | priorRules | transition | combined
  deriving Repr, DecidableEq

/-- All flags require findings, including an *explicit* need for a supplement.
A mention of a source in a sentence never sets this flag automatically. -/
def route (operational different explicitNeed adopted ready : Bool) : Route :=
  if !operational then .pending else if different then .special
  else if !explicitNeed then .direct else if !adopted then .priorRules
  else if !ready then .transition else .combined

theorem direct (op ex need adopted ready : Bool) :
    route op ex need adopted ready = .direct ↔ op ∧ ex = false ∧ need = false := by
  cases op <;> cases ex <;> cases need <;> cases adopted <;> cases ready <;> decide

theorem combined (op ex need adopted ready : Bool) :
    route op ex need adopted ready = .combined ↔ op ∧ ex = false ∧ need ∧ adopted ∧ ready := by
  cases op <;> cases ex <;> cases need <;> cases adopted <;> cases ready <;> decide

/-- Article 7(2) subpoint, already classified by the reader. -/
structure Registration where
  subpoint : String
  secret : Bool := false
  interaction : Bool := false
  reachesThird : Bool := false
  statusAndPowers : Bool := false
  fromStandard : Bool := false
  addsNorms : Bool := false
  maslikhatBudget : Bool := false
  listedEmergency : Bool := false
  justiceList : Bool := false

def needs (r : Registration) : Bool :=
  ["6","7","8","9"].contains r.subpoint &&
  !(r.secret || (r.interaction && !r.reachesThird) || r.statusAndPowers ||
    (r.fromStandard && !r.addsNorms) || r.maslikhatBudget || r.listedEmergency || r.justiceList)

theorem exceptions :
    needs {subpoint:="6", interaction:=true} = false ∧
    needs {subpoint:="6", interaction:=true, reachesThird:=true} = true ∧
    needs {subpoint:="8", fromStandard:=true} = false ∧
    needs {subpoint:="8", fromStandard:=true, addsNorms:=true} = true ∧
    needs {subpoint:="9", maslikhatBudget:=true} = false := by decide +kernel

def steps (agreed review entered numbered : Bool) : Bool :=
  agreed && review && entered && numbered

/-- These are necessary tests only. The signature branch takes the already
established fact "after signature". None means insufficient evidence. -/
def forceTest (r : Registration) (afterSignature : Option Bool)
    (registered : Option Nat) (day : Nat) : Option Bool :=
  if needs r then registered.map fun d => decide (d ≤ day) else afterSignature

theorem registration_boundary (r : Registration) (h : needs r = true) (s : Option Bool) (d : Nat) :
    forceTest r s none d = none ∧ forceTest r s (some d) d = some true ∧
    forceTest r s (some (d+1)) d = some false := by simp [forceTest,h]

/-- No inference from missing data to a *finding* of failure to register. -/
def cancelDuty (r : Registration) (failureEstablished : Bool) := needs r && failureEstablished

def necessary (competence touchesCitizens official : Bool) :=
  competence && (!touchesCitizens || official)

theorem necessary_rights (c : Bool) : necessary c true false = false := by simp [necessary]

def informal (official : Option Nat) (day : Nat) : Option Bool :=
  official.map fun d => decide (d < day)

/-- Only for a pair of independently verified first official dates, when
art. 37(3) applies. This tests simultaneity at day precision. -/
def pair (force ru kk : Nat) : Bool := decide (ru = kk ∧ force < ru ∧ ru ≤ force + 30)

theorem limits (d : Nat) :
    pair d d d = false ∧ pair d (d+1) (d+1) ∧ pair d (d+30) (d+30) ∧
    pair d (d+31) (d+31) = false ∧ pair d (d+1) (d+2) = false := by
  simp [pair] <;> omega

def earlier (header stamp : Option Nat) : Bool :=
  match header, stamp with
  | some h, some s => decide (s < h)
  | _, _ => false

def hypothetical (header stamp : Option Nat) (t : Trigger) : Option Nat :=
  if earlier header stamp then none
  else match t with
  | .publication | .afterDays _ => t.start {published:=stamp}
  | _ => none

theorem no_prior (h s : Nat) (t : Trigger) (hs : s < h) :
    hypothetical (some h) (some s) t = none := by simp [hypothetical,earlier,hs]

theorem shift (s days delta : Nat) :
    hypothetical none (some (s+delta)) (.afterDays days) =
      (hypothetical none (some s) (.afterDays days)).map (· + delta) := by
  simp [hypothetical,earlier,Trigger.start] <;> omega

/-- One issue cannot have both dates if it has a single issue day.
This is an inconsistency in the input fields, not an adjudication of the date. -/
theorem no_day (a b : Nat) (different : a ≠ b) : ¬ ∃ d, d = a ∧ d = b := by
  rintro ⟨_,rfl,rfl⟩
  exact different rfl

def day257 := Date.ordinal ⟨2014,12,3⟩
def day259 := Date.ordinal ⟨2014,11,25⟩
def header259 := Date.ordinal ⟨2014,11,28⟩

theorem issue237 : day257 = day259 + 8 ∧ header259 = day259 + 3 ∧
    ¬ ∃ d, d = day257 ∧ d = day259 := by
  exact ⟨by decide +kernel,by decide +kernel,no_day _ _ (by decide +kernel)⟩

theorem invalid_day : Date.valid ⟨2025,1,110⟩ = false := by decide +kernel
end KzLaw.Publication
