import KzLaw.PersonalInsolvency
open KzLaw.Insolvency KzLaw.Alternatives

def bit (n i : Nat) := n.testBit i
def yn (b : Bool) := if b then "1" else "0"
def tag {α : Type} [Repr α] (a : α) := (reprStr a |>.splitOn ".").getLast!

def main : IO Unit := do
  IO.println s!"params,{index26},{cap index26},{published}"
  for n in [:512] do
    for d in [0,cap index26,cap index26+1] do
      let a : Case := ⟨bit n 0,d,if bit n 1 then 1 else 0,index26,bit n 2,bit n 3,
        bit n 4,bit n 5,bit n 6,bit n 7⟩
      IO.println s!"stage,{yn (filing a)}{yn (route a false (bit n 8))}{yn (route a true (bit n 8))}"
  for n in [:64] do
    let e : Events := ⟨bit n 1,bit n 2,bit n 3,bit n 4,bit n 5⟩
    IO.println s!"end,{yn (stopNow (bit n 0) e)}"
  for ok in [false,true] do
    for consent in ([none,some false,some true] : List (Option Bool)) do
      IO.println s!"outcome,{tag (outcome ok consent)}"
      for own in [false,true] do
        IO.println s!"service,{yn (serviceGround ok own consent)}"
  for n in [:8] do
    IO.println s!"months,{duration (bit n 0) (cap index26 + (n/2%2)) index26 (bit n 2)}"
  for i in [:3] do
    for j in [:3] do
      IO.println s!"choice,{tag (resolution true ⟨i,j⟩)},{tag (resolution false ⟨i,j⟩)}"
