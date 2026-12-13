import KzLaw.ObligationCases
open KzLaw.Trigger KzLaw.Exceptions KzLaw.Obligation KzLaw.Obligations KzLaw.Debt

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

def probes (e : KzLaw.Obligation.Entry) (kind : KzLaw.Trigger.Kind) : String := Id.run do
  let mut out := ""
  for r in [Reading.present,.missing,.waived] do
    for s in statuses do
      for v in statuses do
        out := out ++ code (condition e e.key (some r) s ⟨kind,v,established,established⟩)
    let mismatch := if kind == .consent then KzLaw.Trigger.Kind.presence else KzLaw.Trigger.Kind.consent
    let ok : Facts := ⟨kind,established,established,established⟩
    for y in [condition e (e.key+1) (some r) established ok,
        condition e e.key none established ok,
        condition e e.key (some r) established {ok with kind := mismatch},
        condition e e.key (some r) established {ok with written := rejected},
        condition e e.key (some r) established {ok with prior := rejected},
        condition e e.key (some r) established {ok with prior := unknown, written := unknown}] do
      out := out ++ code y
  return out

def claimName : Claim → String
  | .«liability» => "liability"
  | .«noLiability» => "noLiability"
  | .«release» => "release"
  | .«noRelease» => "noRelease"
  | .«joint» => "joint"
  | .«secondary» => "secondary"
  | .«refund» => "refund"
  | .«noRefund» => "noRefund"
  | .«free» => "free"
  | .«paid» => "paid"
  | .«self» => "self"
  | .«budget» => "budget"
  | .«funded» => "funded"

def topicName : Topic → String
  | .«liable» => "liable"
  | .«discharged» => "discharged"
  | .«joint» => "joint"
  | .«secondary» => "secondary"
  | .«reimburse» => "reimburse"
  | .«charge» => "charge"
  | .«ownExpense» => "ownExpense"
  | .«publicFunds» => "publicFunds"
  | .«namedSource» => "namedSource"

def printValue : Option (Topic × Bool) → String
  | none => "."
  | some (t,v) => topicName t ++ if v then "+" else "-"

def declProbes (e : KzLaw.Obligation.Entry) : String := Id.run do
  let mut out := ""
  for s in statuses do
    for a in statuses do
      out := out ++ printValue (declare e e.key true s a)
  return out ++ printValue (declare e (e.key+1) true established established) ++
    printValue (declare e e.key false established established)

def amount : Option Amount → String
  | none => "."
  | some a => toString a.num ++ "/" ++ toString a.den

def claims : List Claim := [.liability,.noLiability,.release,.noRelease,.joint,.secondary,.refund,.noRefund,.free,.paid,.self,.budget,.funded]

def main : IO Unit := do
  for (e,i) in entries.zipIdx do
    let parts := match e.op with
      | .condition k s f => ["condition",showKind k,showSign s,showForm f,probes e k,declProbes e]
      | .declaration c => [claimName c,"","","",probes e .consent,declProbes e]
    IO.println (String.intercalate "," (["rule",toString i,e.act,e.article,e.path,
      e.index.elim "-1" toString,toString e.key,toString e.line,toString e.first,toString e.last,
      toString e.cue,toString e.after,toString e.start,toString e.stop] ++ parts))
  for c in claims do
    for v in claims do
      for s in [false,true] do
        IO.println s!"pair,{claimName c},{claimName v},{s},{opposed s (some (polarity c)) (some (polarity v))}"
  for n in [:10] do
    for d in [0,1,2,6,7,99,101,300,301,1000] do
      for q in [0,1,2,5,39,40,50,99,100,101,299,300,301,1001] do
        let z := applyPayment d q
        for a in [false,true] do
          for b in [false,true] do
            let results := [Basis.openIssue,.ordinary,.enterprise,.agreedJoint,.agreedSecondary].map
              fun regime => amount (ceiling regime a b d n q)
            IO.println (String.intercalate "," ([s!"debt,{n},{d},{q},{a},{b},{z.credited},{z.remainder},{z.excess}",
              amount (recourse a b d n),amount (afterShortfall a b d n q)] ++ results))
