import KzLaw.Sanctions.S2
import KzLaw.Sanctions.S6
import KzLaw.Sanctions.S20
import KzLaw.Sanctions.S34
import KzLaw.Sanctions.S27
import KzLaw.Sanctions.S32
import KzLaw.Sanctions.S33
import KzLaw.Sanctions.S36

/-! Local tests of alternative readings. Do not infer a choice of reading,
liability, the effect of a general provision, or a decision about a person. -/
namespace KzLaw.SanctionCases
open Sanctions

def trace (rs : List Rule) (i : Nat) (article path : String) (head : Kind) (amounts : List Nat) : Bool :=
  match rs[i]? with
  | none => false
  | some r => r.site.art.act == "K1400000235" && r.site.art.num == article &&
      r.site.path == path && r.kind == head && r.bands.map Band.high == amounts

def scales (rs : List Rule) (i : Nat) (article path : String) : Bool :=
  match rs[i]? with
  | none => false
  | some r => r.site.art.act == "K1400000226" && r.site.art.num == article &&
      r.site.path == path && ((r.bands.take 2).map fun b => (b.kind,b.low,b.high,b.origin)) ==
        [(.fine,3000,7000,.bilingual),(.correction,3000,7000,.same)]

theorem thousands : scales S2.rules 35 "179" "4" = true ∧
    scales S6.rules 48 "293" "2" = true := by decide +kernel

def table : List Nat := [40,80,120,200,80,130,180,280,180,480,780,1000]
def actors : List Actor := [.person,.small,.medium,.large]

set_option maxHeartbeats 3000000 in
theorem weights :
    trace S33.rules 79 "571" "6" .fine table = true ∧
    (S33.rules[79]?.map fun r => r.bands.map Band.actor) = some (actors ++ actors ++ actors) ∧
    ((S33.rules[79]?.map fun r => r.bands.all fun b =>
        b.kind == .fine && b.bound == .exact) = some true) := by decide +kernel

theorem sender :
    trace S34.rules 2 "571" "9" .fine [30,50,80,100] = true := by decide +kernel

theorem accounting :
    trace S20.rules 61 "239" "3" .fine [] = true ∧
    trace S20.rules 62 "239" "4" .fine [] = true := by decide +kernel

theorem verb :
    trace S27.rules 16 "402" "4" .unstated [] = true ∧
    project .unstated (some true) = .checkText := by decide +kernel

theorem branches :
    trace S32.rules 36 "517" "3/1" .warning [] = true ∧
    trace S32.rules 37 "517" "3/2" .fine [10] = true ∧
    trace S32.rules 38 "517" "3/3" .fine [15] = true ∧
    trace S32.rules 39 "517" "4" .fine [25] = true ∧
    trace S36.rules 14 "623" "0/1" .fine [7] = true ∧
    trace S36.rules 15 "623" "0/2" .fine [5] = true ∧
    trace S36.rules 16 "623" "0/3" .fine [5] = true ∧
    trace S36.rules 17 "623" "0/4" .fine [7] = true := by decide +kernel

/-- Kilograms in excess, not total vehicle mass. The lower bound of
each bracket is inclusive in both readings of "от". -/
def first (inclusive : Bool) (kg : Nat) : Bool :=
  decide (1000 ≤ kg ∧ (kg < 5000 ∨ (inclusive = true ∧ kg = 5000)))
def second (inclusive : Bool) (kg : Nat) : Bool :=
  decide (5000 ≤ kg ∧ (kg < 10000 ∨ (inclusive = true ∧ kg = 10000)))
def third (kg : Nat) : Bool := decide (10000 ≤ kg)

theorem overlap (inc : Bool) (kg : Nat) :
    ((first inc kg = true ∧ second inc kg = true) ∨
     (second inc kg = true ∧ third kg = true) ∨
     (first inc kg = true ∧ third kg = true)) ↔
     inc = true ∧ (kg = 5000 ∨ kg = 10000) := by
  simp only [first,second,third,decide_eq_true_eq]
  cases inc <;> simp <;> omega

theorem covered (inc : Bool) (kg : Nat) :
    (first inc kg = true ∨ second inc kg = true ∨ third kg = true) ↔ 1000 ≤ kg := by
  simp only [first,second,third,decide_eq_true_eq]
  omega

def alternatives (column : Fin 4) (inc : Bool) (kg : Nat) : List Nat :=
  (if first inc kg then [table[column.val]?.getD 0] else []) ++
  (if second inc kg then [table[column.val+4]?.getD 0] else []) ++
  (if third kg then [table[column.val+8]?.getD 0] else [])

