import KzLaw.TreatyCases
open KzLaw.Treaty KzLaw.TreatyData KzLaw.TreatyCases KzLaw.Exceptions

def states := [unknown,rejected,established,disputed]
def mark : Evidence → String
  | ⟨false,false⟩ => "?"
  | ⟨false,true⟩ => "N"
  | ⟨true,false⟩ => "Y"
  | ⟨true,true⟩ => "!"

def action : Option Move → String
  | none => "."
  | some .accession => "A"
  | some .denunciation => "D"
  | some .ratification => "R"

def name : Comparison → String
  | .neither => "neither"
  | .oneSided => "oneSided"
  | .differentAction => "differentAction"
  | .incomplete => "incomplete"
  | .sameOrder => "sameOrder"
  | .reordered => "reordered"
  | .singleDifference => "singleDifference"
  | .differentLists => "differentLists"

def clock : Gate → String
  | .missing => "?"
  | .invalid => "I"
  | .before => "B"
  | .reached => "Y"

def taxCode : Option Tax → String
  | none => "?"
  | some ⟨.zero,false⟩ => "Z"
  | some ⟨.importerLaw,false⟩ => "L"
  | some ⟨.importerLaw,true⟩ => "C"
  | _ => "invalid"

def summary : Option Passage → String
  | none => ",,,,"
  | some p => s!"{p.first},{p.last},{p.sha},{action (some p.action)},{String.intercalate " " (p.dates.map toString)}"

def matrix (e : Entry) : String := Id.run do
  let mut output := ""
  for kk in [false,true] do
    for s in states do
      for f in states do
        output := output ++ action (direction e e.key kk s f)
    output := output ++ action (direction e (e.key+1) kk established established)
  return output

def main : IO Unit := do
  for (e,i) in rows.zipIdx do
    IO.println s!"entry,{i},{e.act},{e.key},{action (some e.category)},{summary e.ru},{summary e.kk},{name (KzLaw.Treaty.compare e)},{matrix e}"
  for s in states do
    for t in states do
      for u in states do
        IO.println s!"conditions,{mark (consultation s t)},{mark (departure s t u)}"
    for b in [false,true] do
      for k in [Kind.goods,.works,.services] do
        IO.println s!"tax,{taxCode (destination s b k)}"
  for year in [1996,1997,1998,2000,2100] do
    for month in [0,1,2,4,12,13] do
      for d in [:33] do
        let day := year*10000+month*100+d
        for s in [none,some 19970210,some 19970218,some 19970229] do
          for x in [none,some 19981218,some 19981301] do
            let pair := milestones ⟨s,x⟩ day
            IO.println s!"events,{clock pair.1},{clock pair.2}"
