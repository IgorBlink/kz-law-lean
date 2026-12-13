import KzLaw.ProcedureCases
open KzLaw.Procedure KzLaw.Procedures KzLaw.Exceptions KzLaw.ProcedureCases

def kindName : Action → String
  | .«apply» => "apply"
  | .«requirement» => "requirement"
  | .«admissible» => "admissible"
  | .«perform» => "perform"
  | .«conduct» => "conduct"
  | .«determine» => "determine"
  | .«set» => "set"
  | .«approve» => "approve"
  | .«issue» => "issue"
  | .«file» => "file"
  | .«submit» => "submit"
  | .«provide» => "provide"
  | .«register» => "register"
  | .«send» => "send"
  | .«review» => "review"
  | .«adopt» => "adopt"
  | .«sign» => "sign"
  | .«notify» => "notify"
  | .«record» => "record"
  | .«indicate» => "indicate"
  | .«compile» => "compile"
  | .«formalize» => "formalize"
  | .«publish» => "publish"
  | .«enter» => "enter"
  | .«include» => "include"
  | .«exclude» => "exclude"
  | .«pay» => "pay"
  | .«returnItem» => "returnItem"
  | .«reimburse» => "reimburse"
  | .«charge» => "charge"
  | .«assess» => "assess"
  | .«calculate» => "calculate"
  | .«retain» => "retain"
  | .«credit» => "credit"
  | .«account» => "account"
  | .«suspend» => "suspend"
  | .«resume» => "resume"
  | .«extend» => "extend"
  | .«terminate» => "terminate"
  | .«cancel» => "cancel"

def gName : Guard → String
  | .context => "context"
  | .when => "when"
  | .unless => "unless"
  | .limit => "limit"

def resultCode : Effect → String
  | .applies => "A"
  | .outside => "O"
  | .required => "R"
  | .waived => "W"
  | .permitted => "P"
  | .prohibited => "B"
  | .affirmative _ => "+"
  | .negated _ => "-"

def code : Option Bool → String
  | none => "?"
  | some true => "Y"
  | some false => "N"

def main : IO Unit := do
  let states := [unknown,rejected,established,disputed]
  for e in clauses do
    let mut outcomes := ""
    for s in states do
      for t in states do
        for x in [replay e e.key true s t, replay e (e.key + 1) true s t, replay e e.key false s t] do
          outcomes := outcomes ++ ((x.map resultCode).getD ".")
    IO.println (String.intercalate "," (["entry",e.act,e.article,e.path] ++
      [e.index,e.key,e.line,e.first,e.last,e.lo,e.hi,e.cue,e.after,e.start,e.stop].map toString ++
      [kindName e.kind,if e.sign == .positive then "positive" else "negative",gName e.condition,outcomes]))
  for t in targets ++ [⟨"16","1/2",2⟩,⟨"17","1/5",5⟩,⟨"18","3",14⟩] do
    for b in [false,true] do
      for d in [false,true] do
        IO.println s!"target,{t.article},{t.path},{t.index},{code (readScope .russian b d t)}{code (readScope .kazakh b d t)}"
  for l in limits do
    for n in [:65] do
      for d in [0,1,2,3,4,10] do
        for w in [0,6,12,120] do
          for b in [false,true] do
            IO.println s!"limit,{l.id},{code (check .russian l n d w b)}{code (check .kazakh l n d w b)}"
