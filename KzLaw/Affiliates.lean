import KzLaw.OccurrenceData

/-! Conditional readings of Article 12-1, Act 220-I.
The two provisions printed as point 2 have different functions.
Inputs describe a single candidate in relation to a fixed partnership.
Facts about other persons must be supplied independently. -/
namespace KzLaw.Affiliates
open KzLaw.Occurrences

noncomputable def article := KzLaw.Acts.Z980000220_.«a12-1»

theorem layout : article.status = .inForce ∧
    article.subs = (["1", "2", "2/1", "2/2", "2/3", "2/4", "2/5", "2/6",
      "2/7", "2/8", "2/9", "2/10", "2/11", "2"].map fun x => (x, .inForce)) ∧
    liveAt "2" article.subs 0 = [1, 13] := by decide +kernel

theorem source : (KzLaw.OccurrenceData.G12.data[3]?.map fun g =>
    (g.art.act, g.art.num, g.path, g.places.map fun x => (x.index, x.line))) =
    some ("Z980000220_", "12-1", "2", [(1,179), (13,203)]) := by decide +kernel

/-- The referenced categories belong to one independently verified
counterparty. Zero indicates no supplied category. -/
structure Facts where
  legalEntity : Bool := false
  stateSupervisorInScope : Bool := false
  determines : Bool := false
  influences : Bool := false
  founder : Bool := false
  participant : Bool := false
  relativeOf : Nat := 0
  spouseOf : Nat := 0
  spouseRelativeOf : Nat := 0
  officer : Bool := false
  officerOfEntity : Nat := 0
  controlledByMemberOrOfficer : Bool := false
  memberOrOfficerLargeShareholder : Bool := false
  memberOrOfficerPropertyRight : Bool := false
  partnershipLargeShareholder : Bool := false
  partnershipPropertyRight : Bool := false
  itemSixLargeShareholder : Bool := false
  itemSixPropertyRight : Bool := false
  commonController : Bool := false
  agreement : Bool := false
  decisionRight : Bool := false
  stakeInEntity : Nat := 0
  qualifyingPart : Nat := 0
  total : Nat := 0
  otherLaw : Bool := false
  deriving Inhabited

/-- Point 1 and the second point 2 are tested separately. -/
def general (f : Facts) : Bool :=
  !f.stateSupervisorInScope && (f.determines || f.influences)
def control (f : Facts) := f.determines

def kin (n : Nat) := [1,3,9].contains n

/-- One holding in one legal entity. The numerator is a verified,
deduplicated amount held alone or together with affiliates. -/
def stake (category part total : Nat) : Bool :=
  [1,4,5,6,7,8,9,11].contains category && 0 < total &&
  part ≤ total && total ≤ 10 * part

def grounds (f : Facts) : List Bool :=
  [f.founder || f.participant,
   !f.legalEntity && (kin f.relativeOf || kin f.spouseOf || kin f.spouseRelativeOf),
   !f.legalEntity && (f.officer || [1,4,5,6,7,8,9,10,11].contains f.officerOfEntity),
   f.legalEntity && f.controlledByMemberOrOfficer,
   f.legalEntity && (f.memberOrOfficerLargeShareholder || f.memberOrOfficerPropertyRight),
   f.legalEntity && (f.partnershipLargeShareholder || f.partnershipPropertyRight),
   f.legalEntity && (f.itemSixLargeShareholder || f.itemSixPropertyRight),
   f.legalEntity && f.commonController,
   f.agreement && f.decisionRight,
   stake f.stakeInEntity f.qualifyingPart f.total,
   f.otherLaw]

def listed (f : Facts) := (grounds f).any id

theorem count (f : Facts) : (grounds f).length = 11 := rfl

theorem exact_cut (n p t : Nat) :
    stake n p t = true ↔ n ∈ [1,4,5,6,7,8,9,11] ∧ 0 < t ∧ p ≤ t ∧ t ≤ 10*p := by
  simp only [stake, Bool.and_eq_true, List.contains_iff_mem, decide_eq_true_eq, and_assoc]

theorem boundary :
    stake 6 99 1000 = false ∧ stake 6 100 1000 = true ∧
    stake 10 100 1000 = false ∧ stake 6 0 0 = false ∧
    stake 6 1001 1000 = false := by decide +kernel

theorem influence :
    general {influences := true} = true ∧ control {influences := true} = false ∧
    general {influences := true, stateSupervisorInScope := true} = false := by decide +kernel

theorem list_only :
    listed {participant := true} = true ∧ control {participant := true} = false :=
  by decide +kernel

theorem determination_only :
    listed {determines := true} = false ∧ control {determines := true} = true ∧
    general {determines := true} = true := by decide +kernel

theorem contract (f : Facts) :
    (grounds f)[8]? = some true ↔ f.agreement = true ∧ f.decisionRight = true := by
  change some (f.agreement && f.decisionRight) = some true ↔ _
  simp

end KzLaw.Affiliates
