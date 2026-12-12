import KzLaw.Authority
import KzLaw.Deadlines.T1
import KzLaw.Deadlines.T9
import KzLaw.Deadlines.T10
import KzLaw.Acts.K1400000231.S0

/-! Four readings of a pair of provisions with a common subject.
An apparent difference in counting is not a finding of invalidity.
Day positions and shift lengths are natural numbers, not timestamps. -/
namespace KzLaw.TimeCases
open Acts Deadlines Effect
set_option maxRecDepth 4000
set_option maxHeartbeats 6000000

theorem sources :
    ["1","2","3"].all Z1600000480.a14.live = true ∧
    K2000000350.a64.live "3" = true ∧ ["1","2","3"].all K2000000350.a65.live = true ∧
    ["1","2","3","5"].all K2000000350.a76.live = true ∧
    ["2","3","4"].all K1400000231.a48.live = true ∧
    K1400000231.a409.live "4" = true ∧ K1400000231.a411.live "2" = true ∧
    K2100000400.a95.live "3" = true := by decide +kernel

def traces (rows : List Span) (i : Nat) (a n p : String) (spec : Spec) : Bool :=
  match rows[i]? with
  | none => false
  | some x => x.valid && x.source.art.act == a && x.source.art.num == n &&
               x.source.path == p && x.spec == spec

theorem anchors :
    traces T1.spans 57 "K1400000231" "409" "4" ⟨.daily,7,.upper,.fromDay⟩ = true ∧
    traces T1.spans 58 "K1400000231" "411" "2" ⟨.daily,15,.upper,.fromMoment⟩ = true ∧
    traces T1.spans 59 "K1400000231" "411" "2" ⟨.daily,3,.lower,.fromMoment⟩ = true ∧
    traces T9.spans 87 "K2000000350" "65" "1" ⟨.work,3,.upper,.fromDay⟩ = true ∧
    traces T9.spans 88 "K2000000350" "65" "2" ⟨.work,3,.upper,.fromDay⟩ = true ∧
    traces T9.spans 98 "K2000000350" "76" "1" ⟨.work,15,.length,.fromDay⟩ = true ∧
    traces T9.spans 99 "K2000000350" "76" "3" ⟨.months,2,.upper,.fromDay⟩ = true ∧
    traces T9.spans 100 "K2000000350" "76" "3" ⟨.work,3,.upper,.fromDay⟩ = true ∧
    traces T10.spans 115 "K2100000400" "95" "3" ⟨.work,5,.upper,.after⟩ = true ∧
    traces T10.spans 116 "K2100000400" "95" "3" ⟨.work,30,.lower,.fromDate⟩ = true :=
  by decide +kernel

/-! Art.14, law on legal acts. Three constrained inputs. The special case
is a constitutional term tied to a named constitutional event only. -/
inductive Basis where
  | date | event | constitutionalEvent
  deriving Repr, DecidableEq

inductive Reading where
  | ruTwo | kkTwo | three
  deriving Repr, DecidableEq

def first (r : Reading) (b : Basis) : Nat :=
  match r,b with
  | _, .constitutionalEvent => 0
  | .three, _ | .ruTwo, .date => 1
  | _, _ => 0

def rawDay (r : Reading) (b : Basis) (n : Nat) := first r b + (n - 1)

theorem exact_difference (b : Basis) (n : Nat) :
    (rawDay .ruTwo b n ≠ rawDay .three b n ↔ b = .event) ∧
    (rawDay .ruTwo b n ≠ rawDay .kkTwo b n ↔ b = .date) ∧
    (rawDay .kkTwo b n ≠ rawDay .three b n ↔ b ≠ .constitutionalEvent) := by
  cases b <;> simp [rawDay,first] <;> omega

theorem no_tie_breaker (day : Nat) :
    Authority.precedence .statute .statute day day .neither = .undecided := by
  simp [Authority.precedence, Authority.rank, Authority.newer]

/-- The raw bounds are adjacent. Equality after rolling both forward
depends on whether the earlier day is closed. An incomplete calendar
cannot be used as evidence that two endpoints coincide. -/
theorem adjust_iff (openEarlier : Bool) (later : List Bool) (d : Nat)
    (enough : workOffset later 0 = some d) :
    workOffset (openEarlier::later) 0 = some (d+1) ↔ openEarlier = false :=
  merge openEarlier later d enough

def due (r : Reading) (b : Basis) (n : Nat) (days : List Bool) : Option Nat :=
  if n == 0 then none else adjust days (rawDay r b n)

theorem same_end_iff (n result : Nat) (days : List Bool)
    (resolved : due .three .event (n+1) days = some result) :
    due .ruTwo .event (n+1) days = some result ↔ days[n]? = some false := by
  simp [due,rawDay,first,Nat.add_comm 1] at resolved ⊢
  exact roll_adjacent days n result resolved