theorem differences : ∀ c : Fin 4,
    alternatives c true 5000 ≠ alternatives c false 5000 ∧
    alternatives c true 10000 ≠ alternatives c false 10000 ∧
    (alternatives c true 5000).Nodup ∧ (alternatives c true 10000).Nodup := by decide +kernel

theorem everywhere_else (c : Fin 4) (kg : Nat) (a : kg ≠ 5000) (b : kg ≠ 10000) :
    alternatives c true kg = alternatives c false kg := by
  simp [alternatives,first,second,a,b]

/-- Part 9 refers to the consignor at loading, with a *strict* threshold
on the weight path. No claim is made about its dimensional alternative. -/
def senderWeight (kg : Nat) : Bool := decide (1000 < kg)
theorem sender_boundary (kg : Nat) :
    (first false kg = true ∧ senderWeight kg = false) ↔ kg = 1000 := by
  simp [first,senderWeight]; omega

/-- Minutes of elapsed time in a simplified 24-hour clock. For "в течение"
we include the last minute. Only the meaning of "до истечения" varies.
Part 4 requires a separate finding of evasion. -/
inductive Stage where
  | noDelay | warning | ten | fifteen | boundary | needEvasion | fourth
  deriving Repr, DecidableEq

def late (inc evasive : Bool) (t : Nat) : Stage :=
  if t = 0 then .noDelay else
  if t ≤ 4320 then .warning else
  if t < 7200 ∨ (inc ∧ t = 7200) then .ten else
  if 7200 < t ∧ (t < 14400 ∨ (inc ∧ t = 14400)) then .fifteen else
  if 14400 < t then (if evasive then .fourth else .needEvasion) else .boundary

theorem endpoints (inc evasive : Bool) (t : Nat) :
    late inc evasive t = .boundary ↔ inc = false ∧ (t = 7200 ∨ t = 14400) := by
  cases inc <;> cases evasive <;> simp [late]
  all_goals repeat' split
  all_goals simp_all <;> omega

theorem separate (inc evasive : Bool) (t : Nat) :
    late inc evasive t = .fourth ↔ 14400 < t ∧ evasive = true := by
  cases inc <;> cases evasive <;> simp [late]
  all_goals repeat' split
  all_goals simp_all <;> omega

/-- Code arts. 44(2), 65(1), 66(1). Only an upper-bound comparison for
a fine imposed on the individual. Percentages, reassignment and cumulative
penalties are outside this test. -/
def ceiling (age : Nat) : Option Nat :=
  if age < 16 then none else if age < 18 then some 10 else Actor.person.limit

theorem minor (age : Nat) :
    ceiling age = some 10 ↔ 16 ≤ age ∧ age < 18 := by
  unfold ceiling
  split <;> simp [Actor.limit] <;> try omega

theorem extra_limit (v : Nat) : (v ≤ 200 ∧ ¬ v ≤ 10) ↔ 11 ≤ v ∧ v ≤ 200 := by omega



/-- Article 239. All amounts use the same arbitrary monetary unit. m is
one MRP. The unrecorded amount, incorrectly recorded amount and distortion
are separate inputs. No statutory rounding method is inferred. -/
def strictFourth (m distortion base f : Nat) : Prop :=
  100*m < distortion ∧ 100*m ≤ f ∧ f ≤ 4000*m ∧ 20*f ≤ base

theorem exists_fourth (m distortion base : Nat) :
    (∃ f, strictFourth m distortion base f) ↔ 100*m < distortion ∧ 2000*m ≤ base := by
  unfold strictFourth
  constructor
  · rintro ⟨f,h⟩; omega
  · intro h; exact ⟨100*m,by omega⟩

/-- A second reading gives priority to the monetary floor. Return the upper
endpoint multiplied by 20, retaining exact fractions. -/
def upper20 (m base : Nat) := max (2000*m) (min (80000*m) base)

theorem floor_wins (m base : Nat) : base < upper20 m base ↔ base < 2000*m := by
  unfold upper20; omega

theorem both_readings (m d b : Nat) (qualifies : 100*m < d) :
    (¬ ∃ f, strictFourth m d b f) ↔ b < upper20 m b := by
  rw [exists_fourth, floor_wins]; omega

def thirdAmount5 (m base : Nat) := max (500*m) (min (20000*m) base)

theorem percent_may_exceed (m base : Nat) :
    5 * (2000*m) < thirdAmount5 m base ↔ 0 < m ∧ 10000*m < base := by
  unfold thirdAmount5; omega

end KzLaw.SanctionCases
