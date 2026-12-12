import KzLaw.ScopeData
import KzLaw.Checks
import KzLaw.Kernel.WorkCalendar
import KzLaw.Acts.K2500000214.S0
import KzLaw.Acts.K2500000214.S1

/-! Partial, dated readings of VAT registration. Comparing the two triggers
does not establish a filing deadline for a real business. All amounts in
these scenarios are nonnegative whole tenge. -/
namespace KzLaw.VAT
open Acts.K2500000214 Effect WorkCalendar Deadlines ScopeList Exceptions
set_option maxHeartbeats 7000000
set_option maxRecDepth 5000

theorem addresses :
    ["1","2","2/1","2/2"].all a64.live = true ∧
    ["1","1/1","1/2","1/3","3","3/1","3/2","3/3","3/4","3/5",
      "4","4/1","4/2","8"].all a99.live = true ∧ a100.live "" = true ∧
    ["1","2","2/1","2/2","2/3","2/4","3","4","5","5/1","5/2"].all a101.live = true ∧
    ["1","2","3","4"].all a102.live = true ∧ ["1","1/1","1/2","3"].all a447.live = true ∧
    ["1","1/1","1/2","1/3"].all a449.live = true := by decide +kernel

noncomputable def exclusions := ScopeData.S4.data[19]?

theorem list_link :
    (exclusions.map fun f => (f.parent.art.act,f.parent.path,f.negative,f.items.map (·.label))) =
      some ("K2500000214","3",true,["1","2","3","4","5"]) ∧
    (exclusions.bind fun f => f.read 3 true established established) = some .opposes ∧
    (exclusions.bind fun f => f.read 3 true established unknown) = some .missing :=
  by decide +kernel

/-- The scope of the personal-capacity exclusion is supplied explicitly.
An unresolved item leaves the ordinary route undetermined. Article 99(8)
takes the covered foreign platform outside the ordinary screening rule. -/
inductive Route where
  | conditional | excluded | check | ordinary
  deriving DecidableEq, Repr

def route (foreignPlatform : Bool) (items : List Exceptions.Evidence) : Route :=
  if foreignPlatform then .conditional
  else if items.length != 5 then .check
  else if items.any (· == established) then .excluded
  else if items.all (· == rejected) then .ordinary
  else .check

theorem foreign_priority (xs : List Exceptions.Evidence) : route true xs = .conditional := rfl

theorem special_regime (a b c d : Exceptions.Evidence) :
    route false [a,b,c,established,d] = .excluded := by
  simp [route, show (established == established) = true from rfl]

theorem unresolved :
    route false [rejected,rejected,rejected,rejected,unknown] = .check ∧
    route false [rejected,rejected,rejected,disputed,rejected] = .check ∧
    route false (List.replicate 5 rejected) = .ordinary ∧ route false [] = .check :=
  by decide +kernel

inductive Start where
  | entity | entrepreneur | generalRegime | january
  deriving DecidableEq, Repr

/-- Dates in a single year. Retain unresolved overlaps rather than selecting
an arbitrary precedence between registration and a regime change. -/
def firstDay (entity business general : Option Nat) : Option (Start × Nat) :=
  match entity,business,general with
  | some d,none,none => some (.entity,d)
  | none,some d,none => some (.entrepreneur,d)
  | none,none,some d => some (.generalRegime,d)
  | none,none,none => some (.january,1)
  | _,_,_ => none

theorem transition (d e : Nat) :
    firstDay none none (some d) = some (.generalRegime,d) ∧
    firstDay none (some e) (some d) = none ∧
    firstDay (some e) none none = some (.entity,e) ∧
    firstDay none (some e) none = some (.entrepreneur,e) ∧
    firstDay none none none = some (.january,1) := by simp [firstDay]

def cap (index : Nat) := 10000 * index
def limit := cap Checks.mci

theorem budget : limit = 43250000 := by decide

/-- Sale amounts already exclude non-taxable turnover and take account of
any applicable retroactive adjustments. Services are qualifying purchases
from nonresidents. Stock on deregistration is a separate third category. -/
structure Amounts where
  sales : Nat
  services : Nat
  stock : Nat
  deriving Repr

def counted (requirePayer registered importer : Bool) (a : Amounts) :=
  if requirePayer && !(registered || importer) then 0 else a.sales + a.services

theorem no_stock (p r i : Bool) (s t u v : Nat) :
    counted p r i ⟨s,t,u⟩ = counted p r i ⟨s,t,v⟩ := rfl

theorem payer_qualification (r i : Bool) (a : Amounts) :
    (counted false r i a > limit ∧ counted true r i a ≤ limit) ↔
    r = false ∧ i = false ∧ a.sales + a.services > limit := by
  cases r <;> cases i <;> simp [counted] <;> omega

/-- Daily qualifying amounts for this year. A first day is one-based. -/
def cumulative (start : Option (Start × Nat)) (through : Nat) (daily : List Nat) : Option Nat := do
  let (_,d) ← start
  if 1 ≤ d ∧ d ≤ through ∧ through ≤ daily.length ∧ daily.length ≤ 365 then
    some (((daily.take through).drop (d-1)).sum)
  else none

theorem window_example :
    cumulative (firstDay none none (some 2)) 3 [2000000,40000000,2000000,5000000] =
      some 42000000 ∧
    cumulative (firstDay none none none) 3 [2000000,40000000,2000000,5000000] =
      some 44000000 ∧
    cumulative (firstDay none none none) 3 [1,2] = none := by decide +kernel

