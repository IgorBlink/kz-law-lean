import KzLaw.ParallelCases
open KzLaw.Parallel KzLaw.ParallelData KzLaw.ParallelCases

def ans : Option Bool → String
  | none => "?"
  | some true => "Y"
  | some false => "N"

def main : IO Unit := do
  let facts := [none, some false, some true]
  for p in allPairs do
    IO.println s!"pair,{p.owner},{p.article},{p.path},{p.index},{p.key},{p.family},{p.ru},{p.kk},{p.lru},{p.rru},{p.lkk},{p.rkk}"
    for a in facts do
      for b in facts do
        IO.println ("scope," ++ ans (solve p p.key true a b) ++
          ans (solve p (p.key+1) true a b) ++ ans (solve p p.key false a b))
  for op in [Reading.inclusive,.together,.exactlyOne,.unresolved] do
    for a in facts do
      for b in facts do IO.println ("logic," ++ ans (eval op a b))
  for a in facts do
    for b in facts do
      for c in facts do IO.println ("extra," ++ ans (crew a b c) ++ ans (film a b c))
  for a in [false,true] do
    for b in [false,true] do
      for c in [false,true] do
        for d in [false,true] do
          let e : Loss := ⟨a,b,c,d⟩
          IO.println ("aim," ++ ans (objective rus_auditors rus_item18 rus_item19 e) ++
            ans (objective kaz_auditors kaz_item18 kaz_item19 e) ++
            ans (objective rus_carriers rus_item18 rus_item19 e) ++
            ans (objective kaz_carriers kaz_item18 kaz_item19 e))
  for s in [rus_item18,rus_item19,kaz_item18] do
    for a in [rus_item18,rus_item19,kaz_item18] do
      for b in [rus_item18,rus_item19,kaz_item18] do
        let code := match compareBlock s a b with
          | .assigned => "A"
          | .neighbor => "N"
          | .indistinct => "I"
          | .other => "O"
        IO.println ("match," ++ code)
