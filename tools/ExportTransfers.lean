import KzLaw.TransferCases
open KzLaw.Transfer KzLaw.TransferData KzLaw.TransferCases

def showOpt (x : Option Nat) : String := (x.map toString).getD "-"
def showFlow : Flow → String
  | .withdrawal v => s!"W{v}"
  | .subvention v => s!"S{v}"
  | .neither => "-"
  | .both => "!"

def main : IO Unit := do
  for y in series do
    for p in [y.ru,y.kk] do
      IO.println s!"net,{y.year},{nationalOutflow p}"
      for n in List.range 22 do
        IO.println s!"flow,{y.year},{n+1},{showFlow (flow p (n+1))}"
  for exp in [Expense.targeted,.capital,.development,.facilitiesMinimum,.ruralMinimum] do
    for i in List.range 5 do
      for n in List.range 21 do
        for b in [false,true] do
          for v in [none,some 0,some 4100000,some 1000000000000] do
            for p in [0,1,4000000,4295497,4295498,4295499,1000000000001] do
              let x := difference exp (2025+i) (n+1) b v p
              IO.println s!"minimum,{annex exp},{2025+i},{n+1},{showOpt x}"
  for tier in [Tier.nationalRegion,.regionDistrict,.districtLocal] do
    for inst in [Instrument.nationalAct,.regionalDecision,.districtBudget] do
      for change in [false,true] do
        IO.println s!"route,{permittedRoute tier inst change}"
