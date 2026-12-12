import KzLaw.EditionCases
open KzLaw.EditionCases KzLaw.Effect

def flag : Option Bool → String
  | some true => "Y"
  | some false => "N"
  | none => "?"

def copyFlag : Copy → String
  | .removed => "removed"
  | .excused => "excused"
  | .required => "required"
  | .unclear => "unclear"

def roster (n bits : Nat) : Training := ⟨n,bits%2 == 1⟩

def main : IO Unit := do
  for i in List.range 19 do
    IO.println ("line," ++ ((start i).map toString).getD "-")
  for y in [2025,2026,2027] do
    for m in List.range 14 do
      for d in List.range 33 do
        for r in [Route.gift,.resident,.holding] do
          let paths := requirements r ⟨y,m,d⟩
          IO.println ("date," ++ (paths.map (String.intercalate " ")).getD "-")
  for rev in [false,true] do
    for g in [none,some false,some true] do
      for p in [none,some false,some true] do
        IO.println ("copy," ++ copyFlag (copy rev g p))
  for r in [Route.gift,.resident,.holding] do
    for mask in List.range (2^(original r).length) do
      let has := fun k => mask.testBit ((original r).idxOf k)
      IO.println ("subset," ++ flag (some (completeRefs (original r) has)) ++
                    flag (some (completeRefs (amended r) has)))
  for total in List.range 18 do
    IO.println ("course," ++ flag (training total []))
    for i in List.range (total+2) do
      for j in List.range (total+2) do
        for mask in List.range 4 do
          IO.println ("course," ++ flag (training total [roster i mask,roster j (mask/2)]))
