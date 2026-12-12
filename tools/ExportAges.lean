import KzLaw.AgeCases
open KzLaw.Age KzLaw.AgeData KzLaw.AgeCases KzLaw.Effect

def flag (v : Option Bool) := match v with
  | some true => "Y" | some false => "N" | none => "-"

def opt (v : Option Nat) := v.map toString |>.getD "-"

def main : IO Unit := do
  for (r,i) in allRules.zipIdx do
    for n in [0,r.low-1,r.low,r.low+1,r.months-1,r.months,r.months+1,r.months+11,r.months+12,1200] do
      IO.println s!"age,{i},{n},{flag (r.test n false)}{flag (r.test n true)}{flag (r.answer n)}"
  for y in List.range 35 do
    for years in List.range 56 do
      IO.println s!"rate,{y+2000},{years},{opt (rate (y+2000) years)}"
  for y in List.range 13 do
    for m in List.range 12 do
      for d in [1,28,29,30,31] do
        let today : Date := ⟨y+2022,m+1,d⟩
        for dob in [Date.mk 1966 12 31,⟨1967,1,1⟩,⟨1968,2,29⟩,⟨1966,8,31⟩,
                    ⟨1965,6,30⟩,⟨1967,2,29⟩,⟨2030,7,30⟩] do
          IO.println s!"dates,{opt (completed dob today)},{opt (threshold true today)},{flag (regular true dob today)}{flag (regular false dob today)}"
  for i in List.range 16384 do
    let p := fun k => i.testBit k
    let f : Application := ⟨p 0,p 1,p 2,p 3,p 4,p 5,p 6,p 7,p 8,p 9,p 10,p 11,p 12,p 13⟩
    let status := [agePaths (p 0) (p 1) (p 2) (p 3), basicAgePath (p 0) (p 3),
                   judicialBar (p 4) (p 5) (p 6), (startIfAwarded f true (some scienceDay)).isSome]
    IO.println s!"apply,{String.join ((intakeGrounds f ++ decisionGrounds f ++ status).map fun b => flag (some b))}"
  for age in [479,480,491,492,527,528,539,540] do
    for service in [0,35,36,119,120,121,132] do
      for care in [0,1,12,36] do
        for i in List.range 128 do
          let p := fun k => i.testBit k
          let f : Research := ⟨age,service,care,p 0,p 1,p 2,p 3⟩
          let status := onDay scienceDay f
          let route := fun t => flag (track t status (p 4) service (p 5) (p 6) (p 4))
          IO.println s!"research,{flag (onDay ⟨2026,8,24⟩ f)}{flag status}{route .housing}{route .grant}{route .endowment}"
