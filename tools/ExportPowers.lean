import KzLaw.Teachers
import KzLaw.Kernel.Publication
open KzLaw.Powers KzLaw.Teachers KzLaw.Lists KzLaw.Publication

def label {α} [Repr α] (x : α) : String := ((reprStr x).splitOn ".").getLast!

def main : IO Unit := do
  let facts := [Fact.missing, .no, .yes]
  let modes := [Mode.accord,.basis,.procedure,.terms,.agree,.joint,.request,.approve,.setBy]
  for m in modes do
    for a in facts do
      for b in facts do
        for c in facts do
          for d in facts do
            IO.println s!"ask,{label m},{label a},{label b},{label c},{label d},{label (check a b c m (fun _ => d))}"
  for a in facts do
    for b in facts do
      IO.println s!"teachers,{label a},{label b},{label (actions a b)}"
  for i in [:32] do
    let flag := fun j => i.testBit j
    IO.println s!"route,{i},{label (route (flag 0) (flag 1) (flag 2) (flag 3) (flag 4))}"
  for r in [Role.secondary,.technical,.additional,.specialized,.preschool,.youthSports,
            .boardingEducator,.specialEducator] do
    let amount := match monthly .yes r 240000 18 with
      | none => "-"
      | some a => toString (a.num / a.den)
    IO.println s!"role,{label r},{norm r},{amount}"
  for n in [:32] do
    IO.println s!"day,{n},{pair 50000 (50000+n) (50000+n)}"
