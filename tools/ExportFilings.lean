import KzLaw.FilingCases
open KzLaw.Filing KzLaw.FilingCases

def vectors : Nat → List (List Entry)
  | 0 => [[]]
  | n+1 => ([Entry.present,.absent,.excused,.unknown,.disputed]).flatMap
      fun e => (vectors n).map (fun xs => e :: xs)

def result : Result → String
  | .met => "y" | .gap => "n" | .outside => "-" | .unknown => "?" | .disputed => "!"

def mark : Need → String
  | .required => "R" | .excepted => "E" | .onRequest => "O" | .conditional => "?" | .unlisted => "-"

def language : Language → String
  | .eng => "E" | .kaz => "K" | .rus => "R"

def main : IO Unit := do
  for n in List.range 6 do
    for xs in vectors n do
      for mode in [Mode.all,.any] do
        IO.println s!"list,{result (assess mode xs)}"
  for d in docs do
    for ethnicity in [false,true] do
      for russian in [false,true] do
        for gate in [none,some false,some true] do
          let ns := fields.map fun f => mark (need d ethnicity gate f)
          IO.println s!"profile,{number d},{String.join ns},{String.join ((languages d russian).map language)}"
  for mask in List.range 2048 do
    let selected := ((List.range 11).filter fun n => mask.testBit n).map fun n => toString (n+1)
    IO.println s!"grounds,{mask},{result (assess .any ((evidence selected).map Prod.snd))}"
