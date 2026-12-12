import KzLaw.InsertionCases
open KzLaw.Insert KzLaw.Insertions KzLaw.InsertionCases

def result (e : Edit) : Outcome → String
  | .applied h => if h == e.body then "Y" else "!"
  | .withheld => "?"
  | .before => "B"
  | .ended => "E"
  | .missing => "M"
  | .occupied => "O"

def main : IO Unit := do
  for e in edits do
    let ok : Review := ⟨e.key,true,some 5,some 10⟩
    let old := Prior.existing 7
    let states := [step e ok 4 old,step e ok 5 .absent,step e ok 9 old,
      step e ok 10 old,step e ok 6 .unclear,step e {ok with key := e.key + 1} 6 old,
      step e {ok with approved := false} 6 .absent,step e {ok with start := none} 6 old,
      step e {ok with untilDay := some 4} 6 .absent]
    let op := if e.action == .add then "add" else "replace"
    IO.println (String.intercalate "," ["edit",toString e.key,e.source,toString e.group,
      toString e.command,toString e.first,toString e.last,e.target.act,e.target.article,
      e.target.path,op,toString e.body,String.join (states.map (result e))])
  for g in List.range 41 do
    for d in List.range 31 do
      for c in List.range 21 do
        let s := distribute g d c
        IO.println s!"sale,{s.toRecipient},{s.shortfall},{s.uncoveredCosts}"
  for a in [false,true] do
    for b in [false,true] do
      for c in [false,true] do
        IO.println s!"criteria,{secured a b c},{retention a b c},{barred a b c}"
        for k in List.range 6 do
          let value := (fromValue a b k 3).map toString |>.getD "?"
          IO.println s!"value,{due ⟨1,2,4,k,b,c⟩},{value}"
