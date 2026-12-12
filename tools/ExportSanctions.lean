import KzLaw.SanctionCases
open KzLaw.SanctionCases KzLaw.Sanctions

def main : IO Unit := do
  for column in List.finRange 4 do
    for inc in [false,true] do
      for kg in [0,1,999,1000,1001,2500,4999,5000,5001,9999,10000,10001,18000] do
        let rates := String.intercalate " " ((alternatives column inc kg).map toString)
        IO.println s!"weight,{column.val}/{inc}/{kg},{rates},{senderWeight kg}"
  for inc in [false,true] do
    for evasive in [false,true] do
      for minute in [0,1,4319,4320,4321,7199,7200,7201,14399,14400,14401,30240] do
        let tag := ((reprStr (late inc evasive minute)).splitOn ".").getLast?.getD "?"
        IO.println s!"late,{inc}/{evasive}/{minute},{tag},"
  for m in [1,100,4325] do
    for diff in [0,100*m-1,100*m,100*m+1,5000*m] do
      for n in [0,1,499*m,500*m,1000*m,2000*m-1,2000*m,2000*m+1,10000*m,10000*m+1,
                20000*m-1,20000*m,20000*m+1,80000*m-1,80000*m,80000*m+1] do
        let feasible := decide (100*m < diff ∧ 2000*m ≤ n)
        IO.println s!"account,{m}/{diff}/{n},{feasible},{upper20 m n}/{thirdAmount5 m n}"
  for y in [:103] do
    let tag := ((ceiling y).map toString).getD "?"
    IO.println s!"age,{y},{tag},"