theorem weekend :
    due .ruTwo .event 2 [true,true,false,false,true] = some 1 ∧
    due .three .event 2 [true,true,false,false,true] = some 4 ∧
    due .ruTwo .event 2 [true,false,false,true] = some 3 ∧
    due .three .event 2 [true,false,false,true] = some 3 := by decide +kernel

/-! Administrative procedure: the first day in the list is receipt
by the competent authority. Referral delivery and dispatch are different
events. Special lengths and extensions must be checked independently. -/
def registration (days : List Bool) (afterHours : Bool) : Option Nat :=
  adjust days (if afterHours then 1 else 0)

def afterWork (days : List Bool) (base n : Nat) : Option Nat := do
  if n == 0 then none else
  let x ← workOffset (days.drop (base+1)) (n-1)
  return base+1+x

def procedure (days : List Bool) (afterHours redirected : Bool) : Option Nat := do
  let start ← if redirected then some 0 else registration days afterHours
  afterWork days start 15

theorem referral (days : List Bool) (late : Bool) :
    procedure days late true = afterWork days 0 15 := by rfl

theorem registered_now (days : List Bool) (late : Bool) (h : registration days late = some 0) :
    procedure days late true = procedure days late false := by simp [procedure,h]

def week (firstWeekday n : Nat) : List Bool :=
  (List.range n).map fun i => decide ((firstWeekday+i) % 7 < 5)

theorem friday :
    registration (week 4 32) true = some 3 ∧
    procedure (week 4 32) true true = some 21 ∧
    procedure (week 4 32) true false = some 24 ∧
    afterWork (week 4 32) 0 3 = some 5 ∧
    procedure (week 4 10) true false = none := by decide +kernel

structure Extension where
  empowered : Bool
  justified : Bool
  reasonable : Bool
  factFinding : Bool
  decision : Date
  endDate : Date

/-- Calendar cap before any art.76(5) shift. Notification within three
working days of extension is a separate question. -/
def Extension.allowed (e : Extension) : Bool :=
  let cap := move e.decision 2
  e.empowered && e.justified && e.reasonable && e.factFinding &&
    e.decision.valid && cap.valid && e.endDate.valid &&
    e.decision.ordinal ≤ e.endDate.ordinal && e.endDate.ordinal ≤ cap.ordinal

theorem cap (e : Extension) (h : e.allowed = true) :
    e.endDate.ordinal ≤ (move e.decision 2).ordinal := by
  simp only [Extension.allowed,Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

/-! Private prosecution hearing. Day zero is court receipt. 'delivery'
is actual receipt of the copy with explanations, never the dispatch date.
Both the inclusive third day and completion of three whole days are
exposed. End shifts are inputs, not inferred from case type. -/
def floorDay (delivery : Nat) (fullDays : Bool) (shift : Nat) :=
  delivery + 3 + (if fullDays then 1 else 0) + shift

def possible (delivery : Nat) (fullDays : Bool) (lowShift highShift d : Nat) : Prop :=
  floorDay delivery fullDays lowShift ≤ d ∧ d ≤ 15 + highShift

theorem feasible (delivery : Nat) (fullDays : Bool) (lo hi : Nat) :
    (∃ d, possible delivery fullDays lo hi d) ↔
      delivery + lo + (if fullDays then 1 else 0) ≤ 12 + hi := by
  unfold possible floorDay
  constructor
  · rintro ⟨d,h⟩
    omega
  · intro h
    exact ⟨15+hi,by omega⟩

theorem early_copy (delivery : Nat) (fullDays : Bool) (h : delivery ≤ 7) :
    ∃ d, possible delivery fullDays 0 0 d := by
  rw [feasible]
  cases fullDays <;> simp <;> omega

theorem late_copy (delivery : Nat) (fullDays : Bool) (h : 12 < delivery) :
    ¬ ∃ d, possible delivery fullDays 0 0 d := by
  rw [feasible]
  omega

theorem boundary_cases :
    (∃ d, possible 12 false 0 0 d) ∧ (¬ ∃ d, possible 12 true 0 0 d) ∧
    (∃ d, possible 13 false 0 1 d) := by simp only [feasible]; decide

/-- Two different predicates in Environmental Code 95. Inputs are
counts of working days, not absolute dates. -/
def publicAccess (placement visible : Nat) : Bool :=
  Relation.upper.holds 5 placement && Relation.lower.holds 30 visible

theorem independent (p v : Nat) :
    publicAccess p v = true ↔ p ≤ 5 ∧ 30 ≤ v := by simp [publicAccess,Relation.holds]

theorem compatible : publicAccess 5 30 = true ∧ publicAccess 6 31 = false ∧
    publicAccess 4 29 = false := by decide +kernel

end KzLaw.TimeCases
