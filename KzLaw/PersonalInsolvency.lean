import KzLaw.Lists.R120
import KzLaw.Conditions.C171
import KzLaw.Kernel.Alternatives

/-! Archived Law 178-VII. Scope, filing grounds, publication, duration and
early termination are different stages. This is a model of specified inputs,
not an eligibility determination. Facts outside the fields remain assumptions.
Money uses whole tenge. Calendar anniversaries are external inputs.
The five-year exception is tested separately from the six-month aid exception. -/
namespace KzLaw.Insolvency
open KzLaw.Acts.Z2200000178 KzLaw.Lists

theorem locations :
    a1.live "0/11" ∧ a3.live "1" ∧
    ["1","1/1","1/2","1/3","1/4","2","3"].all a5.live ∧
    ["1","2","2/1","2/2","2/3","2/4","2/5"].all a6.live ∧
    ["3","4","5"].all a16.live ∧ a17.live "1" ∧
    ["1","1/1","1/1-1","1/2","1/3","1/4","3","4"].all a18.live := by decide +kernel

theorem leads :
    R120.groups[0]?.any (fun g =>
      g.parent.art.act == "Z2200000178" && g.parent.art.num == "5" && g.parent.path == "1" &&
      g.kind == .every && g.items.map Item.line == [107,109,117,123]) = true ∧
    KzLaw.Conditions.C171.data[12]?.any (fun b =>
      b.parent.art.act == "Z2200000178" && b.parent.art.num == "6" &&
      b.parent.path == "2" && b.relation == .ground &&
      b.rows.map (·.item.line) == [137,141,143,147,149]) = true := by decide +kernel

def scope (citizen insolvent registeredIE : Bool) := citizen && insolvent && !registeredIE

def index26 : Nat := 4325
def cap (m : Nat) := 1600*m
def published : Nat := 6920200

theorem two_hundred : cap index26 = 6920000 ∧ published - cap index26 = 200 := by decide +kernel

theorem divergence (x : Nat) :
    (x ≤ published ∧ ¬x ≤ cap index26) ↔ 6920001 ≤ x ∧ x ≤ 6920200 := by
  unfold published cap index26
  omega

structure Payment where
  paid : Nat
  indexOnPayment : Nat
  withinWindow : Bool
  deriving Repr

def counts (p : Payment) := decide (p.indexOnPayment < p.paid)

/-- The window itself is supplied. The second reading tests "last payment"
literally, the first applies the separate definition of qualifying payment. -/
def quiet (anyPayment : Bool) (ps : List Payment) : Bool :=
  ps.all fun p => !(p.withinWindow && (if anyPayment then decide (0 < p.paid) else counts p))

theorem exactly_index (m : Nat) (positive : 0 < m) :
    quiet false [⟨m,m,true⟩] = true ∧ quiet true [⟨m,m,true⟩] = false ∧
    quiet false [⟨m+1,m,true⟩] = false := by simp [quiet,counts,positive]

theorem previous_year :
    counts ⟨4000,3932,true⟩ = true ∧ counts ⟨4000,index26,true⟩ = false := by decide +kernel

structure Contract where
  before2025 : Bool
  art1second : Bool
  doneWithin12 : Bool
  assigned : Bool
  confirmedQuiet : Option Bool
  beforeTransfer : List Payment
  history : List Payment

def measures (c : Contract) := c.before2025 || c.art1second || c.doneWithin12

def noRepayment (c : Contract) (raw : Bool) :=
  if c.assigned then c.confirmedQuiet.getD (quiet raw c.beforeTransfer)
  else quiet raw c.history

theorem confirmed (c : Contract) (b raw : Bool)
    (h : c.assigned = true) (e : c.confirmedQuiet = some b) :
    noRepayment c raw = b := by simp [noRepayment,h,e]

theorem cutoff (c : Contract) :
    measures c = false ↔ c.before2025 = false ∧ c.art1second = false ∧ c.doneWithin12 = false := by
  simp [measures, and_assoc]

structure Case where
  withinScope : Bool
  listedDebt : Nat
  otherDebt : Nat
  mrp : Nat
  owns : Bool
  quiet12 : Bool
  aid6 : Bool
  settled : Bool
  clear7 : Bool
  pastFiveYears : Bool
  deriving Repr

/-- Aggregate per-contract evidence. Compute debt totals and the five-year
anniversary separately. Other debts need an independent judicial assessment. -/
def collect (a : Case) (cs : List Contract) (raw : Bool) : Case :=
  {a with quiet12 := !cs.isEmpty && cs.all (noRepayment · raw),
          settled := !cs.isEmpty && cs.all measures}

theorem each_contract (a : Case) (cs : List Contract) (raw : Bool) :
    (collect a cs raw).quiet12 = true ↔ cs ≠ [] ∧ ∀ c ∈ cs, noRepayment c raw = true := by
  simp [collect,List.all_eq_true]

def ordinary (a : Case) :=
  decide (a.listedDebt ≤ cap a.mrp) && !a.owns &&
  (a.quiet12 || a.aid6) && a.settled && a.clear7

