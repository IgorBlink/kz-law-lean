import KzLaw.ModalCases
open KzLaw.Modal KzLaw.Modalities KzLaw.ModalCases

def ans : Outcome → String
  | .yes => "Y"
  | .no => "N"
  | .undetermined => "?"
  | .inconsistent => "!"
  | .withheld => "-"

def kind : Force → String
  | .mayAct => "mayAct"
  | .barAct => "barAct"
  | .mayOmit => "mayOmit"
  | .barOmit => "barOmit"

def vote : Vote → String
  | .invalid => "invalid"
  | .noQuorum => "quorum"
  | .unresolved => "open"
  | .adopted => "yes"
  | .rejected => "no"

def main : IO Unit := do
  for p in predicates do
    let r : Review := ⟨p.key,true,true,true⟩
    let checks := [replay p r true,replay p r false,replay p {r with key := p.key+1} true,
      replay p {r with normative := false} true,replay p {r with inScope := false} true,
      replay p {r with effective := false} false,together p p r r false true]
    IO.println (String.intercalate "," ["rule",p.act,p.article,p.path,toString p.index,
      toString p.key,toString p.line,toString p.start,toString p.cue,toString p.afterCue,
      toString p.verb,toString p.stop,toString p.last,kind p.force,String.join (checks.map ans)])
  let fs := [Force.mayAct,.barAct,.mayOmit,.barOmit]
  for a in fs do
    for b in fs do
      for c in fs do
        for d in fs do
          for n in List.range 5 do
            let s := [a,b,c,d].take n
            IO.println ("logic," ++ ans (ask s true) ++ ans (ask s false))
  for n in List.range 10 do
    for p in List.range 11 do
      for y in List.range 11 do
        for b in List.range 11 do
          for c in [none,some false,some true] do
            IO.println ("board," ++ vote (decision n p y b c))
  for a in [false,true] do
    for b in [false,true] do
      IO.println s!"office,{appointment .chair a b},{appointment .boardMember a b},{auditBar a b}"
      for n in List.range 16 do
        IO.println s!"election,{eligibleHere a b n},{withinLimit .noRepeat n},{withinLimit .twoElections n},{withinLimit .twoReelections n}"
  for j in List.range 41 do
    let x := (j : Int) - 20
    for t in List.range 11 do
      for e in List.range 11 do
        for n in [false,true] do
          match vat x t e n with
          | none => IO.println s!"vat,{advanceSign x},?"
          | some s => IO.println s!"vat,{advanceSign x},{s.credit},{s.remainder},{s.denominator}"
