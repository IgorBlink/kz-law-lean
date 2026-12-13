import KzLaw.Procedures
import KzLaw.Acts.Z1100000380.S0

namespace KzLaw.ProcedureCases
open KzLaw.Procedure KzLaw.Exceptions

/-- Printed article, path and position in this edition. -/
structure Target where
  article : String
  path : String
  index : Nat
  deriving DecidableEq, Repr

def targets : List Target := [
  ⟨"16","1/1",1⟩, ⟨"16","1/5",5⟩, ⟨"16","1/8",8⟩, ⟨"16","1/11",11⟩,
  ⟨"16","1/12",12⟩, ⟨"16","1/13",13⟩, ⟨"16","1/14",14⟩, ⟨"16","1/15",15⟩,
  ⟨"17","1/5",7⟩, ⟨"17","1/6",8⟩, ⟨"17","1/7",9⟩, ⟨"17","1/8",10⟩, ⟨"17","3",14⟩]

noncomputable def position (t : Target) : Loc :=
  ⟨if t.article == "16" then Acts.Z1100000380.«a16» else Acts.Z1100000380.«a17»,
   t.path, some t.index⟩

theorem locations :
    (Loc.mk Acts.Z1100000380.«a11» "9" (some 8)).inForce = true ∧
    targets.length = 13 ∧ targets.Nodup ∧
    targets.all (fun t => (position t).art.num == t.article && (position t).inForce) = true :=
  by decide +kernel

inductive Language where
  | russian | kazakh
  deriving DecidableEq, Repr

/-- This comparison concerns only the effect of the single cross-reference.
    No conclusion follows about independent sources or which language controls. -/
def readScope (lang : Language) (memberOfGroup sameEdition : Bool) (t : Target) : Option Bool :=
  if memberOfGroup && sameEdition && targets.contains t then some (decide (lang = .russian)) else none

theorem opposed (t : Target) (g d : Bool) :
    readScope .russian g d t ≠ readScope .kazakh g d t ↔
    g = true ∧ d = true ∧ t ∈ targets := by
  simp [readScope]
  split <;> simp_all

theorem cannot_both (t : Target) (h : t ∈ targets) :
    ¬ ∃ b, readScope .russian true true t = some b ∧ readScope .kazakh true true t = some b := by
  intro ⟨b,r,k⟩
  exact (opposed t true true).mpr ⟨rfl,rfl,h⟩ (r.trans k.symm)

theorem not_listed :
    readScope .kazakh true true ⟨"16","1/2",2⟩ = none ∧
    readScope .russian true true ⟨"17","1/5",5⟩ = none := by decide

inductive Measure where
  | remainingYears | elapsedMonths | elapsedDays | frequency
  deriving DecidableEq, Repr

structure Limit where
  id : Nat
  measure : Measure
  bound : Nat
  months : Nat
  deriving Repr, DecidableEq

/-- An exact ratio of nonnegative magnitudes, or an integer count over the
    stated window. The dates, selection of the period, covered acts, eligibility
    and the effect of any later amendments are independent inputs. -/
def limits : List Limit := [
  ⟨3104,.remainingYears,4,0⟩, ⟨3187,.elapsedMonths,2,0⟩,
  ⟨10164,.elapsedDays,14,0⟩, ⟨11248,.frequency,1,6⟩,
  ⟨14530,.frequency,2,12⟩, ⟨14851,.frequency,1,120⟩, ⟨14926,.frequency,2,12⟩]

def direct (l : Limit) (n d : Nat) : Bool :=
  match l.measure with
  | .elapsedMonths | .elapsedDays => decide (l.bound*d ≤ n)
  | .frequency | .remainingYears => decide (n ≤ l.bound*d)

def prohibitedSide (l : Limit) (n d : Nat) : Bool :=
  match l.measure with
  | .elapsedMonths | .elapsedDays => decide (n < l.bound*d)
  | .frequency | .remainingYears => decide (l.bound*d < n)