def filing (a : Case) :=
  a.withinScope && decide (0 < a.mrp ∧ 0 < a.listedDebt ∧ a.otherDebt = 0) &&
  (a.pastFiveYears || ordinary a)

theorem long_case (a : Case) (h : a.pastFiveYears = true) :
    filing a = true ↔ a.withinScope = true ∧ 0 < a.mrp ∧ 0 < a.listedDebt ∧ a.otherDebt = 0 := by
  simp [filing,h]

theorem aid_limited (a : Case) (h : a.aid6 = true) :
    ordinary a = true ↔ a.listedDebt ≤ cap a.mrp ∧ a.owns = false ∧
                          a.settled = true ∧ a.clear7 = true := by
  simp [ordinary,h,and_assoc]

def recover (assets allDebts : Nat) (stable : Bool) := decide (allDebts < assets) || stable

/-- Interpret items 1 and 2 as alternative gates (KGD description); other
conditions as joint. The other creditor's quiet period is a separate input.
No settlement step is presumed for a non-loan alone. -/
def route (a : Case) (joint otherQuiet : Bool) :=
  let bank := decide (0 < a.listedDebt) && (a.owns || decide (cap a.mrp < a.listedDebt))
  let other := decide (0 < a.otherDebt)
  a.withinScope && decide (0 < a.mrp) && (if joint then bank && other else bank || other) &&
  (a.listedDebt == 0 || (a.quiet12 && a.settled)) && (!other || otherQuiet) && a.clear7

theorem partition (x m : Nat) :
    (x ≤ cap m ∨ cap m < x) ∧ ¬(x ≤ cap m ∧ cap m < x) := by omega

theorem only_listed (a : Case) (h : a.otherDebt = 0) (q : Bool) :
    route a true q = false := by simp [route,h]

theorem ordinary_disjoint (a : Case) (h : a.pastFiveYears = false) (q : Bool)
    (hf : filing a = true) : route a false q = false := by
  simp [filing,ordinary,h] at hf
  obtain ⟨⟨_,_,_,hz⟩,⟨⟨⟨hle,ho⟩,_⟩,_⟩,_⟩ := hf
  simp [route,hz,ho,Nat.not_lt.mpr hle]

theorem overlap :
    let a : Case := ⟨true,6920001,0,4325,false,true,false,true,true,true⟩
    filing a = true ∧ route a false true = true ∧ route a true true = false := by decide +kernel

inductive Step where
  | publish | refuse | unresolved
  deriving Repr, DecidableEq

/-- Married applicant. The two antecedents in art.16(3) and (4). -/
def literal (ok consent : Bool) : Step :=
  if ok && consent then .publish
  else if !ok && !consent then .refuse else .unresolved

theorem uncovered (ok consent : Bool) :
    literal ok consent = .unresolved ↔ ok ≠ consent := by
  cases ok <;> cases consent <;> decide

/-- Separately waive the spouse condition for an unmarried applicant. -/
def outcome (ok : Bool) : Option Bool → Step
  | none => if ok then .publish else .refuse
  | some c => literal ok c

/-- An alternative ground in annex 1 row 9 of Order 218. The data permission
is a distinct input. A potential ground is not itself a final disposition. -/
def serviceGround (conform ownData : Bool) (spouseData : Option Bool) :=
  !conform || !ownData || !(spouseData.getD true)

theorem independent (ok consent : Bool) :
    serviceGround ok true (some consent) = true ↔
    literal ok consent = .refuse ∨ literal ok consent = .unresolved := by
  cases ok <;> cases consent <;> decide

theorem separate_data :
    literal true true = .publish ∧ serviceGround true true (some false) = true := by decide +kernel

def refiling (removed : Bool) (months : Nat) := removed && decide (3 ≤ months)

def duration (shortRule : Bool) (amount index : Nat) (over5 : Bool) :=
  if shortRule && over5 && decide (amount ≤ cap index) then 1 else 6

theorem shorter (rule : Bool) (m x : Nat) (past : Bool) :
    duration rule x m past = 1 ↔ rule ∧ past ∧ x ≤ cap m := by
  simp [duration,and_assoc]

structure Events where
  voluntary : Bool
  improved : Bool
  concealment : Bool
  deathOrMissing : Bool
  initialDefect : Bool

def overThirty (payable debt : Nat) := decide (0 < debt ∧ 30*debt < 100*payable)

def stopNow (basedOn5_3 : Bool) (e : Events) :=
  e.improved || e.deathOrMissing ||
   (!basedOn5_3 && (e.voluntary || e.concealment || e.initialDefect))

theorem retained (e : Events) :
    stopNow true e = true ↔ e.improved = true ∨ e.deathOrMissing = true := by
  simp [stopNow]

theorem changed_reference :
    stopNow true ⟨true,false,false,false,false⟩ = false ∧
    stopNow true ⟨false,true,false,false,false⟩ = true ∧
    overThirty 30 100 = false ∧ overThirty 31 100 = true := by decide +kernel

def afterStop (ground2or4 : Bool) (months : Nat) := ground2or4 && decide (months < 6)

theorem different_waits :
    refiling true 3 = true ∧ afterStop true 3 = true ∧ afterStop true 6 = false := by decide +kernel

end KzLaw.Insolvency
