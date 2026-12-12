import KzLaw.Constitution
open KzLaw.Constitution

def yn (x : Bool) : Nat := if x then 1 else 0

def main : IO Unit := do
  for (a,p,b,q) in topics do
    IO.println s!"topic,{a},{p},{b},{q},{yn (cited false a p)},{yn (cited true b q)}"
  for tab in [before, insertFourth (deleteNinth before),deleteNinth (insertFourth before),after] do
    IO.println ("list," ++ String.intercalate "," (tab.map toString))
  for year in [2025,2026,2027] do
    for (m,d) in [(3,15),(8,30)] do
      IO.println s!"date,{year},{m},{d},{yn (anniversary ⟨year,m,d⟩)}"
  for i in [:256] do
    let b := i.testBit
    let f : Facts := ⟨b 0,b 1,b 2,b 3,b 4,b 5,b 6⟩
    IO.println s!"test,{yn (bars (b 7) f)}"