def check (lang : Language) (l : Limit) (n d months : Nat) (confirmed : Bool) : Option Bool :=
  if confirmed && limits.contains l && d != 0 && months == l.months &&
     (l.measure != .frequency || d == 1) then
    some (if decide (lang = .russian) then direct l n d else !prohibitedSide l n d)
  else none

theorem complementary (l : Limit) (n d : Nat) : direct l n d = !prohibitedSide l n d := by
  cases l with
  | mk i m k w => cases m <;> simp [direct,prohibitedSide] <;> apply Bool.eq_iff_iff.mpr <;> simp

theorem same_limit (l : Limit) (n d m : Nat) (b : Bool) :
    check .russian l n d m b = check .kazakh l n d m b := by
  simp [check,complementary]

theorem boundary (l : Limit) (h : l ∈ limits) :
    check .russian l l.bound 1 l.months true = some true := by
  unfold check
  simp [h]
  cases l with
  | mk i m k w => cases m <;> simp [direct]

theorem no_denominator (l : Limit) (n m : Nat) :
    check .russian l n 0 m true = none := by simp [check]

theorem different_window (l : Limit) (n d m : Nat) (h : m ≠ l.months) :
    check .kazakh l n d m true = none := by simp [check,h]

theorem worked_examples :
    check .russian ⟨3104,.remainingYears,4,0⟩ 41 10 0 true = some false ∧
    check .kazakh ⟨10164,.elapsedDays,14,0⟩ 14 1 0 true = some true ∧
    check .russian ⟨11248,.frequency,1,6⟩ 2 1 6 true = some false ∧
    check .kazakh ⟨14530,.frequency,2,12⟩ 2 1 12 true = some true ∧
    check .russian ⟨14851,.frequency,1,120⟩ 1 1 12 true = none := by decide

def linked (items : List Entry) (offset : Nat) (a n p : String) (k : Action) (key : Nat) : Bool :=
  items[offset]?.any fun e =>
    e.act == a && e.article == n && e.path == p && e.kind == k && e.key == key &&
    e.sign == .positive && e.condition == (if k == .apply then .context else .limit) &&
    replay e key true established established == some (effect k .positive)

open KzLaw.Procedures

theorem bindings :
    linked P6.b8 44 "K1700000125" "211" "3" .«file» 0x70f0ff7b62eab89a66df03c9fb678e0d16a3c43bcbd5f99009d0128e182da702 = true ∧
    linked P7.b0 37 "K1700000125" "278" "6" .«set» 0x472b14b6a679b1f6ddffe67fc2155f5e91756a934bc5b24c7e7e1ed1da555c00 = true ∧
    linked P22.b5 39 "Z040000576_" "32" "3" .«conduct» 0xb746fcbd366ce7608d1218aff45401f3d15186d6b04945d54961fe5cd08664d4 = true ∧
    linked P24.b9 43 "Z100000274_" "6-2" "10" .«conduct» 0x5c4cb66b8acdfeddbc135e1eadb3b4bce7be040327c1dff9bfd8253a6299edf9 = true ∧
    linked P25.b5 11 "Z1100000380" "11" "9" .«apply» 0x07515c19f321147bdc1e00c9d5d85bd2369bfea60a2448a73f8d4824bb1ffddb = true ∧
    linked P32.b2 40 "Z2200000166" "29" "6" .«conduct» 0xc0659bd82fbea6a1e44e85db9a4e15e4548ddc284ef1c349aec0c7417feaab25 = true ∧
    linked P33.b0 1 "Z2400000103" "29" "5" .«provide» 0xaf8aead03ed028986a1ff221c5a9bd7642ee1209c3c94cb72f46aef552e01d8a = true ∧
    linked P33.b1 31 "Z2400000120" "11" "10" .«conduct» 0xeb3a7bcc842a9bcfba9ec1aaf21ab79f1e24bba9eb06be69f0ce2290ecf66fcf = true := by decide +kernel

end KzLaw.ProcedureCases
