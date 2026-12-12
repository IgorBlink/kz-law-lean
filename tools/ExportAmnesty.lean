import KzLaw.Amnesty
open KzLaw.Amnesty

def showResult : Result → String
  | .invalid => "I"
  | .blocked => "B"
  | .documents => "D"
  | .first => "1"
  | .second => "2"
  | .third => "3"
  | .fourth => "4"
  | .fifth => "5"
  | .outside => "-"

def main : IO Unit := do
  for t in [0,1,2,3,5,11,12,13,17,18,36] do
    for s in List.range (t+2) do
      for r in [s-1,s,s+1,t-12,t-11,t,t+1].eraseDups do
        for c in [Category.lesser,.serious,.other] do
          let mut results := ""
          for bits in List.range 64 do
            let x : Facts := ⟨{ pensionAgeReached := bits.testBit 0 }, c, t, s, r,
              bits.testBit 1, bits.testBit 2, bits.testBit 3, bits.testBit 4, bits.testBit 5⟩
            results := results ++ showResult (decideCase x)
          IO.println s!"{t},{s},{r},{repr c},{results}"
  for bits in List.range 32 do
    let g : Group := ⟨bits.testBit 0,bits.testBit 1,bits.testBit 2,bits.testBit 3,bits.testBit 4⟩
    IO.println s!"group,{bits},{listed g}"
