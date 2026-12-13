import KzLaw.Obligations
import KzLaw.Kernel.Debt
import KzLaw.Acts.K940001000_.S0

namespace KzLaw.ObligationCases
open KzLaw.Obligation KzLaw.Obligations KzLaw.Exceptions KzLaw.Acts.K940001000_

noncomputable def debtSources : List Loc := [
  ⟨«a286»,"",none⟩, ⟨«a287»,"1",some 0⟩, ⟨«a287»,"2",some 1⟩,
  ⟨«a287»,"3",some 2⟩, ⟨«a288»,"",none⟩, ⟨«a289»,"2",some 1⟩]

theorem locations : debtSources.all (fun l => l.inForce && l.art.act == "K940001000_") = true :=
  by decide +kernel

def examples := [O0.b5[11], O0.b3[25], O0.b1[22]]

theorem source_selection :
    (examples.map fun e => (e.act,e.article,e.line)) =
      [("K1400000231","178",4179),("K1400000226","67",1119),("K030000477_","39",1551)] :=
  by decide +kernel

/-- Confirming all other facts here is a test input, not a factual assertion. -/
theorem three_questions :
    (examples.map fun e => declare e e.key true established established) =
      [some (.liable,false),some (.discharged,true),some (.discharged,false)] :=
  by decide +kernel

theorem separate_accounts :
    Debt.ceiling .agreedJoint true false 300000 3 300000 = some ⟨0,1⟩ ∧
    Debt.recourse true true 300000 3 = some ⟨300000,3⟩ ∧
    Debt.afterShortfall true true 300000 3 40000 = some ⟨260000,2⟩ :=
  by decide +kernel

end KzLaw.ObligationCases
