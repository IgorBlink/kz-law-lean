import Std

/-!
A fiscal sheet records one language and one year in one act. Monetary signs
are economic signs (a shortfall is negative). Units are preserved up to the
point of evaluation. Equations concern approved or planned figures, never
actual receipts or spending. Historical schemas are explicit assumptions.
-/
namespace KzLaw.Budget

inductive Key
  | income | tax | nonTax | capitalSale | special | transfers | costs
  | operating | net | loans | recovery | assets | purchase | sale
  | balance | nonOil | funding | bank | debt | receipts | outlays
  deriving Repr, BEq, DecidableEq, Inhabited

open Key

inductive UnitOfAccount where
  | tenge | thousands
  deriving Repr, BEq, DecidableEq, Inhabited

structure Cell where
  key : Key
  signed : Int
  unit : UnitOfAccount
  deriving Repr, Inhabited

def Cell.amount (c : Cell) : Int :=
  match c.unit with
  | .tenge => c.signed
  | .thousands => c.signed * 1000

abbrev Sheet := List Cell

def read? (s : Sheet) (key : Key) : Option Int :=
  (s.find? (fun c => c.key == key)).map Cell.amount

/-- Checked against the complete ordered schema before any missing component
is treated as a zero term. This convention is not applied to other acts. -/
def atKey (s : Sheet) (key : Key) : Int := (read? s key).getD 0

def shape (year part : Nat) : List Key := Id.run do
  let article := part == 0
  if year == 1994 then return [income, costs, balance]
  if year == 1997 then return [income, transfers, costs, net, balance] ++
    (if article then [bank, debt] else [funding])
  if year ≤ 2004 then
    if !article then return [income, transfers, recovery, costs, loans, balance, funding]
    if year ≥ 2003 then return [receipts, income, transfers, recovery, outlays, costs, loans, balance]
    return [income, transfers, recovery, costs, loans, balance]
  let revenue := if !article then [income] else
    [income, tax, nonTax, capitalSale] ++ (if year == 2026 then [special] else []) ++ [transfers]
  let op := if year ≤ 2008 then [operating] else []
  let credit := if article then [net, loans, recovery] else [net]
  let assetsPart := if article then [assets, purchase] ++ (if year ≤ 2016 then [sale] else []) else [assets]
  let nonOilPart := if year ≥ 2019 || (year == 2018 && part ≤ 1) then [nonOil] else []
  return revenue ++ [costs] ++ op ++ credit ++ assetsPart ++ [balance] ++ nonOilPart ++ [funding]

/-- Budget Code art. 9(5–7) in the 2026 snapshot. For earlier budgets the
same arithmetic is used only where the annual text lists these categories. -/
def modern (rev spend credit assetsNet : Int) := rev - spend - credit - assetsNet
def early (rev grants repaid spend advanced : Int) := rev + grants + repaid - spend - advanced

theorem modern_unique (r c n a b : Int) :
    modern r c n a = b ↔ r = b + c + n + a := by unfold modern; omega

theorem early_unique (r t p c l b : Int) :
    early r t p c l = b ↔ r = b + c + l - t - p := by unfold early; omega

theorem early_shift (r d t p c l : Int) :
    early (r + d) t p c l = early r t p c l + d := by unfold early; omega

theorem funding_unique (b f : Int) : f + b = 0 ↔ f = -b := by omega

theorem scale_gap (k : Key) (n : Int) :
    Cell.amount ⟨k,n,.thousands⟩ - Cell.amount ⟨k,n,.tenge⟩ = 999 * n := by
  simp only [Cell.amount]
  omega

theorem sign (b : Int) :
    (b < 0 → 0 < -b) ∧ (0 < b → -b < 0) ∧ (b = 0 → -b = 0) := by omega

structure Pair where
  rus : Sheet
  kaz : Sheet
  deriving Inhabited

abbrev Result := List (Key × Int)

/-- Report left minus right only where both actually give a figure. -/
def compareSheets (x y : Sheet) : Result := x.filterMap fun c =>
  (read? y c.key).map (fun v => (c.key, c.amount - v))

/-- Residual = printed amount less implied amount. The non-oil balance is
compared across sources only. It has its own revenue exclusions. -/
def equations (year part : Nat) (s : Sheet) : Result := Id.run do
  let v := atKey s
  let implied :=
    if year == 1994 then v income - v costs
    else if year == 1997 then v income + v transfers - v costs - v net
    else if year ≤ 2004 then early (v income) (v transfers) (v recovery) (v costs) (v loans)
    else modern (v income) (v costs) (v net) (v assets)
  let mut ans := [(balance, v balance - implied)]
  if part > 0 && year != 1994 || part == 0 && year ≥ 2005 then
    ans := ans ++ [(funding, v funding + v balance)]
  if year == 1997 && part == 0 then
    ans := ans ++ [(funding, v bank + v debt + v balance)]
  if part == 0 && (year == 2003 || year == 2004) then
    ans := ans ++ [(receipts, v receipts - (v income + v transfers + v recovery)),
                   (outlays, v outlays - (v costs + v loans))]
  if part == 0 && year ≥ 2005 then
    ans := ans ++ [(income, v income - (v tax + v nonTax + v capitalSale + v special + v transfers)),
                   (net, v net - (v loans - v recovery)),
                   (assets, v assets - (v purchase - v sale))]
  if year ≥ 2005 && year ≤ 2008 then
    ans := ans ++ [(operating, v operating - (v income - v costs))]
  return ans

def failures (xs : Result) := xs.filter (fun r => r.2 != 0)

structure Findings where
  language : Result
  russian : Result
  kazakh : Result
  deriving Repr, BEq, DecidableEq

def inspectSheet (year part : Nat) (p : Pair) : Option Findings :=
  let expected := shape year part
  if p.rus.map Cell.key == expected && p.kaz.map Cell.key == expected then
    some ⟨failures (compareSheets p.rus p.kaz), failures (equations year part p.rus),
      failures (equations year part p.kaz)⟩
  else none

def expectedFindings (y p : Nat) : Findings :=
  if y == 1999 && p == 0 then ⟨[(income, -2000000000)], [], [(balance, -2000000000)]⟩
  else if y == 2006 && p == 0 then ⟨[(operating, -8459746785)], [], [(operating, 8459746785)]⟩
  else ⟨[],[],[]⟩

def expectedAnnex (y : Nat) : Result :=
  if y == 1999 then [(income, 2000000000)]
  else if y == 2006 then [(operating, 8459746785)]
  else []

/-- Full vector, exact part count, both languages, each equation,
and consistency of the first annex with article 1 on their intersection. -/
def verify (year : Nat) (ps : List Pair) : Bool :=
  match ps with
  | article :: annex :: _ =>
    ps.length == (if year < 2009 then 2 else 4) &&
    (ps.zipIdx.all fun (p,i) => inspectSheet year i p == some (expectedFindings year i)) &&
    failures (compareSheets article.rus annex.rus) == [] &&
    failures (compareSheets article.kaz annex.kaz) == expectedAnnex year
  | _ => false

theorem incomplete_fails (y p : Nat) (a : Pair)
    (bad : (a.rus.map Cell.key == shape y p) = false) : inspectSheet y p a = none := by
  simp [inspectSheet, bad]

end KzLaw.Budget
