import KzLaw.VAT
open KzLaw.VAT KzLaw.Exceptions KzLaw.ScopeList KzLaw.WorkCalendar

private def bits := [false,true]
private def states := [unknown,rejected,established,disputed]
private def nums := [0,1,249999,250000,250001,1000000,43000000,43249999,43250000,43250001,90000000]
private def outcome (f : Filing) : String :=
  match f with
  | .conditional => "platform"
  | .excluded => "excluded"
  | .check => "check"
  | .trustee => "trustee"
  | .earlier => "earlier"
  | .advance => "advance"
  | .fiveDays => "five"
  | .boundary => "boundary"
  | .voluntary => "voluntary"

def main : IO Unit := do
  for n in bits do
    for s in states do
      for i in states do
        IO.println <| match derive n s i with
        | .missing => "missing"
        | .outside => "outside"
        | .disputed => "disputed"
        | .opposes => "opposes"
        | .supports => "supports"
  for platform in bits do
    for mask in [:1024] do
      let items := (List.range 5).map fun k => states[(mask / 4^k) % 4]?.getD unknown
      IO.println <| match route platform items with
        | .ordinary => "ordinary"
        | .excluded => "excluded"
        | .conditional => "platform"
        | .check => "check"
  for r in [Route.ordinary,.conditional,.excluded,.check] do
    for t in bits do
      for c in bits do
        for p in nums do
          for d in nums do
            IO.println (outcome (filing r t c p d))
  for req in bits do
    for r in bits do
      for i in bits do
        for x in nums do
          for y in nums do
            for z in [0,1,90000000] do
              IO.println (counted req r i ⟨x,y,z⟩)
  for n in [:9] do
    let daily := (List.range n).map fun i => 2*i+1
    for start in [:11] do
      for stop in [:11] do
        IO.println (((cumulative (firstDay none none (some start)) stop daily).map toString).getD "-")
  for v in [Version.published,.july] do
    for w in [Week.five,.six] do
      for d in year do
        for ch in bits do
          let off := (due v w d ch).map (· - d.ordinal)
          IO.println ((off.map toString).getD "-")
