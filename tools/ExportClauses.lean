import KzLaw.Exchange

open KzLaw KzLaw.Exchange KzLaw.Clauses KzLaw.Lists

def tag {α : Type} [Repr α] (a : α) : String :=
  (reprStr a |>.splitOn ".").getLast?.getD "?"

def facts : List Fact := [.missing,.no,.yes]
def bit (n i : Nat) : Fact := if n.testBit i then .yes else .no

def main : IO Unit := do
  let modes : List Mode := [.ban,.duty,.may,.claim,.admit,.subjectTo,.notSubjectTo,.deemed,
       .notDeemed,.applies,.notApplies,.defines,.approves,.performs]
  for kind in modes do
    for t in ([.plain,.given,.unless] : List Test) do
      for rest in facts do
        for guard in facts do
          for a in facts do
            IO.println s!"clause,{tag kind}/{tag t}/{tag rest}/{tag guard}/{tag a},{tag (decideLocal kind (t.scope rest guard) a)}"
  for p in ([.ordinary,.medical,.underwear,.hosiery,.animalsPlants,.listedByLength,.phone] : List Product) do
    for era in [false,true] do
      for verified in facts do
        IO.println s!"kind,{tag p}/{era}/{tag verified},{tag (eligibleKind era p verified)}"
  for receipt in ([.present,.lost,.notIssued,.other] : List Receipt) do
    for sale in facts do
      IO.println s!"proof,{tag receipt}/{tag sale},{tag (evidence receipt sale)}"
  for i in [:128] do
    let c : Condition := ⟨bit i 0, bit i 1, bit i 2, bit i 3, bit i 4, bit i 5, bit i 6⟩
    IO.println s!"state,{i},{tag c.check}"
  for other in facts do
    for k in facts do
      for ev in facts do
        for good in facts do
          IO.println s!"base,{tag other}/{tag k}/{tag ev}/{tag good},{tag (ordinary other k ev good)}"
  for base in facts do
    for stock in facts do
      IO.println s!"refund,{tag base}/{tag stock},{tag (refund base stock)}"
    for buyer in [true,false] do
      for seller in [true,false] do
        let r := readings base buyer seller
        IO.println s!"read,{tag base}/{buyer}/{seller},{tag r.1},{tag r.2},{tag (testTime seller base)}"
    for d in [:64] do
      for s in [:4] do
        IO.println s!"exceptional,{tag base}/{s}/{d},{tag (exceptional base 0 s d)}"
  for len in [14,21,30] do
    for s in [:4] do
      for d in [:64] do
        IO.println s!"clock,{len}/{s}/{d},{clock 0 len s d},{limit 0 len s}"
