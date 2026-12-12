import KzLaw.Addresses
open KzLaw.Addresses

def code : Answer → Char
  | .found _ => 'F'
  | .many => 'M'
  | .emptyLine => 'B'
  | .missing => '?'
  | .marked => 'X'

/-- Check the actual line, not just whether any marker was found. Avoid
searching the full book for every point by narrowing the heading once. -/
def main : IO Unit := do
  for (act,pages) in book do
    for page in pages do
      let a := page.printed
      let others := pages.filter (fun q => q.printed == a)
      let header := resolve pages a "" ""
      let mut series := ""
      for z in page.markers do
        let ans := resolve others a z.point z.sub
        if let .found line := ans then
          unless line == z.line do throw (IO.userError s!"Wrong occurrence {act} {a} {line}")
        series := series.push (code ans)
      IO.println s!"{act},{page.fileKey},{a},{code header},{series}"
