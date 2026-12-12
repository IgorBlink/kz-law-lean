import KzLaw.SubjectCases
open KzLaw.SubjectCases KzLaw.Subjects KzLaw.Exceptions

def letter (x : Evidence) : String :=
  if x.pos then (if x.neg then "!" else "y") else (if x.neg then "n" else "?")
def encode (xs : List Evidence) := String.join (xs.map letter)
def states := [established,rejected,unknown,disputed]
def variants : Nat → List (List Evidence)
  | 0 => [[]]
  | n+1 => states.flatMap fun h => (variants n).map (h :: ·)

def runCases (name : String) (arity : Nat) (f : List Evidence → List Evidence) : IO Unit := do
  for xs in variants arity do
    let ans := f xs
    if ans.isEmpty then throw (IO.userError "arity")
    IO.println s!"{name},{encode xs},{encode ans}"

def main : IO Unit := do
  for k in [Head.natural,.corporate,.person,.named] do
    runCases ((reprStr k).splitOn "." |>.getLast?.getD "") 5 fun
      | [s,n,c,b,r] => [memberOf k s n c b r]
      | _ => []
  runCases "chain" 7 fun
    | [b,u,x,v,y,w,z] => [chain b [(u,x),(v,y),(w,z)]]
    | _ => []
  runCases "gas" 6 fun
    | [c,v,o,i,p,x] =>
      let b := large c v o i p
      [volumeTest c v,b,gasConsumer b i p x]
    | _ => []
  runCases "investor" 5 fun
    | [c,a,b,d,f] => [industrialInvestor c a b d f]
    | _ => []
  runCases "station" 4 fun
    | [c,a,b,d] => [station c a b d]
    | _ => []
  runCases "sport" 5 fun
    | [n,e,a,c,t] => [high n a c t,veteran n e a c t]
    | _ => []
  runCases "taxi" 5 fun
    | [m,d,x,e,s] =>
      let r := vehicle m d x e s
      [r.1,r.2.1,r.2.2]
    | _ => []
  runCases "consumer" 6 fun
    | [n,c,b,i,u,p] => [toy n c b,retail n b i u p]
    | _ => []
  runCases "utilities" 8 fun
    | [n,c,e,r,p,h,o,s] =>
      let v := utility n c e r p h o s
      [v.1,v.2.1,v.2.2]
    | _ => []
  runCases "loan" 5 fun
    | [n,c,b,s,m] =>
      let v := loan n c b s m
      [v.1,v.2.1,v.2.2]
    | _ => []
  for x in [9999999999,10000000000,10000000001] do
    IO.println s!"volume,{x},{letter (amount x)}"
  for x in [0,1,7,8,9,10,123] do
    IO.println s!"seats,{x},{letter (seats x)}"
  for n in states do
    for p in states do
      for o in [KzLaw.Lists.Fact.yes,.no,.missing] do
        for k in [KzLaw.Lists.Fact.yes,.no,.missing] do
          for b in [KzLaw.Lists.Fact.yes,.no,.missing] do
            for g in [KzLaw.Lists.Fact.yes,.no,.missing] do
              let key := encode [n,p,asEvidence o,asEvidence k,asEvidence b,asEvidence g]
              IO.println s!"exchange,{key},{letter (exchangeGate n p o k b g)}"
