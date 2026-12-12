import KzLaw.Tax
open KzLaw.Tax

def number : Option Nat → String
  | some n => toString n
  | none => "-"

def main : IO Unit := do
  for n in [0, 1, 5, 10, 100, 999, 10000, 1000000000000] do
    IO.println s!"excise,{n},{charge .ru .pureEquivalent n},{charge .kk .pureEquivalent n},{charge .ru .bulkWine n},{charge .kk .bulkWine n}"
  for t in [0,1,20000000] ++ Input.bounds.flatMap (fun b => [b-1,b,b+1]) do
    for usd in List.range 212 do
      IO.println s!"oil,{t},{usd},{number (oil26 t)},{number (oil27 .ru t usd)},{number (oil27 .kk t usd)}"
  for d in List.range 101 ++ [777,1000000000000] do
    for n in (List.range 121 ++ [d,d*2,1000000000000]).eraseDups do
      let cols := String.intercalate "," ((allocation n d).map toString)
      IO.println s!"bands,{n},{d},{cols},{base100 n d},{levy10000 n d}"
