import KzLaw.Kernel.Conditions
import KzLaw.Passenger

open KzLaw.Lists KzLaw.Conditions KzLaw.Passenger

def tag {α : Type} [Repr α] (v : α) : String :=
  (reprStr v |>.splitOn ".").getLast?.getD "?"

def bits (b : Basis) : String := s!"{b.free},{b.half}"

def main : IO Unit := do
  let facts : List Fact := [.missing,.no,.yes]
  for r in facts do
    for f in facts do
      for s in ([.onlyIf,.unless] : List Sign) do
        IO.println s!"test,{tag s}/{tag r}/{tag f},{tag (applyTest s r f)}"
      for k in ([.functionOf,.ground,.caseOf,.field,.attachment,.category,.purpose,.principle,.carveout,.oneChoice,.oneOrMore,.designation,.partOf,.means,.power,.evidence] : List Relation) do
        IO.println s!"related,{tag k}/{tag r}/{tag f},{tag (KzLaw.Conditions.read k r f)}"
  for n in [:19] do
    for seat in [true,false] do
      for slot in [true,false] do
        let trip : Trip := ⟨n,seat,slot⟩
        for v in ([.train,.bus,.plane,.ship,.river] : List Vehicle) do
          let a := general v trip
          let b := ((sector v trip).map bits).getD "unknown,unknown"
          IO.println s!"travel,{tag v}/{n}/{seat}/{slot},{bits a},{b}"
        for l in ([.throughSeven,.underSeven] : List Limit) do
          IO.println s!"rule,{tag l}/{n}/{seat}/{slot},{free267 l trip},{extra267 l trip},{band267 trip},{adult267 trip}"
