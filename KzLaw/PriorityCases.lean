import KzLaw.PriorityData

/-! Controlled comparisons of priority and repeal rules. Examples assume
each amount is established separately. No payment advice is implied. -/
namespace KzLaw.PriorityCases
open KzLaw.Priority KzLaw.Effect KzLaw.Acts
set_option maxRecDepth 6000
set_option maxHeartbeats 6000000

theorem general_date :
    Trigger.start {published:=some (Date.mk 2026 1 17).ordinal} (.afterDays 60) =
      some marchDay.ordinal ∧
    Trigger.start {} (.afterDays 60) = none ∧
    reached .march ⟨2026,3,18⟩ = some false ∧ reached .march marchDay = some true ∧
    reached .july ⟨2026,6,30⟩ = some false ∧ reached .july julyDay = some true ∧
    reached .january ⟨2026,12,31⟩ = some false ∧ reached .january januaryDay = some true := by
  decide +kernel

theorem older_contract :
    regime ⟨2026,1,1⟩ ⟨2026,3,18⟩ = .earlier ∧
    regime ⟨2026,1,1⟩ marchDay = .uncertain ∧
    regime ⟨2026,1,1⟩ ⟨2026,3,20⟩ = .newLaw ∧
    regime marchDay marchDay = .newLaw ∧
    regime ⟨2026,4,1⟩ ⟨2026,3,20⟩ = .invalid := by decide +kernel

theorem later_relation (contract event : Date)
    (hc : contract.valid = true) (he : event.valid = true)
    (h₁ : contract.ordinal < marchDay.ordinal) (h₂ : marchDay.ordinal < event.ordinal) :
    regime contract event = .newLaw := by
  have le := Nat.not_lt.mpr (Nat.le_of_lt (Nat.lt_trans h₁ h₂))
  simp [regime,hc,he,le,Nat.not_le.mpr h₁,Nat.not_lt.mpr (Nat.le_of_lt h₂),h₂]

theorem three_dates_in_one_article :
    ["4","4/1","4/6","7-2"].all Z950002444_.a50.live = true ∧
    classify "50" "" = .mixed ∧ classify "50" "4" = .mixed ∧
    classify "50" "4/1" = .march ∧ classify "50" "4/6" = .july ∧
    classify "50" "7-2" = .january ∧ reached (classify "50" "4") julyDay = none := by
  decide +kernel

theorem ordered_counts :
    (Z950002444_.act.arts.flatMap labels).length = 1686 ∧
    (Z950002444_.act.arts.flatMap labels).count .january = 86 ∧
    (Z950002444_.act.arts.flatMap labels).count .july = 204 ∧
    (Z950002444_.act.arts.flatMap labels).count .march = 1329 := by decide +kernel

theorem repeated_occurrences :
    (Loc.mk Z950002444_.a34 "7-1/3" (some 28)).inForce = true ∧
    (Loc.mk Z950002444_.a34 "7-1/3" (some 35)).inForce = true ∧
    (order (oldOrdinary 90))[2]? = some .penalty ∧
    (order (oldOrdinary 91))[2]? = some .principal ∧
    (order .newBank)[2]? = some .penalty := by decide +kernel

/-- 1/10,000 units of the amount input. This is the separate daily
upper bound in Article 58(18) only. No compounding or rounding. -/
def daily (overdue day : Nat) : Option Nat :=
  if day == 0 then none else some (overdue * (if day ≤ 90 then 50 else 3))

/-- Separate 10% limit in a supplied contract year. Applying it to a
particular set of charges requires a scope decision outside the model. -/
def yearRoom (loan charged : Nat) : Nat := loan * 1000 - charged * 10000

theorem no_room (loan charged : Nat) : yearRoom loan charged = 0 ↔ loan ≤ charged*10 := by
  unfold yearRoom
  omega

theorem independent_cutoffs :
    daily 100000 90 = some 5000000 ∧ daily 100000 91 = some 300000 ∧
    yearRoom 500000 49990 = 100000 ∧
    afterCutoff false 90 = false ∧ afterCutoff false 91 = true ∧
    afterCutoff true 180 = false ∧ afterCutoff true 181 = true := by decide +kernel

def sample : Bucket → Nat
  | .overduePrincipal => 30000
  | .overdueInterest => 10000
  | .penalty => 8000
  | .principal => 20000
  | .interest => 5000
  | _ => 0

theorem disjoint_outcomes :
    (allocate .newBank 50000 sample).map Prod.snd = [30000,10000,8000,2000,0,0,0] ∧
    (allocate .oldLate 50000 sample).map Prod.snd = [30000,10000,10000,0,0,0,0] ∧
    difference 50000 40000 8000 25000 = 8000 ∧
    difference 40000 40000 8000 25000 = 0 ∧ difference 73000 40000 8000 25000 = 0 := by
  decide +kernel

theorem scope_conditions :
    shortfall .newBank 50000 sample true false = true ∧
    shortfall .newBank 73000 sample true false = false ∧
    shortfall .newBank 50000 sample false false = false ∧
    shortfall .micro 50000 sample true false = true ∧
    shortfall .micro 50000 sample true true = false ∧
    order .taxDebt = [.tax,.lateCharge,.fine] ∧
    order .customsDebt = [.customs,.lateCharge] := by decide +kernel

end KzLaw.PriorityCases
