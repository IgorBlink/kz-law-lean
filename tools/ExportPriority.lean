import KzLaw.PriorityCases
open KzLaw.Priority KzLaw.PriorityCases KzLaw.Effect

def bit (v : Bool) := if v then "1" else "0"
def flag (v : Option Bool) := (v.map bit).getD "-"
def category : Bucket → Nat
  | .overduePrincipal => 1 | .overdueInterest => 2 | .penalty => 3 | .principal => 4
  | .interest => 5 | .overdueFees => 6 | .fees => 7 | .costs => 8
  | .tax => 9 | .lateCharge => 10 | .fine => 11 | .customs => 12

def sampleDates : List Date :=
  [⟨2025,12,31⟩,⟨2026,2,29⟩,⟨2026,3,18⟩,marchDay,⟨2026,3,20⟩,⟨2026,6,30⟩,julyDay,
   ⟨2026,12,31⟩,januaryDay,⟨2028,2,29⟩]

def code : Regime → String
  | .earlier => "E" | .newLaw => "N" | .uncertain => "?" | .invalid => "-"

def main : IO Unit := do
  for rule in [Rule.oldBank,.oldLate,.oldMortgage,.newBank,.micro,.taxDebt,.customsDebt] do
    for i in List.range 96 do
      let amount := fun b => (category b * (i+11) + i^2) % 17
      let total := ((order rule).map amount).sum
      for cash in [0,1,2,3,9,17,25,40,50,total-1,total,total+1,1000000000000] do
        let entries := allocate rule cash amount
        let gates := [shortfall rule cash amount true false,shortfall rule cash amount true true,
                      shortfall rule cash amount false false]
        IO.println s!"pay,{String.join (gates.map bit)},{String.intercalate "," (entries.map fun (b,s) => s!"{category b}={s}")}"
  for past in List.range 10 do
    for charge in List.range 10 do
      for current in List.range 10 do
        for cash in List.range 31 do
          IO.println s!"shift,{difference cash past charge current}"
  for d in List.range 367 do
    for n in [0,1,10,365,100000,999999999999] do
      let cap := (daily n d).map toString |>.getD "-"
      IO.println s!"rate,{cap},{yearRoom n d},{bit (afterCutoff false d)}{bit (afterCutoff true d)}"
  for c in sampleDates do
    for e in sampleDates do
      IO.println s!"dates,{code (regime c e)}"
  for r in KzLaw.PriorityData.records do
    for d in sampleDates do
      IO.println s!"end,{r.1},{flag (reached r.2.1 d)}"
