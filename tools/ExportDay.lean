import KzLaw.OperatingDay
open KzLaw.OperatingDay

def encode (v : Option Bool) : String :=
  match v with
  | some true => "1"
  | some false => "0"
  | none => "?"

def main : IO Unit := do
  for purchase in [false,true] do
    for supplier in [false,true] do
      for paid in [false,true] do
        IO.println s!"scope,{encode purchase},{encode supplier},{encode paid},{encode (advance purchase supplier paid)},{encode (trigger false purchase supplier paid)},{encode (trigger true purchase supplier paid)}"
  for start in ([none,some (-240),some (-60),some 0,some 60,some 240] : List (Option Int)) do
    let label := match start with | some t => toString t | none => "?"
    for m in [:601] do
      let t := Int.ofNat m - 300
      IO.println s!"clock,{label},{t},{encode (early t 0)},{encode (current t start)}"
