import KzLaw.Affiliates
open KzLaw.Affiliates KzLaw.Occurrences

def flags (xs : List Bool) := String.join (xs.map fun x => if x then "1" else "0")

def main : IO Unit := do
  for n in List.range 13 do
    for p in [0,1,9,10,11,99,100,101,10^24] do
      for t in [0,1,10,99,100,101,10^25,10^25+1] do
        IO.println s!"stake,{n},{p},{t},{flags [stake n p t]}"
    for i in List.range 512 do
      let b := fun k => i.testBit k
      let f : Facts := {
        legalEntity := b 0, stateSupervisorInScope := b 1, determines := b 2
        influences := b 3, founder := b 4, participant := b 5
        relativeOf := if b 4 then n else 0, spouseOf := if b 5 then n else 0
        spouseRelativeOf := if b 6 then n else 0, officer := b 7, officerOfEntity := n
        controlledByMemberOrOfficer := b 2, memberOrOfficerLargeShareholder := b 6
        memberOrOfficerPropertyRight := b 3, partnershipLargeShareholder := b 1
        partnershipPropertyRight := b 5, itemSixLargeShareholder := b 8
        itemSixPropertyRight := b 6, commonController := b 4, agreement := b 7
        decisionRight := b 8, stakeInEntity := n, qualifyingPart := i, total := 1000
        otherLaw := b 5 }
      IO.println s!"facts,{n},{i},{flags (grounds f ++ [listed f, general f, control f])}"
  for a in [0,1,2] do
    for b in [0,1,2] do
      let places : List Place := [⟨1,1,10,1,a,a⟩, ⟨4,2,20,2,b,b⟩]
      for cue in [.absent, .table13, .leadLine 0, .leadLine 1, .leadLine 2] do
        IO.println s!"cue,{a},{b},{(choose (narrow places cue)).getD 0}"
