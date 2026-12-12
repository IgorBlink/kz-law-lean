import KzLaw.StartCases
open KzLaw.Starts KzLaw.StartCases KzLaw.StartData KzLaw.Effect

def result : Answer → String
  | .before => "B"
  | .reached => "Y"
  | .wrongRule => "K"
  | .unreviewed => "U"
  | .insufficient => "?"
  | .invalid => "I"

def status : Step → String
  | .oldEdition => "O"
  | .outside => "X"
  | .unknown => "?"
  | .needsAlignment => "A"
  | .sequenceMet => "Y"
  | .invalid => "I"

def main : IO Unit := do
  let pub : Date := ⟨2024,2,28⟩
  for r in rules do
    let hit := lookup rules r.act r.target r.targetPath
    let months := match r.kind with | .afterMonths n => n | _ => 0
    let yes : KzLaw.Starts.Evidence := {key := r.key, reviewed := true, published := some pub}
    let day : Date := ⟨2024,3,10⟩
    let test := fun e => result (run r e day)
    let answer := String.join [
      test {yes with key := r.key + 1},test {yes with reviewed := false},
      test {yes with published := none}, test yes,
      test {yes with published := some ⟨2025,2,29⟩},
      test {yes with periodEnd := some (months+1,⟨2024,3,9⟩)},
      test {yes with periodEnd := some (months,pub)},
      test {yes with periodEnd := some (months,⟨2024,3,9⟩)},
      test {yes with periodEnd := some (months,day)},
      test {yes with published := some ⟨9999,12,31⟩},
      result (run r yes ⟨2024,0,5⟩)]
    IO.println s!"keys,{(hit.map (·.key) == some r.key)},{answer}"
    for y in [1995,2009,2022,2023,2024,2026,2027,2029] do
      for d in [Date.mk y 1 1,⟨y,2,29⟩,⟨y,7,1⟩,⟨y,12,31⟩] do
        IO.println ("date," ++ result (run r yes d))
    if r.act == "Z2200000153" && r.special then
      for d in [Date.mk 2022 12 31,⟨2023,1,1⟩,⟨2023,12,31⟩,⟨2024,1,1⟩,⟨2026,6,30⟩,⟨2026,7,1⟩,⟨2026,7,2⟩] do
        let t := match statusOn r yes d with
          | .before => "B"
          | .withinKnownDates => "W"
          | .excluded => "X"
          | .startOnly => "S"
          | .unresolved => "?"
        IO.println ("court," ++ t)
  for y in [2025,2026,2027] do
    for m in List.range 14 do
      for d in List.range 33 do
        for p in [none,some false,some true] do
          for a in [none,some false,some true] do
            IO.println ("petition," ++ status (petition ⟨y,m,d⟩ p a))
  for m in [7,8] do
    for day in List.range 33 do
      for p in [15,16] do
        IO.println ("print," ++ result (check r111 ⟨2009,m,day⟩ (some ⟨2009,7,p⟩)))
