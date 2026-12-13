import KzLaw.ClemencyCases
open KzLaw.Clemency KzLaw.Exceptions KzLaw.Historical KzLaw.ClemencyCases

def states := [unknown,rejected,established,disputed]
def mark : Evidence → String
  | ⟨false,false⟩ => "?"
  | ⟨false,true⟩ => "N"
  | ⟨true,false⟩ => "Y"
  | ⟨true,true⟩ => "!"

def label : Test → String
  | .named n => n
  | .served d => if d == 2 then "half" else "third"
  | .cap n => "cap" ++ toString n
  | .near => "near"

def cutName : Option Cut → String
  | none => ""
  | some .half => "1/2"
  | some .third => "1/3"
  | some .twoThirds => "2/3"

def check (r : Rule) (s : Situation) : String :=
  mark (evaluate r s) ++ match fromStart (clock r.year) r s with
    | none => "."
    | some z => s!"{z.removed}/{z.den}:{z.retained}"

def main : IO Unit := do
  for (r,i) in rules.zipIdx do
    let terms := r.alternatives.map (fun xs => String.intercalate " " (xs.map label))
    IO.println (String.intercalate "," ["row",toString i,toString r.year,toString r.article,
      toString r.item,toString r.key,r.effect,String.intercalate "|" terms,
      String.intercalate " " (r.prior.map toString),cutName r.cut])
    for a in states do
      for b in states do
        for c in states do
          IO.println ("evidence," ++ check r ⟨a,fun _ => b,fun _ => c,some ⟨60,58⟩⟩)
    for t in r.alternatives.flatten do
      for a in states do
        IO.println ("fact," ++ check r ⟨established,fun k => if k == label t then a else established,
          fun _ => rejected,some ⟨36,33⟩⟩)
    for n in r.prior do
      for a in states do
        IO.println ("except," ++ check r ⟨established,fun _ => established,
          fun j => if j == n then a else rejected,some ⟨36,33⟩⟩)
    for total in [0,1,5,6,7,35,36,37,59,60,61,71,72,73] do
      for served in [0,total/3,total/3+1,total/2,total/2+1,total-6,total-5,total,total+1] do
        IO.println ("months," ++ check r ⟨established,fun _ => established,
          fun _ => rejected,some ⟨total,served⟩⟩)
    IO.println ("missing," ++ check r ⟨established,fun _ => established,fun _ => rejected,none⟩)
  for p in [served1996,unserved1996,served1999,unserved1999,served2000,unserved2000] do
    IO.println s!"clock,{p.year},{p.source},{String.intercalate " " (p.targets.map toString)}"
