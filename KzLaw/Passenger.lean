import KzLaw.Lists.R59
import KzLaw.Lists.R61
import KzLaw.Lists.R69
import KzLaw.Lists.R74
import KzLaw.Acts.Z940007000_.S0

/-! Domestic journeys only. One accompanying eligible adult with the
required documents, Kazakhstan carrier and domestic rolling stock, no
taxi, no other concession. All ages are completed years on departure.
The free slot must be assigned to at most one child per adult.
Flags show which wording covers the case. They are not a fare algorithm.
The ministerial rule is a manually transcribed external premise.
-/
namespace KzLaw.Passenger
open KzLaw.Acts KzLaw.Lists

theorem sources :
    Z940007000_.a13.live "" = true ∧
    ["1","1/3"].all Z010000266_.a67.live = true ∧
    ["1","1/4","1/6"].all Z030000476_.a20.live = true ∧
    ["3","3/1","3/2"].all Z020000284_.a112.live = true ∧
    ["1","1/2"].all Z040000574_.a52.live = true := by decide +kernel

def points (gs : List Group) (i : Nat) : List String :=
  match gs[i]? with
  | none => []
  | some g => g.items.map (g.child · |>.path)

theorem lists :
    (points R59.groups 2).contains "1/3" = true ∧
    (points R61.groups 12).contains "3/1" = true ∧
    (points R61.groups 12).contains "3/2" = true ∧
    (points R69.groups 13).contains "1/4" = true ∧
    (points R69.groups 13).contains "1/6" = true ∧
    (points R74.groups 2).contains "1/2" = true := by decide +kernel

inductive Vehicle where
  | train | bus | ship | river | plane
  deriving Repr, DecidableEq

structure Trip where
  age : Nat
  seat : Bool
  freeSlot : Bool
  deriving Repr

structure Basis where
  free : Bool
  half : Bool
  deriving Repr, DecidableEq

/-- General transport statute, art. 13. "Half" for air refers to the
normal tariff. Other modes refer to the full ticket price. -/
def general (v : Vehicle) (t : Trip) : Basis :=
  let n := if v == .plane then 2 else 7
  ⟨decide (t.age < n) && !t.seat && t.freeSlot, decide (n ≤ t.age ∧ t.age < 15)⟩

/-- Rail art. 67(1)(3), road 20(1)(4,6), maritime 112(3)(1,2),
inland water 52(1)(2). The road provisions contribute independent grounds.
No aviation-specific provision has been supplied. -/
def sector (v : Vehicle) (t : Trip) : Option Basis :=
  let free := decide (t.age < 7) && !t.seat && t.freeSlot
  let middle := decide (7 ≤ t.age ∧ t.age < 15)
  match v with
  | .train => some ⟨free, middle && t.seat⟩
  | .bus => some ⟨free, (decide (t.age < 15) && t.seat) || middle⟩
  | .ship | .river => some ⟨free, middle⟩
  | .plane => none

theorem water (t : Trip) :
    sector .ship t = some (general .ship t) ∧ sector .river t = some (general .river t) := by
  exact ⟨rfl, rfl⟩

theorem road_extra (t : Trip) :
    sector .bus t = some ⟨false,true⟩ ∧ (general .bus t).half = false ↔
    t.age < 7 ∧ t.seat = true := by
  obtain ⟨n,s,f⟩ := t
  cases s <;> cases f <;> simp [sector,general] <;> omega

theorem general_disjoint (v : Vehicle) (t : Trip) :
    (general v t).free = true → (general v t).half = false := by
  cases v <;> simp [general] <;> intros <;> omega

/-- Order 545, para 267 in the version of order 112. Compare the literal
"не старше 7" with a strict cut at the seventh birthday. Slot=false covers
other children when the adult's free place has been allocated elsewhere. -/
inductive Limit where
  | throughSeven | underSeven
  deriving Repr, DecidableEq

def young (l : Limit) (n : Nat) : Bool :=
  match l with
  | .throughSeven => decide (n ≤ 7)
  | .underSeven => decide (n < 7)

def free267 (l : Limit) (t : Trip) : Bool := young l t.age && !t.seat && t.freeSlot
def extra267 (l : Limit) (t : Trip) : Bool := young l t.age && (t.seat || !t.freeSlot)
def band267 (t : Trip) : Bool := decide (7 ≤ t.age ∧ t.age < 15)
def adult267 (t : Trip) : Bool := decide (15 ≤ t.age)

theorem overlap (t : Trip) (l : Limit) :
    free267 l t = true ∧ band267 t = true ↔
    l = .throughSeven ∧ t.age = 7 ∧ t.seat = false ∧ t.freeSlot = true := by
  obtain ⟨n,s,f⟩ := t
  cases l <;> cases s <;> cases f <;> simp [free267,young,band267] <;> omega

theorem gap_between_texts (t : Trip) :
    free267 .throughSeven t ≠ (general .train t).free ↔
    t.age = 7 ∧ t.seat = false ∧ t.freeSlot = true := by
  obtain ⟨n,s,f⟩ := t
  cases s <;> cases f <;> simp [free267,young,general] <;> omega

theorem strict_matches (t : Trip) : free267 .underSeven t = (general .train t).free := rfl

/-- Even when two concessions are named, this does not imply that a child
must simultaneously pay two fares. Here is a possible choice function
with an explicit additional assumption of priority for a free trip. -/
inductive Choice where
  | free | concession | ordinary
  deriving Repr, DecidableEq

def preferFree (l : Limit) (t : Trip) : Choice :=
  if free267 l t then .free else if adult267 t then .ordinary else .concession

theorem choice_supported (l : Limit) (t : Trip) :
    match preferFree l t with
    | .free => free267 l t = true
    | .ordinary => adult267 t = true
    | .concession => extra267 l t = true ∨ band267 t = true := by
  by_cases h : free267 l t = true
  · simp [preferFree,h]
  by_cases h' : adult267 t = true
  · simp [preferFree,h,h']
  simp only [preferFree, ite_eq_right h, ite_eq_right h']
  obtain ⟨n,s,f⟩ := t
  cases l <;> cases s <;> cases f <;>
    simp [free267,young,extra267,adult267,band267] at * <;> omega

def freeCount (eligible : Nat) := min 1 eligible

theorem one_adult (eligible : Nat) : freeCount eligible ≤ 1 ∧
    freeCount eligible + (eligible - freeCount eligible) = eligible := by
  unfold freeCount
  omega

end KzLaw.Passenger
