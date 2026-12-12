import KzLaw.Acts.K2500000171.S0
import KzLaw.BudgetHistory
import KzLaw.Budgets
import KzLaw.Fiscal

/-! Reproducible examples using the amounts printed in the pinned snapshots.
This is not an audit of payments. Interventions update a single amount or
unit, not the original documents. No choice of authentic text is implied. -/
namespace KzLaw.Budget
open Key

theorem code_sites :
    ["5","6","6/1","6/2","7","8","9"].all Acts.K2500000171.a9.live = true := by decide +kernel

def replace (s : Sheet) (k : Key) (v : Int) : Sheet :=
  s.map (fun x => if x.key == k then {x with signed := v} else x)

/-- Apply only if the earlier signed number actually occurs in the specified
field. Keep its printed unit. Historical edits are substitutions of digits. -/
def applyChanges (s : Sheet) (cs : Changes) : Option Sheet := cs.foldlM (fun a (k,old,v) => do
  let row ← a.find? (fun c => c.key == k)
  if row.signed != old then none else some (replace a k v)) s

def reverseChanges (cs : Changes) : Changes := cs.reverse.map fun (k,a,b) => (k,b,a)

def printed (s : Sheet) := s.map fun c => (c.key,c.signed,c.unit)

def initial99 : Sheet := edit359ru.map (fun (k,n,_) => ⟨k,n,.thousands⟩)
def april99 := applyChanges initial99 edit359ru
def june99 := april99.bind (applyChanges · edit406ru)

theorem same_commands : edit359ru = edit359kk ∧ edit406ru = edit406kk ∧
    edit159ru = edit159kk ∧ edit359ru.length = 6 ∧ edit406ru.length = 5 ∧
    edit159ru.length = 12 := by decide +kernel

theorem replay99 :
    june99.map printed = some (printed y1999[0]!.rus) ∧
    june99.map printed ≠ some (printed y1999[0]!.kaz) ∧
    [some initial99, april99, june99].all
     (fun s => (s.map (fun b => failures (equations 1999 0 b))) == some []) = true ∧
    (applyChanges initial99 edit406ru).isNone = true := by decide +kernel

theorem income99 :
    read? y1999[0]!.kaz income = some 247289425000 ∧
    read? y1999[0]!.rus income = some 245289425000 ∧
    read? y1999[1]!.kaz income = some 245289425000 ∧
    read? y1999[1]!.rus income = some 245289425000 ∧
    printed (replace y1999[0]!.kaz income 245289425) = printed y1999[0]!.rus := by decide +kernel

theorem implied_income (x : Int) :
    early x 39651699000 2033332000 325687514000 28335763000 = -67048821000 ↔
     x = 245289425000 := by rw [early_unique]; omega

def prior06 (s : Sheet) := applyChanges s (reverseChanges edit159ru)
def replay06 (s : Sheet) := (prior06 s).bind (applyChanges · edit159ru)

/-- Reversing digit changes under a *fixed* choice of unit does not prove what
unit was printed before amendment. The command itself changes only the digits. -/
theorem changed06 :
    (replay06 y2006[0]!.rus).map printed = some (printed y2006[0]!.rus) ∧
    (replay06 y2006[0]!.kaz).map printed = some (printed y2006[0]!.kaz) ∧
    (prior06 y2006[0]!.rus).map (fun s => failures (equations 2006 0 s)) = some [] := by
  decide +kernel

def thousandsAt (s : Sheet) (k : Key) := s.map fun c =>
  if c.key == k then {c with unit := .thousands} else c

theorem unit06 :
    read? y2006[0]!.kaz operating = some (-8468215) ∧
    read? y2006[1]!.kaz operating = some (-8468215000) ∧
    read? y2006[0]!.rus operating = some (-8468215000) ∧
    printed (thousandsAt y2006[0]!.kaz operating) = printed y2006[0]!.rus := by decide +kernel

theorem implied_unit (k : Int) :
    1510292399000 - 1518760614000 = (-8468215) * k ↔ k = 1000 := by omega

/-- Two readings of the 2026 appropriation. The schedule for 2025–2027 is
explicitly repealed on entry under art. 34–35. The prior 2024–26 schedule
was itself repealed under art. 3(2) of Z2400000140. Model full calendar years. -/
def inWindow (start year : Nat) :=
  (start == 2007 && 2007 ≤ year && year ≤ 2009) ||
  (start == 2024 && year == 2024) || (start == 2025 && year == 2025)

def plannedFor (y : Nat) := planru.filterMap fun (a,b,v) =>
  if b == y && inWindow a y then some v else none

theorem transfer_sources :
    planru.filter (fun t => t.1 != 2024) = plankk ∧ annualru = annualkk ∧
    planru.length = 9 ∧ prices.length = 6 ∧ annualru.length = 6 ∧
    (prices.filter (fun t => t.2.1 == 2026)).map (·.2.2) = [418,410] := by decide +kernel

theorem transfer_agreement :
    (annualru.take 5).all (fun (_,year,amt) => plannedFor year == [amt]) = true ∧
    annualru[5]? = some (2026,2026,2770000000) ∧
    (planru.filter (fun (_,y,_) => y == 2026)).map (·.2.2) = [2000000000,2000000000] ∧
    plannedFor 2026 = [] ∧ plannedFor 2027 = [] ∧
    (2770000000 - 2000000000 : Int) * 1000 = 770000000000 := by decide +kernel

theorem no_overlap (y : Nat) (h : 2026 ≤ y) :
    inWindow 2025 y = false ∧ inWindow 2024 y = false := by
  simp [inWindow]; omega

theorem national26 :
    read? y2026[0]!.rus balance = some (-4594705157000) ∧
    modern 22889278204000 26275285382000 858213361000 350484618000 =
      -4594705157000 ∧
    read? y2026[1]!.kaz funding = some 4594705157000 := by decide +kernel

end KzLaw.Budget

namespace KzLaw.Fiscal

/-- 2009 annex 1, functional group 08, administrator 205, programme 005. -/
theorem sport09 :
    q2359.first = 23699435 ∧ q2359.second = 232699435 ∧
    q2359.left.map (fun h => (h.total,h.siblings.length,(h.siblings.map Prod.snd).sum)) =
      some (44119734,10,20420299) ∧
    (q2359.second - q2359.first) * 1000 = 209000000000 := by decide +kernel

theorem sport_solution (x : Int) : 44119734 = 20420299 + x ↔ x = 23699435 := by omega

/-- Annex 2 of the 2011–2013 act concerns the 2012 plan. Administrator
202 can be reconstructed both from its nine programmes and from the group. -/
theorem plan12 :
    q7578.first = 49165673 ∧ q7578.second = 449165673 ∧
    q7578.right.map (fun h => (h.total,(h.siblings.map Prod.snd).sum,
      h.parts.length,(h.parts.map Prod.snd).sum)) = some (261689044,212523371,9,49165673) ∧
    (q7578.second - q7578.first) * 1000 = 400000000000 := by decide +kernel

theorem plan_solution (x : Int) :
    (261689044 = 212523371 + x ∧ x = 49165673) ↔ x = 49165673 := by omega

theorem plan_excess : (449165673 - 261689044 : Int) * 1000 = 187476629000 := by decide +kernel
end KzLaw.Fiscal
