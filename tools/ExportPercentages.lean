import KzLaw.Percentages
open KzLaw.Percent KzLaw.PercentageData KzLaw.Percentages

def code (v : Option Bool) : String :=
  match v with
  | some true => "T"
  | some false => "F"
  | none => "-"

def main : IO Unit := do
  for (r,i) in allTests.zipIdx do
    let b := 100 * r.d
    for (part,base) in [(0,0),(1,0),(0,1),(1,1),(r.n-1,b),(r.n,b),(r.n+1,b),
        (r.n*30000000000000001,b*30000000000000001),(1,999),(1,1001)] do
      let amt := match r.amount base with
        | some (x,y) => s!"{x}/{y}"
        | none => "-"
      IO.println s!"row,{i},{part},{base},{code (r.check part base)},{amt}"
  for m in [0,1,37,4000,9001] do
    for k in [0,1,2,77,100000] do
      let limit := cap m k
      for a in [0,1,limit/10-1,limit/10,limit/10+1,limit-1,limit,limit+1,10^22] do
        IO.println s!"fee,{m},{k},{a},{russian a m k},{kazakh a m k}"
  for b in [0,1,10,100,1000,10000] do
    for p in List.range (b+1) do
      let vals := [gasRu,gasKk,railRu,railKk].map fun r => code (r.check p b)
      IO.println s!"pair,{p},{b},{String.join vals}"
