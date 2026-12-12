import KzLaw.MciCases
open KzLaw.MciCases KzLaw.MciData

def flag (x : Option Bool) := match x with
  | none => "-"
  | some true => "Y"
  | some false => "N"

def opt (x : Option Nat) := x.map toString |>.getD "-"
def pair (x : Option (Nat × Nat)) :=
  (x.map (fun (a,b) => s!"{a}/{b}")).getD "-"

def main : IO Unit := do
  for (r,i) in allRules.zipIdx do
    for b in [0,3063,3180,4325] do
      let pivot := b * r.num / r.den
      let tests := [pivot - 1, pivot, pivot + 1].map fun v => flag (r.test b v)
      IO.println s!"rule,{i},{pair (r.exact b)},{String.join tests}"
  for y in [2004:2028] do
    for m in [:14] do
      for s in [false,true] do
        IO.println s!"schedule,{opt (indexAt y m s)}"
  for n in [:1001] do
    for same in [false,true] do
      for requested in [false,true] do
        IO.println s!"car,{opt (carRow n same requested)},{opt (carTenths n same requested)}"
  for k in [:4] do
    IO.println s!"copy,{opt (duplicateTenths k)}"
  for z in [:7] do
    for a in [1948:1992] do
      for b in [1948:1992] do
        IO.println s!"zone,{opt (compensation100 z a b 4325)}"
    for live in [false,true] do
      for retired in [0,1997,1998,2000] do
        IO.println s!"support,{pair (resident z live)},{opt (pension100 z retired live)}"
