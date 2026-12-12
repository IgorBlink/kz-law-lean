import KzLaw.TimeCases

open KzLaw KzLaw.Deadlines KzLaw.TimeCases KzLaw.Effect

def tag {α : Type} [Repr α] (a : α) : String :=
  (reprStr a |>.splitOn ".").getLast?.getD "?"

def output (value : Option Nat) : String :=
  match value with | some d => toString d | none => "?"

def main : IO Unit := do
  for b in ([.date,.event,.constitutionalEvent] : List Basis) do
    for r in ([.ruTwo,.kkTwo,.three] : List Reading) do
      IO.println s!"first,{tag b}/{tag r},{first r b}"
      for weekday in [:7] do
        for n in [1,2,3,7,10,14,15,30] do
          IO.println s!"day,{weekday}/{tag b}/{tag r}/{n},{output (due r b n (week weekday 36))}"
  for weekday in [:7] do
    let ds := week weekday 50
    for late in [false,true] do
      for via in [false,true] do
        IO.println s!"admin,{weekday}/{late}/{via},{output (registration ds late)},{output (procedure ds late via)},{output (afterWork ds 0 3)}"
    for n in [1,2,3,5,7,10,14,15,20,30] do
      for start in [:2] do
        let spec : Spec := ⟨.work,n,.upper,.fromDay⟩
        IO.println s!"work,{weekday}/{n}/{start},{output (spec.endOffset ⟨2026,2,1⟩ ds start)}"
  for fullDays in [false,true] do
    for lag in [:22] do
      for lo in [:4] do
        for hi in [:4] do
          let start := floorDay lag fullDays lo
          IO.println s!"court,{lag}/{fullDays}/{lo}/{hi},{start},{15+hi},{decide (start ≤ 15+hi)}"
  for p in [:9] do
    for v in [:36] do
      IO.println s!"eco,{p}/{v},{publicAccess p v}"
  for r in ([.upper,.lower,.length,.noticeMin,.noticeMax] : List Relation) do
    for n in [:3] do
      IO.println s!"cmp,{tag r}/{n},{r.holds 1 n}"
  for y in [2024,2025,2026,2099] do
    for m in [:12] do
      let d : Date := ⟨y,m+1,Date.monthLength y (m+1)⟩
      for n in [1,2,6,12,18,24] do
        let finalDay := move d n
        IO.println s!"move,{y}/{m+1}/{d.day}/{n},{finalDay.year},{finalDay.month},{finalDay.day}"
