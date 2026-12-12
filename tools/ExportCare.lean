import KzLaw.Care
open KzLaw.Care KzLaw.Restrictions KzLaw.Exceptions

private def bit (b : Bool) : String := if b then "1" else "0"
private def encode (v : Evidence) := bit v.pos ++ bit v.neg
private def states := [unknown, rejected, established, disputed]
private def both := [false,true]

def main : IO Unit := do
  for c in [Cue.relative,.modifier,.exception] do
    for ok in both do
      for a in states do
        for b in [none] ++ states.map some do
          for q in states do
            match KzLaw.Restrictions.compare ok c a b q with
            | none => IO.println "-"
            | some r => IO.println (encode r.whole ++ ((r.lastOnly.map encode).getD ""))
  for y in [:26] do
    for p in [:4] do
      for d in [:5] do
        IO.println (((orphan y p d).map bit).getD "-")
    for o in both do
      for l in both do
        for s in both do
          IO.println (bit (rightsAct y l) ++ bit (familyCode y l s) ++ bit (recipient y o l s))
  for a in both do
    for c in both do
      for s in both do
        for u in both do
          IO.println (bit (identity a c) ++ bit (listedBar a c) ++ bit (core a c s u))
  for amended in both do
    for member in both do
      for mask in [:16384] do
        let prior := fun i => mask.testBit (i-1)
        let now := fun i => !(prior i)
        let hits := flagged amended member prior now
        IO.println (hits.foldl (fun n i => n + 2^(i-1)) (0 : Nat))