/-- Test the numerical limbs only. Exclude special grounds for registration. -/
inductive Band where
  | voluntary | boundary | mandatory
  deriving DecidableEq, Repr

def band (k total : Nat) : Band :=
  if total < k then .voluntary else if total > k then .mandatory else .boundary

theorem equality_gap (k x : Nat) :
    band k x = .boundary ↔ x = k := by
  unfold band
  split
  · simp_all <;> omega
  · split <;> simp_all <;> omega

theorem mandatory_iff (k x : Nat) :
    band k x = .mandatory ↔ x > k := by
  unfold band
  split
  · simp_all <;> omega
  · split <;> simp_all <;> omega

theorem voluntary_iff (k x : Nat) :
    band k x = .voluntary ↔ x < k := by
  unfold band
  split
  · simp_all <;> omega
  · split <;> simp_all <;> omega

/-- Separate size of this transaction from the cumulative crossing it
would cause. Compare only when prior turnover has not exceeded the cap. -/
def single (k deal : Nat) := decide (deal > k)
def crossing (k prior deal : Nat) := decide (prior ≤ k ∧ prior + deal > k)

theorem divergence (k prior deal : Nat) (h : prior ≤ k) :
    single k deal ≠ crossing k prior deal ↔ deal ≤ k ∧ prior + deal > k := by
  unfold single crossing
  simp only [ne_eq,decide_eq_decide]
  omega

theorem one_way (k prior deal : Nat) (h : prior ≤ k) (s : single k deal = true) :
    crossing k prior deal = true := by
  simp only [single, crossing,decide_eq_true_eq] at *
  omega

theorem witness :
    single limit 1000000 = false ∧ crossing limit 43000000 1000000 = true ∧
    band limit 43250000 = .boundary ∧
    crossing limit 43000000 250000 = false ∧
    crossing limit 43250000 1 = true := by decide +kernel

inductive Filing where
  | conditional | excluded | check | trustee | earlier | advance | fiveDays | boundary | voluntary
  deriving Repr, DecidableEq

/-- The caller establishes whether the special trustee basis applies.
Advance filing is modelled as the earlier constraint when both apply.
The code refers to turnover under the transaction. The guidance speaks
of the transaction itself. No assumption that these events coincide. -/
def filing (r : Route) (trusteeBasis cumulativeReading : Bool) (prior deal : Nat) : Filing :=
  match r with
  | .conditional => .conditional
  | .excluded => .excluded
  | .check => .check
  | .ordinary =>
    if trusteeBasis then .trustee
    else if prior > limit then .earlier
    else if (if cumulativeReading then crossing limit prior deal else single limit deal) then .advance
    else match band limit (prior+deal) with
      | .voluntary => .voluntary
      | .boundary => .boundary
      | .mandatory => .fiveDays

theorem filed_difference (p d : Nat) (h : p ≤ limit) :
    (filing .ordinary false false p d = .fiveDays ∧
      filing .ordinary false true p d = .advance) ↔ d ≤ limit ∧ p+d > limit := by
  by_cases a : d > limit
  · simp [filing, Nat.not_lt.mpr h, single, a, Nat.not_le.mpr a]
  · by_cases b : p+d > limit
    · simp [filing, Nat.not_lt.mpr h, single, crossing, h, a, b, band, Nat.le_of_not_gt a, Nat.not_lt.mpr (Nat.le_of_lt b)]
    · by_cases c : p+d < limit <;>
        simp [filing, Nat.not_lt.mpr h, single, crossing, h, a, b, band, c]

theorem cases_off_path (x y : Nat) (b : Bool) :
    filing .ordinary true b x y = .trustee ∧ filing .excluded false b x y = .excluded ∧
    filing .conditional false b x y = .conditional ∧ filing .check false b x y = .check := by
  simp [filing]

/-- Ordinary crossing or trustee document event, or a change to the
foreign register. Count from the next day under the stated schedule. -/
def due (v : Version) (w : Week) (event : Date) (changeToRegister : Bool) : Option Nat :=
  let days := (window2026 v w event).drop 1
  (workOffset days (if changeToRegister then 9 else 4)).map (fun i => event.ordinal+1+i)

theorem due_dates :
    due .july .five ⟨2026,8,24⟩ false = some (Date.ordinal ⟨2026,8,31⟩) ∧
    due .published .five ⟨2026,8,24⟩ false = some (Date.ordinal ⟨2026,9,1⟩) ∧
    due .july .five ⟨2026,12,30⟩ false = none ∧
    due .july .five ⟨2026,8,24⟩ true = some (Date.ordinal ⟨2026,9,7⟩) :=
  by decide +kernel

/-- Covered foreign platforms have a first-payment clock, independent of
the standard threshold. A calendar month cannot be replaced by 30 days.
Its end date is an independently checked input. -/
structure Platform where
  firstPayment : Nat
  monthEnd : Option Nat
  letterDate : Option Nat

def confirmation (x : Platform) : Option Bool := do
  let last ← x.monthEnd
  let filingDay ← x.letterDate
  if x.firstPayment < last ∧ x.firstPayment ≤ filingDay then some (decide (filingDay ≤ last))
  else none

def payerFrom (x : Platform) (today : Nat) := decide (x.firstPayment ≤ today)

theorem separate_clock :
    confirmation ⟨10,some 41,some 42⟩ = some false ∧
    confirmation ⟨10,none,some 12⟩ = none ∧
    payerFrom ⟨10,none,none⟩ 10 = true ∧ payerFrom ⟨10,none,none⟩ 9 = false := by decide

end KzLaw.VAT
