import KzLaw.GroupReview
open KzLaw.GroupReview


def main : IO Unit := do
  for b in [false,true] do
    for o in [Organization.microfinance,.creditPartnership,.pawnshop] do
      for r in [Role.head,.member,.chiefAccountant] do
        for y in List.range 11 do
          for m in List.range 11 do
            IO.println (match experience b o r y m with
              | .passes => "Y" | .fails => "N" | .exempt => "E" | .withheld => "?")
