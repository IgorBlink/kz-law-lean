import KzLaw.Budgets
open KzLaw.Budget

def emit (year part : Nat) (which : String) (xs : Result) : IO Unit := do
  for (k,r) in xs do
    let label := ((reprStr k).splitOn ".").getLast!
    IO.println s!"{year},{part},{which},{label},{r}"

def main : IO Unit := do
  IO.println "year,part,check,field,residual"
  for (y,ps) in allBudgets do
    unless verify y ps do throw (IO.userError s!"bad fiscal vector {y}")
    for (p,i) in ps.zipIdx do
      emit y i "ru" (equations y i p.rus)
      emit y i "kk" (equations y i p.kaz)
      emit y i "ru-kk" (compareSheets p.rus p.kaz)
    emit y 0 "ru-annex" (compareSheets ps[0]!.rus ps[1]!.rus)
    emit y 0 "kk-annex" (compareSheets ps[0]!.kaz ps[1]!.kaz)
