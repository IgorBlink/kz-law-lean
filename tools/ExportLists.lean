import KzLaw.Business

/-! Finite transition tables for the offline reader, computed by Lean.
For each scenario, the income class is supplied independently of eligibility.
The web app does not estimate tax classification from income alone. -/
open KzLaw KzLaw.Lists KzLaw.Business

def tag {α : Type} [Repr α] (a : α) : String :=
  (reprStr a |>.splitOn ".").getLast?.getD "?"

def facts : List Fact := [.missing,.no,.yes]

def main : IO Unit := do
  let kinds : List Kind := [.require,.forbid,.permit,.right,.contents,
      .competence,.member,.someOf,.every,.exemption]
  for k in kinds do
    for g in facts do
      for a in facts do
        IO.println s!"item,{tag k},{tag g},{tag a},{tag (k.read g a)}"
  for a in facts do
    for b in facts do
      IO.println s!"fold,every,{tag a},{tag b},{tag (allHold [a,b])}"
      IO.println s!"fold,someOf,{tag a},{tag b},{tag (someHold [a,b])}"
  for staff in ([.none,.temporary,.permanent] : List Staff) do
    for income in ([.sourceTaxed,.assessedByIndividual,.confirmedSpecial,.other,.uncertain] : List Income) do
      for energy in [false,true] do
        for high in [false,true] do
          let d := general Checks.mci (annualLimit Checks.mci + if high then 1 else 0) staff
          let e := exemption staff income energy
          IO.println s!"annual,{tag staff},{tag income},{energy},{high},{d},{tag e},{tag (readRegistration d e)}"
    for eligible in [false,true] do
      for high in [false,true] do
        let x := monthLimit Checks.mci + if high then 1 else 0
        let p := {examplePerson with staff := staff, procedureOK := eligible}
        IO.println s!"month,{tag staff},{eligible},{high},{fitsMonth Checks.mci x p}"
  IO.println s!"limits,{Checks.mci},{annualLimit Checks.mci},{monthLimit Checks.mci}"
