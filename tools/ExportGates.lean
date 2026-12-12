import KzLaw.GateCases
open KzLaw.Exceptions KzLaw.GateCases

def enc (x : Evidence) : String :=
  if x.pos then (if x.neg then "!" else "y") else (if x.neg then "n" else "?")

def maybeCode (x : Option Evidence) := (x.map enc).getD "-"

def evidence : List Evidence := [established,rejected,unknown,disputed]

def variants : Nat → List (List Evidence)
  | 0 => [[]]
  | n+1 => evidence.flatMap fun h => (variants n).map (h :: ·)

def main : IO Unit := do
  for k in [Kind.given,.absent,.present,.excepted,.fallback,.either,.differ,.priority,
            .direct,.both,.selectDirect,.selectExcept,.prioritySelect,.combined] do
    let label := ((reprStr k).splitOn ".").getLast?.getD "-"
    for xs in variants (if k.treaty then 5 else 3) do
      let key := String.join (xs.map enc)
      match xs with
      | [s,x,y] => IO.println s!"{label},{key},{maybeCode (applyLocal k s x y)}"
      | [s,r,e,d,n] =>
        let o := treaty k s r e d n
        IO.println s!"{label},{key},{maybeCode o.priority}{maybeCode o.selection}{maybeCode o.immediate}"
      | _ => throw (IO.userError "Arity")
  for xs in variants 7 do
    if let [s,p,b,i,l,c,d] := xs then
      IO.println s!"assignment,{String.join (xs.map enc)},{enc (assignment s p b i l c d)}"
  for xs in variants 4 do
    if let [s,n,p,d] := xs then
      let o := afterTransfer s n p d
      IO.println s!"notice,{String.join (xs.map enc)},{enc o.noticeRisk}{enc o.oldPaymentRecognized}{enc o.mayWithhold}"
  for xs in variants 2 do
    if let [s,c] := xs then
      IO.println s!"debt,{String.join (xs.map enc)},{enc (substitution s c)}"
