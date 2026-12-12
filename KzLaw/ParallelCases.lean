import KzLaw.ParallelData
import KzLaw.Acts.Z030000440_.S0
import KzLaw.Acts.Z030000444_.S0
import KzLaw.Acts.K2000000350.S0

namespace KzLaw.ParallelCases
open Parallel ParallelData

-- Locations in the Russian structural snapshot. The paired Kazakh evidence
-- and the separate amending act are bound in results/parallel_sources.csv.
def aimPaths (s : Art) : List Loc :=
  [⟨s,"3",some 2⟩,⟨s,"3/1",some 3⟩,⟨s,"3/2",some 4⟩]

theorem sites :
    (aimPaths Acts.Z030000440_.«a4» ++ aimPaths Acts.Z030000444_.«a4» ++
     ([⟨Acts.K2000000350.«a11»,"2",some 1⟩,⟨Acts.K2000000350.«a47»,"2/5",some 10⟩] : List Loc)).all
       Loc.inForce = true := by decide +kernel

theorem amendment :
    compareBlock rus_auditors rus_item18 rus_item19 = .neighbor ∧
    compareBlock kaz_auditors kaz_item18 kaz_item19 = .assigned ∧
    compareBlock rus_carriers rus_item19 rus_item18 = .assigned ∧
    compareBlock kaz_carriers kaz_item19 kaz_item18 = .assigned := by decide +kernel

theorem all_three :
    rus_auditors = rus_carriers ∧ rus_auditors.lead ≠ rus_item18.lead ∧
    rus_auditors.first ≠ rus_item18.first ∧ rus_auditors.second ≠ rus_item18.second ∧
    kaz_auditors.lead ≠ kaz_item19.lead ∧ kaz_auditors.first ≠ kaz_item19.first ∧
    kaz_auditors.second ≠ kaz_item19.second := by decide +kernel

/-- This compares only the stated objectives in Art. 4(3). The inputs are
fully qualified facts. A match cannot establish insurance coverage or payment. -/
structure Loss where
  auditProperty : Bool
  passengerLife : Bool
  passengerHealth : Bool
  passengerProperty : Bool

def objective (text item18 item19 : Block) (e : Loss) : Option Bool :=
  match compareBlock text item18 item19 with
  | .assigned => some e.auditProperty
  | .neighbor => some (e.passengerLife || e.passengerHealth || e.passengerProperty)
  | _ => none

theorem different_scope (e : Loss) :
    objective rus_auditors rus_item18 rus_item19 e ≠
      objective kaz_auditors kaz_item18 kaz_item19 e ↔
    (e.passengerLife || e.passengerHealth || e.passengerProperty) ≠ e.auditProperty := by
  simp only [objective,amendment.1,amendment.2.1,ne_eq,Option.some.injEq]

theorem audit_only :
    let e : Loss := ⟨true,false,false,false⟩
    objective rus_auditors rus_item18 rus_item19 e = some false ∧
    objective kaz_auditors kaz_item18 kaz_item19 e = some true := by decide +kernel

theorem no_repair_by_reordering :
    compareBlock ⟨rus_auditors.lead,rus_auditors.second,rus_auditors.first⟩
      rus_item18 rus_item19 = .other := by decide +kernel

/-- Require both the object of the rule and the explicit agreement or
adaptation predicate. Both routes use the source-bound operator. -/
def qualified (p : Pair) (k : Nat) (scope : Bool) (x y extra : Option Bool) : Option Bool :=
  if scope && p.key == k && p.valid then eval .together (solve p k true x y) extra else none

theorem requires_extra (p : Pair) (k : Nat) (s : Bool) (x y z : Option Bool)
    (h : qualified p k s x y z = some true) :
    z = some true ∧ (x = some true ∨ y = some true) := by
  unfold qualified at h
  split at h
  · rename_i q
    simp only [Bool.and_eq_true,beq_iff_eq] at q
    simp only [solve,← q.1.2,q.2,beq_self_eq_true,Bool.and_self,ite_true] at h
    revert h
    clear q
    generalize x = a; generalize y = b; generalize z = c
    cases a <;> cases b <;> cases c <;>
      repeat' first | (rename_i v; cases v) | (intro h; contradiction) | decide
  · contradiction

theorem article11 :
    eval .inclusive (some true) (some false) = some true ∧
    eval .together (some true) (some false) = some false ∧
    eval .unresolved (some true) (some false) = none := by decide


def crew (a b c : Option Bool) : Option Bool :=
  batch11[25]?.bind fun p => qualified p 0x47cafb8dfaf62a79f74b585c840ce416633338587154f1bb58677f170c367a9f true a b c

theorem crew_test :
    crew (some true) (some false) (some true) = some true ∧
    crew (some false) (some true) (some true) = some true ∧
    crew (some true) (some true) (some false) = some false ∧
    crew (some true) none none = none := by decide +kernel

def film (a b c : Option Bool) : Option Bool :=
  batch20[1]?.bind fun p => qualified p 0x72819e13c4ad61993e02e7e31f5b10bb3b4f115fdf0ef8123a2bd5aa633dcc26 true a b c

theorem film_test :
    film (some true) (some false) (some true) = some true ∧
    film (some false) (some true) (some true) = some true ∧
    film (some true) (some true) (some false) = some false ∧
    film (some true) none none = none := by decide +kernel

end KzLaw.ParallelCases
