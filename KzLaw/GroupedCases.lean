import KzLaw.Grouped
import KzLaw.InsuranceReferences
import KzLaw.ProcedureCases

namespace KzLaw.GroupedCases
open Grouped Exceptions

/-- Tie the two independent bilingual transcriptions to the general reader.
Any change in the batch or order of the targets requires fresh checking. -/
def insurance := G18.b5[11]
def trainees := G22.b6[0]
def land := G0.b0[17]

theorem insurance_matches :
    (insurance.act,insurance.article,insurance.path,insurance.idx,insurance.line) =
      ("Z000000126_","48","7-1",some 22,3209) ∧
    insurance.targets = (InsuranceReferences.items.map fun t =>
      ⟨t.article,t.path,t.atIndex,if t.atIndex.isSome then .live else .articleRemoved⟩) ∧
    insurance.role = .disapply ∧ eligible insurance = false := by decide +kernel

theorem no_complete_exclusion (k : Nat) (m : Option Mode) (s : Evidence)
    (f : List (Destination × Evidence)) : evaluate insurance k m s f = none := by
  have h := insurance_matches.2.2.2
  simp [evaluate,h]

theorem trainee_matches :
    (trainees.act,trainees.article,trainees.path,trainees.idx,trainees.line) =
      ("Z1100000380","11","9",some 8,471) ∧
    trainees.targets = (ProcedureCases.targets.map fun t =>
      ⟨t.article,t.path,some t.index,.live⟩) ∧ eligible trainees = false := by decide +kernel

def ordinary (m : Mode) (first : Evidence) : Option (Effect × Evidence) :=
  evaluate land land.key (some m) established (land.targets.map fun t =>
    (t, if t.article == "13" then first else rejected))

theorem land_addresses :
    (land.act,land.article,land.path) = ("K030000442_","17","0/1") ∧
    land.targets.map (·.article) = ["13","16","18","19"] ∧
    land.role = .exception := by decide +kernel

theorem sensitivity :
    ordinary .someOf rejected = some (.ordinary,established) ∧
    ordinary .someOf unknown = some (.ordinary,unknown) ∧
    ordinary .someOf disputed = some (.ordinary,disputed) ∧
    ordinary .someOf established = some (.ordinary,rejected) ∧
    ordinary .every established = some (.ordinary,established) := by decide +kernel

end KzLaw.GroupedCases
