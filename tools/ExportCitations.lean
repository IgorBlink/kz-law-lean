import KzLaw.CitationCases
open KzLaw.CitationCases KzLaw.Effect

def bit (b : Bool) := if b then "1" else "0"
def sign (b : Option Bool) := (b.map bit).getD "-"

def main : IO Unit := do
  for mask in List.range 128 do
    let m := mask.testBit
    let data : Facts := ⟨m 0,m 1,m 2,m 3,m 4,m 5,m 6⟩
    let (a,b,c) := mappings data
    IO.println s!"grounds,{String.join ((grounds data ++ [a,b,c]).map bit)}"
  for y in [2025,2026,2027,2028] do
    for month in List.range 14 do
      for day in List.range 33 do
        let d : Date := ⟨y,month,day⟩
        let src := citedParent d (some publication.ordinal)
        let tests := [fiveDays d ⟨y,3,1⟩,fiveDays d ⟨y,6,3⟩,fiveDays d ⟨y+1,1,1⟩]
        IO.println s!"date,{(src.map toString).getD "-"},{String.join (tests.map sign)}"
  for n in List.range 14 do
    for p in List.range 14 do
      for v in List.range 14 do
        let t := Tally.mk n p v
        let extra := (List.range 8).map fun i => entrance t (i.testBit 0) (i.testBit 1) (i.testBit 2)
        IO.println s!"tally,{String.join (([quorum t, initiators n p, signatures n p v] ++ extra).map sign)}"
        for i in List.range 24 do
          IO.println s!"item,{sign (chamber i t)}{sign (parking false i t)}{sign (parking true i t)}"
