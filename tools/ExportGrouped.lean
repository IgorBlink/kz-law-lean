import KzLaw.GroupedCases

open KzLaw KzLaw.Grouped KzLaw.Exceptions

def indexText (v : Option Nat) := (v.map toString).getD "-1"
def bit (b : Bool) := if b then "1" else "0"
def roleName : Role → String
  | .«compliance» => "compliance"
  | .«procedure» => "procedure"
  | .«conditions» => "conditions"
  | .«grounds» => "grounds"
  | .«exception» => "exception"
  | .«cases» => "cases"
  | .«identified» => "identified"
  | .«definedBy» => "definedBy"
  | .«disapply» => "disapply"
  | .«link» => "link"

def statusName : State → String
  | .live => "live"
  | .removed => "removed"
  | .articleRemoved => "articleRemoved"
  | .repeated => "repeated"
  | .absent => "absent"

def joinName : Join → String
  | .single => "single"
  | .series => "series"
  | .alternative => "alternative"

def indicator : Option (Effect × Evidence) → String
  | none => "."
  | some (t,x) =>
    (match t with | .condition => "C" | .ordinary => "O" | .excluded => "X") ++ bit x.pos ++ bit x.neg

def tests (e : Entry) : String := Id.run do
  let mut out := ""
  for m in [Mode.every,.someOf] do
    for s in [unknown,rejected,established,disputed] do
      for t in [unknown,rejected,established,disputed] do
        let alt := if m == .every then established else rejected
        let facts := e.targets.zipIdx.map fun (d,i) => (d,if i == 0 then t else alt)
        out := out ++ indicator (evaluate e e.key (some m) s facts)
    let facts := e.targets.map fun d => (d,established)
    let repeated := facts ++ facts
    let wrong := facts.map fun (d,f) => ({d with article := "?"},f)
    for x in [evaluate e (e.key+1) (some m) established facts,
              evaluate e e.key none established facts,
              evaluate e e.key (some m) established (facts.drop 1),
              evaluate e e.key (some m) established repeated,
              evaluate e e.key (some m) established wrong,
              evaluate e e.key (some m) established facts.reverse] do
      out := out ++ indicator x
  return out

def main : IO Unit := do
  for (e,i) in groups.zipIdx do
    IO.println (String.intercalate "," ["G",toString i,e.act,e.article,e.path,indexText e.idx,
      toString e.key,toString e.line,roleName e.role,joinName e.join,bit e.transition,bit (eligible e),tests e])
    for (t,j) in e.targets.zipIdx do
      IO.println (String.intercalate "," ["T",toString i,toString j,e.act,t.article,t.path,indexText t.idx,statusName t.state])
  for t in InsuranceReferences.items do
    IO.println (String.intercalate "," ["I",t.article,t.path,(t.atIndex.map toString).getD "",
      if t.atIndex.isSome then "located" else "article excluded"])
