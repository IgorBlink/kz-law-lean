import KzLaw.Ombudsman
open KzLaw.Ombudsman

def numbers (xs : List Nat) := String.intercalate " " (xs.map toString)

def main : IO Unit := do
  for n in List.range 224 do
    IO.println s!"date,{n},{repr (start .julyKK n)},{repr (start .septemberRU n)},{repr (start .amended n)}"
  for b in List.range 128 do
    let t := b.testBit
    let x : Intake := ⟨t 0,t 1,t 2,t 3,t 4,t 5,t 6⟩
    IO.println s!"intake,{b},{numbers (intake x)}"
  for b in List.range 256 do
    let t := b.testBit
    let x : Review := ⟨t 0,t 1,t 2,t 3,t 4,t 5,t 6,t 7⟩
    for n in List.range 10 do
      let s := match result x n with
        | none => "-"
        | some c => s!"{c.noticeWorkdays} {c.mayRefileWithMaterials} {c.mayRecommend}"
      IO.println s!"review,{b},{n},{numbers (stops x)},{s}"
