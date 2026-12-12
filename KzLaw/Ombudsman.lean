import KzLaw.VersionCases
import KzLaw.Acts.Z030000474_

/-! Act 259-VIII, article 1(25)(19). Numbering includes the introductory
line and the headings. The two captured editions are witnesses to wording,
not a reconstruction of what a reader knew on any historical date. -/
namespace KzLaw.Ombudsman
open KzLaw.Effect KzLaw.VersionCases
set_option maxHeartbeats 5000000
set_option maxRecDepth 5000

inductive Edition where
  | julyKK | septemberRU | amended
  deriving DecidableEq, Repr

inductive Start where
  | outside | general | july | january | both
  deriving DecidableEq, Repr

def early (e : Edition) (n : Nat) : Prop :=
  n = 5 ∨ (13 ≤ n ∧ n ≤ 28) ∨ n = 78 ∨ (e ≠ .julyKK ∧ n = 136)

def deferred (e : Edition) (n : Nat) : Prop :=
  40 ≤ n ∧ n ≤ 220 ∧ (e ≠ .amended ∨ (n ≠ 78 ∧ n ≠ 136))

instance (e : Edition) (n : Nat) : Decidable (early e n) := by unfold early; infer_instance
instance (e : Edition) (n : Nat) : Decidable (deferred e n) := by unfold deferred; infer_instance

def start (e : Edition) (n : Nat) : Start :=
  if n = 0 ∨ n > 222 then .outside
  else if early e n then (if deferred e n then .both else .july)
  else if deferred e n then .january else .general

theorem unique_after (n : Nat) : ¬ (early .amended n ∧ deferred .amended n) := by
  simp [early, deferred]
  omega

theorem exact_before (n : Nat) :
    (early .julyKK n ∧ deferred .julyKK n ↔ n = 78) ∧
    (early .septemberRU n ∧ deferred .septemberRU n ↔ n = 78 ∨ n = 136) := by
  simp [early, deferred]
  omega

theorem unchanged_elsewhere (n : Nat) (a : n ≠ 78) (b : n ≠ 136) :
    start .septemberRU n = start .amended n := by simp [start, early, deferred, a, b]

theorem late_set :
    (List.range' 1 222).filter (fun n => decide (deferred .amended n)) = later := by
  decide +kernel

theorem edges :
    [0,39,40,77,78,79,135,136,137,220,221,222,223].map (start .amended) =
    [.outside,.general,.january,.january,.july,.january,.january,.july,.january,
     .january,.general,.general,.outside] := by decide +kernel

theorem chronology :
    Trigger.start {published := some (Date.ordinal ⟨2026,1,17⟩)} (.afterDays 60) =
      some (Date.ordinal ⟨2026,3,19⟩) ∧
    Date.ordinal ⟨2026,6,30⟩ < Date.ordinal ⟨2026,7,1⟩ ∧
    Date.ordinal ⟨2026,7,1⟩ < publication ∧
    Trigger.start {published := some publication} (.afterDays 60) = some activated :=
  by decide +kernel

/-- The inserted text is separate evidence. The September target has no such
numbered nodes in the structural model. -/
theorem snapshot :
    Acts.Z030000474_.«a15-33».has "5/4" = false ∧
    Acts.Z030000474_.«a15-33».has "12/3" = false ∧
    start .amended 181 = .january ∧ start .amended 212 = .january := by decide +kernel

/-- Article 15-33(5). Record each applicable ground independently. -/
structure Intake where
  outsideScope : Bool
  courtAccepted : Bool
  finalAct : Bool
  enforcementInscription : Bool
  priorProof : Bool
  repeated : Bool
  newFacts : Bool

def hits (flags : List Bool) : List Nat :=
  (List.range flags.length).filterMap fun i => if flags[i]?.getD false then some (i+1) else none

def intake (x : Intake) : List Nat :=
  hits [x.outsideScope, x.courtAccepted || x.finalAct || x.enforcementInscription,
        !x.priorProof, x.repeated && !x.newFacts]

theorem repeat_rule (x : Intake) :
    4 ∈ intake x ↔ x.repeated = true ∧ x.newFacts = false := by
  unfold intake hits
  rw [List.mem_filterMap]
  constructor
  · rintro ⟨i, _, h⟩
    split at h
    · simp at h
      subst i
      have e : (x.repeated && !x.newFacts) = true := ‹_ = true›
      simpa using e
    · contradiction
  · intro h
    exact ⟨3, by simp, by simp [h.1,h.2]⟩

theorem other_ground :
    intake ⟨false,true,false,false,false,true,true⟩ = [2,3] ∧
    intake ⟨false,true,false,false,false,true,false⟩ = [2,3,4] := by decide +kernel

/-- Article 15-33(12). A ground identified while reviewing the complaint
is a separate input. This does not presume every intake bar was identified. -/
structure Review where
  outsideScopeFound : Bool
  satisfiedBeforeEnd : Bool
  applicantMissedDeadline : Bool
  settled : Bool
  outsideProcedureNoDecision : Bool
  noBreachFound : Bool
  deathOrMissingDeclaration : Bool
  providerLiquidated : Bool

def stops (x : Review) : List Nat :=
  hits [x.outsideScopeFound, x.satisfiedBeforeEnd, x.applicantMissedDeadline,
        x.settled, x.outsideProcedureNoDecision, x.noBreachFound,
        x.deathOrMissingDeclaration, x.providerLiquidated]

/-- Consequences turn on the cited basis of termination, not merely on
facts supplied. A permission to refile does not guarantee acceptance. -/
structure Consequences where
  noticeWorkdays : Nat
  mayRefileWithMaterials : Bool
  mayRecommend : Bool
  deriving DecidableEq, Repr

def result (x : Review) (basis : Nat) : Option Consequences :=
  if basis ∈ stops x then some ⟨2, basis == 3, basis == 5 || basis == 6⟩ else none

theorem must_match (x : Review) (n : Nat) :
    (result x n).isSome = true ↔ n ∈ stops x := by
  unfold result
  split <;> simp_all

theorem refile (x : Review) (n : Nat) (c : Consequences)
    (h : result x n = some c) :
    c.noticeWorkdays = 2 ∧ (c.mayRefileWithMaterials = true ↔ n = 3) ∧
    (c.mayRecommend = true ↔ n = 5 ∨ n = 6) := by
  unfold result at h
  split at h
  · simp only [Option.some.injEq] at h
    subst c
    simp
  · contradiction

theorem separate_permissions :
    let x : Review := ⟨false,false,true,false,false,true,false,false⟩
    stops x = [3,6] ∧ result x 3 = some ⟨2,true,false⟩ ∧
    result x 6 = some ⟨2,false,true⟩ ∧ result x 4 = none := by decide +kernel

end KzLaw.Ombudsman
