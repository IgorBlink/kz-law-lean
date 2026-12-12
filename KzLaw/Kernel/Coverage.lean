import KzLaw.Kernel.Basic

/-! One accounting label per position. The labels describe the state of the
project, not the truth or completeness of a legal proposition. Article-level
entries have a separate denominator. -/
namespace KzLaw.Coverage

inductive Tag where
  | excluded | ambiguous | manual | listRule | related | fragment | unmodelled | clause | interval | sanction | gate | subject | dependency | percentage | age
  deriving DecidableEq, Repr

/-- A little-endian hexadecimal digit for each printed position. The reserved
digit F terminates the article, including an article with no positions. -/
def digit (d : Nat) : Option Tag :=
  match d with
  | 0 => some .excluded
  | 1 => some .ambiguous
  | 2 => some .manual
  | 3 => some .listRule
  | 4 => some .related
  | 5 => some .fragment
  | 6 => some .unmodelled
  | 7 => some .clause
  | 8 => some .interval
  | 9 => some .sanction
  | 10 => some .gate
  | 11 => some .subject
  | 12 => some .dependency
  | 13 => some .percentage
  | 14 => some .age
  | _ => none

def checkRow (active : Bool) : List (String × Status) → Nat → Bool
  | [], n => n == 15
  | (_,s)::xs, n =>
    match digit (n % 16) with
    | none => false
    | some t =>
      ((t != .excluded) == (active && s == .inForce)) && checkRow active xs (n / 16)

theorem first (a : Bool) (name : String) (s : Status) (xs : List (String × Status)) (n : Nat)
    (ok : checkRow a ((name,s)::xs) n = true) :
    (∃ t, digit (n % 16) = some t ∧ (t != .excluded) = (a && s == .inForce)) ∧
    checkRow a xs (n / 16) = true := by
  simp only [checkRow] at ok
  split at ok
  · contradiction
  · rename_i t h
    simp only [Bool.and_eq_true, beq_iff_eq] at ok
    exact ⟨⟨t,h,ok.1⟩,ok.2⟩

def check : List Art → List Nat → Bool
  | [], [] => true
  | a::as, n::ns => checkRow (a.status == .inForce) a.subs n && check as ns
  | _, _ => false

theorem all_articles (arts : List Art) (codes : List Nat) (h : check arts codes = true) :
    arts.length = codes.length := by
  induction arts generalizing codes with
  | nil => cases codes <;> simp_all [check]
  | cons a as ih =>
    cases codes with
    | nil => contradiction
    | cons c cs =>
      simp only [check, Bool.and_eq_true] at h
      exact congrArg Nat.succ (ih cs h.2)

theorem none_left (a : Bool) (n : Nat) : checkRow a [] n = true ↔ n = 15 := by
  simp [checkRow]
end KzLaw.Coverage
