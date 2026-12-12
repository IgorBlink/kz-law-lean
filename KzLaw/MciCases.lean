import KzLaw.MciData
import KzLaw.MciTables

/-! Applications of monthly calculation indices. Amounts are pre-rounding,
and an application never chooses the legally relevant date implicitly. -/
namespace KzLaw.MciCases
open KzLaw.MciTables

/-- The consolidated budget schedules in this snapshot. A rule referring to
1 January must explicitly pass month 1. -/
def indexAt (year month : Nat) (social : Bool) : Option Nat := do
  if year < 2005 || month < 1 || month > 12 then none else
    let start ← january[year - 2005]?
    return changes.foldl (fun acc (y,m,n,restricted) =>
      if year == y && month >= m && (!restricted || social) then n else acc) start

theorem changeDates :
    indexAt 2009 6 false = some 1273 ∧ indexAt 2009 7 false = some 1296 ∧
    indexAt 2020 3 false = some 2651 ∧ indexAt 2020 4 false = some 2778 ∧
    indexAt 2022 3 true = some 3063 ∧ indexAt 2022 4 true = some 3180 ∧
    indexAt 2022 4 false = some 3063 ∧ indexAt 2026 1 false = some 4325 := by decide +kernel

theorem onlySplit :
    ((List.range 22).flatMap fun i =>
      (List.range 12).filterMap fun j =>
        if indexAt (2005+i) (j+1) true != indexAt (2005+i) (j+1) false
        then some (2005+i,j+1) else none) = (List.range 9).map (fun i => (2022,i+4)) := by
  decide +kernel

theorem noExtrapolation :
    indexAt 2004 12 false = none ∧ indexAt 2027 1 true = none ∧
    indexAt 2026 0 true = none ∧ indexAt 2026 13 false = none := by decide +kernel

/-- Digit shortcut for the car rows in Article 667(3)(7).
The values are row indices in the table of tenths. -/
def group (n : Nat) : Nat :=
  if 0 < n && n < 1000 then
    if n < 10 || n == 777 then 7
    else if (n < 100 && n % 10 == 0) || n == 77 || n == 707 then 3
    else if n % 100 == 0 || n % 111 == 0 then 5
    else if n / 100 == n % 10 then 9
    else 0
  else 0

def carRow (n : Nat) (identical requested : Bool) : Option Nat :=
  if n == 0 || 1000 ≤ n then none
  else if group n != 0 then some (group n + (if identical then 1 else 0))
  else if identical then some 11 else if requested then some 12 else some 0

def carTenths (n : Nat) (identical requested : Bool) : Option Nat := do
  let i ← carRow n identical requested
  tenths[i]?

def duplicateTenths (count : Nat) : Option Nat :=
  if count == 2 then tenths[1]? else if count == 1 then tenths[2]? else none

set_option maxRecDepth 16000
set_option maxHeartbeats 16000000

def matching (k : Nat) := (List.range 1000).filter fun n => group n == k

theorem printedLists :
    matching 3 = codes3 ∧ codes3 = codes4 ∧
    matching 5 = codes5 ∧ codes5 = codes6 ∧
    matching 7 = codes7 ∧ codes7 = codes8 ∧
    matching 9 = codes9 ∧ codes9 = codes10 := by decide +kernel

theorem exclusions :
    ((List.range 1000).filter fun n => group n != 0) = codes11 ∧
    codes11 = codes12 ∧ codes11.length = 118 := by decide +kernel

theorem flatPremium :
    (codes11.all fun n => carTenths n true true =
      (carTenths n false true).map (· + 570)) = true := by decide +kernel

theorem examples :
    carTenths 77 false true = some 570 ∧ carTenths 707 true true = some 1140 ∧
    carTenths 777 true true = some 2850 ∧ carTenths 787 true true = some 720 ∧
    carTenths 243 true true = some 570 ∧ carTenths 243 false true = some 100 ∧
    carTenths 243 false false = some 28 ∧ duplicateTenths 1 = some 14 ∧
    duplicateTenths 2 = some 28 ∧ duplicateTenths 3 = none := by decide +kernel

/-- Residence in a single supplied zone for whole years, inclusive.
The caller supplies an index for the issue date, not a historic residence date. -/
def years (first last lo hi : Nat) := (min last hi + 1) - max first lo

def compensation100 (zone first last issueIndex : Nat) : Option Nat := do
  if zone == 0 || last < first || issueIndex == 0 then none else
    let a ← early[zone-1]?
    let b ← late[zone-1]?
    return (years first last 1949 1965 * a + years first last 1966 1990 * b) * issueIndex

/-- Article 13 has distinct present-residence tests. The pension component
takes a retirement year, separate from the Article 12 payment priority. -/
def resident (zone : Nat) (current : Bool) : Option (Nat × Nat) := do
  if zone == 0 || !current then none else
    let p ← pay[zone-1]?
    let d ← leave[zone-1]?
    return (p,d)

def pension100 (zone retired : Nat) (current : Bool) : Option Nat :=
  if current && zone > 0 && 0 < retired && retired < 1998 then pension[zone-1]? else none

theorem splitYears (a b : Nat) :
    years a b 1949 1965 + years a b 1966 1990 = years a b 1949 1990 := by
  unfold years
  omega

theorem boundaries :
    compensation100 1 1965 1966 4325 = some 2716100 ∧
    compensation100 1 1940 1948 4325 = some 0 ∧
    compensation100 5 1949 1990 1 = some 1092 ∧
    compensation100 3 1991 2001 4325 = some 0 ∧
    compensation100 4 1980 1960 4325 = none ∧
    compensation100 6 1960 1980 4325 = none := by decide +kernel

theorem supplements :
    resident 1 true = some (200,14) ∧ resident 5 true = some (100,5) ∧
    resident 1 false = none ∧ pension100 2 1997 true = some 183 ∧
    pension100 2 1998 true = none ∧ pension100 3 1997 true = none ∧
    pension100 1 1997 false = none := by decide +kernel

end KzLaw.MciCases
