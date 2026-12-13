import KzLaw.TriggerCases
open KzLaw.Trigger KzLaw.Triggers KzLaw.Exceptions KzLaw.TriggerCases

def showKind : KzLaw.Trigger.Kind → String
  | .«consent» => "consent"
  | .«approval» => "approval"
  | .«request» => "request"
  | .«application» => "application"
  | .«initiative» => "initiative"
  | .«decision» => "decision"
  | .«basis» => "basis"
  | .«participation» => "participation"
  | .«presence» => "presence"
  | .«receipt» => "receipt"
  | .«compliance» => "compliance"
  | .«limits» => "limits"
  | .«terms» => "terms"
  | .«consideration» => "consideration"

def showSign : Sign → String
  | .«positive» => "positive"
  | .«absent» => "absent"
  | .«optional» => "optional"
  | .«dispensed» => "dispensed"

def showForm : Form → String
  | .«plain» => "plain"
  | .«written» => "written"
  | .«prior» => "prior"
  | .«priorWritten» => "priorWritten"

def code : Option Evidence → String
  | none => "."
  | some ⟨false,false⟩ => "?"
  | some ⟨false,true⟩ => "N"
  | some ⟨true,false⟩ => "Y"
  | some ⟨true,true⟩ => "!"

def statuses := [unknown,rejected,established,disputed]

def probes (e : Entry) : String := Id.run do
  let mut out := ""
  for r in [Reading.present,.missing,.waived] do
    for s in statuses do
      for v in statuses do
        out := out ++ code (evaluate e e.key (some r) s ⟨e.kind,v,established,established⟩)
    let mismatch := if e.kind == .consent then KzLaw.Trigger.Kind.presence else KzLaw.Trigger.Kind.consent
    let ok : Facts := ⟨e.kind,established,established,established⟩
    for y in [evaluate e (e.key+1) (some r) established ok,
        evaluate e e.key none established ok,
        evaluate e e.key (some r) established {ok with kind := mismatch},
        evaluate e e.key (some r) established {ok with written := rejected},
        evaluate e e.key (some r) established {ok with prior := rejected},
        evaluate e e.key (some r) established {ok with prior := unknown, written := unknown}] do
      out := out ++ code y
  return out

def main : IO Unit := do
  for (e,i) in conditions.zipIdx do
    IO.println (String.intercalate "," ["rule",toString i,e.act,e.article,e.path,toString e.index,
      toString e.key,toString e.line,toString e.first,toString e.last,toString e.cue,toString e.after,
      toString e.start,toString e.stop,showKind e.kind,showSign e.sign,showForm e.form,probes e])
  for (route,i) in routes.zipIdx do
    for b in [false,true] do
      for s in statuses do
        for c in statuses do
          for w in statuses do
            for h in statuses do
              for t in statuses do
                IO.println (String.intercalate "," ["labour",toString i,toString b,code (test route b ⟨s,c,w,h,t⟩)])
