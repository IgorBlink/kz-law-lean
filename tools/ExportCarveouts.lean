import KzLaw.ElectionCases
open KzLaw.Carveout KzLaw.Carveouts KzLaw.Exceptions KzLaw.ElectionCases

def signal : Option Evidence → String
  | none => "-"
  | some p => if p.pos then (if p.neg then "!" else "Y") else (if p.neg then "N" else "?")

def states := [unknown,rejected,established,disputed]

def flags := [false,true]

def showOpt {α} [ToString α] (x : Option α) : String := (x.map toString).getD "?"

def layout : Shape → String
  | .bracket => "bracket"
  | .middle => "middle"
  | .tail => "tail"
  | .expanded => "expanded"
  | .nested => "nested"

def main : IO Unit := do
  for e in clauses do
    let mut tests := ""
    for a in states do
      for b in states do
        for c in states do
          tests := tests ++ signal (replay e e.key true a b c) ++ signal (replay e e.key false a b c)
            ++ signal (replay e (e.key+1) true a b c)
    IO.println (String.intercalate "," (["entry",e.act,e.article,e.path] ++
      [e.index,e.key,e.line,e.first,e.leadStop,e.cue,e.cueStop,e.cut,e.stop,e.right,e.last,e.inner,
       e.innerStop].map toString ++ [layout e.shape,tests]))
  for r in [Race.candidate,.party,.maslikhat,.otherLocal] do
    for n in [:4] do
      for f in [:128] do
        let p : Paper := ⟨r,n,f.testBit 0,f.testBit 1,f.testBit 2,f.testBit 3,f.testBit 4,f.testBit 5,f.testBit 6⟩
        let result := match evaluate p with
          | .ground => "ground"
          | .review => "review"
          | .clearHere => "clear"
        IO.println s!"paper,{marking p},{listed p},{result}"
    for x in [:6] do
      for i in [:7] do
        for y in [:6] do
          for z in [:6] do
            let s : Sheet := ⟨5,4,[1,3],x,i,1,[y,z],6,1⟩
            IO.println s!"sheet,{showOpt (included x i)},{recountIssues x 4},{consistent r s}"
    for s in ([⟨3,4,[4],4,0,0,[4],4,0⟩,⟨4,4,[3],4,0,0,[4],4,0⟩,
        ⟨4,4,[4],4,0,0,[4],4,1⟩] : List Sheet) do
      IO.println s!"reject,{consistent r s}"
  for n in [:41] do
    for y in [:42] do
      IO.println s!"vote,{showOpt (commission n y)}"
  for e in [Edition.june,.july] do
    for s in flags do
      for changed in flags do
        for t in [none,some 0,some 1080,some 1439,some 1440,some 1441] do
          let w := countWindow e s changed t
          IO.println s!"clock,{showOpt (start e s changed t)},{showOpt (w.map Prod.fst)},{showOpt (w.map Prod.snd)}"
      for papers in [:11] do
        for requests in [:11] do
          IO.println s!"box,{affected e papers requests s}"
  for a in flags do
    for b in flags do
      for n in [:3] do
        for t in [none,some false,some true] do
          IO.println s!"request,{showOpt (recount a b n t)}"
