import KzLaw.EnumerationCases
open KzLaw.Enumeration KzLaw.Exceptions KzLaw.EnumerationCases

def roleName : Role → String
  | .definition => "definition"
  | .exception => "exception"
  | .forbidden => "forbidden"
  | .outside => "outside"
  | .mandatory => "mandatory"
  | .permitted => "permitted"
  | .power => "power"
  | .grounds => "grounds"
  | .qualification => "qualification"
  | .purpose => "purpose"
  | .content => "content"
  | .method => "method"
  | .member => "member"
  | .activity => "activity"

def label : Effect → String
  | .term => "term"
  | .blocked => "blocked"
  | .breach => "breach"
  | .excluded => "excluded"
  | .omission => "omission"
  | .licensed => "licensed"
  | .competence => "competence"
  | .ground => "ground"
  | .modifier => "modifier"
  | .aim => "aim"
  | .field => "field"
  | .means => "means"
  | .included => "included"
  | .function => "function"

def code : Evidence → String
  | ⟨false,false⟩ => "?"
  | ⟨false,true⟩ => "N"
  | ⟨true,false⟩ => "Y"
  | ⟨true,true⟩ => "!"

def states := [unknown,rejected,established,disputed]

def probes (e : Entry) : String := Id.run do
  let q : Review := ⟨e.key,e.role,e.lhs,e.rhs,true⟩
  let mut answer := ""
  for s in states do
    for x in states do
      let y := run e q s x
      answer := answer ++ ((y.map fun p => code p.2).getD ".")
  for v in [{q with confirmed := false}, {q with key := 0}, {q with lhs := 0}, {q with rhs := 0},
            {q with role := if e.role = .mandatory then .outside else .mandatory}] do
    answer := answer ++ (if (run e v established established).isNone then "." else "X")
  return answer

def main : IO Unit := do
  for (e,i) in KzLaw.Enumerations.rows.zipIdx do
    IO.println (String.intercalate "," ["item",toString i,e.act,e.article,e.parent,toString ((e.slot.map Nat.succ).getD 0),
      e.item,toString e.idx,toString e.key,toString e.start,toString e.stop,roleName e.role,toString e.lhs,toString e.rhs,
      label (effect e.role),probes e])
  for complete in [false,true] do
    for s in states do
      for x in states do
        for y in states do
          for z in states do
            let xs := [x,y,z]
            IO.println ("scope," ++ code (combine .any complete xs) ++ code (combine .all complete xs) ++ code (surviving s complete xs))
  for n in [:128] do
    for which in [:18] do
      let t := sample (n.testBit 0) (n.testBit 1) (n.testBit 2) (n.testBit 3)
        (n.testBit 4) (n.testBit 5) (n.testBit 6) which
      IO.println s!"oil,{n},{which},{applies false t},{applies true t}"
