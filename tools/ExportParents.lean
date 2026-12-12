import KzLaw.ParentCases
open KzLaw.Parent KzLaw.ParentCases KzLaw.Filing

def result : Option Outcome → String
  | some .outside => "O"
  | some .pending => "?"
  | some .disputed => "D"
  | some .met => "Y"
  | some .gap => "N"
  | some .found => "F"
  | some .noMatch => "M"
  | some .exceptionFound => "X"
  | some .prohibited => "B"
  | none => "-"

def boolResult : Option Bool → String
  | none => "-"
  | some true => "Y"
  | some false => "N"

def permutations : Nat → List (List Entry)
  | 0 => [[]]
  | n+1 => [Entry.present,.absent,.excused,.unknown,.disputed].flatMap fun a =>
      (permutations n).map (a :: ·)

def main : IO Unit := do
  for n in [:6] do
    for xs in permutations n do
      let modes := [Mode.every,.someOf,.one,.noneOf,.witness,.exceptionAt]
      IO.println ("truth," ++ String.join (modes.map fun m => result (some (aggregate m xs))))
  for (p,i) in KzLaw.ParentData.allPlans.zipIdx do
    let marks := [Entry.present,.absent,.excused,.unknown,.disputed]
    let fill := fun e => p.indices.map fun k => (k,e)
    let all := fill .present
    let probes := marks.map (fun e => p.run ⟨p.key,true,fill e⟩) ++ [
       p.run ⟨p.key,true,(p.indices.zipIdx.map fun (k,j) => (k,if j == 0 then .present else .unknown))⟩,
       p.run ⟨p.key,true,all.drop 1⟩,p.run ⟨p.key+1,true,all⟩,p.run ⟨p.key,false,all⟩,
       p.run ⟨p.key,true,all.reverse⟩,p.run ⟨p.key,true,all ++ [(0,.absent)]⟩]
    IO.println s!"plan,{i},{p.key},{String.intercalate "." (p.indices.map toString)},{String.join (probes.map result)}"
  for y in [2025,2026,2027] do
    for m in [:14] do
      for d in [:33] do
        IO.println s!"date,{boolResult (revision ⟨y,m,d⟩)}"
  for rev in [false,true] do
    for a in [0,99,100,101,300] do
      for b in [0,99,100,101,300] do
        for c in [0,99,100,101,300] do
          for t in [0,1019999,1020000,1020001,1556999,1557000,1557001,9000000] do
            IO.println s!"amount,{boolResult (some (criterion rev a b c t))}"
  for rev in [false,true] do
    for valid in [false,true] do
      for n in [0,1,6,10,11] do
        for extra in [0,1] do
          for count in [99,100] do
            let month := fun k => Month.mk k ((List.range count) ++ [0,1,2]) 500000
            let xs := [month n,month (n+1),month (n+2+extra)]
            IO.println s!"months,{boolResult (scenario rev valid xs)}"
  for k in [:6] do
    match quarterDue k with
    | none => IO.println "quarter,-"
    | some d => IO.println s!"quarter,{d.year}-{d.month}-{d.day}"
