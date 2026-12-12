import KzLaw.Kernel.Conditions

/-! The number of true answers can be any integer from the known yes count
to that count plus the number of unresolved rows. An explicit choice of one
option differs from "one or more". For a bare list of cases no connective
is silently selected. -/
namespace KzLaw.Alternatives
open Lists Lists.Fact Conditions

structure Tally where
  yeses : Nat
  unknown : Nat
  deriving DecidableEq, Repr

def add (t : Tally) : Fact → Tally
  | .yes => ⟨t.yeses + 1,t.unknown⟩
  | .missing => ⟨t.yeses,t.unknown + 1⟩
  | .no => t

def tally (xs : List Fact) : Tally := xs.foldl add ⟨0,0⟩

def fits (t : Tally) (n : Nat) : Prop := t.yeses ≤ n ∧ n ≤ t.yeses + t.unknown

def resolution (single : Bool) (t : Tally) : Fact :=
  if t.yeses+t.unknown = 0 ∨ (single ∧ 1 < t.yeses) then no
  else if 0 < t.yeses ∧ (!single ∨ t.unknown = 0) then yes
  else missing

def allowed (single : Bool) (n : Nat) : Prop := 0 < n ∧ (single = true → n = 1)

theorem all_completions (s : Bool) (t : Tally) :
    resolution s t = yes ↔ ∀ n, fits t n → allowed s n := by
  obtain ⟨a,b⟩ := t
  constructor
  · intro h n hn
    cases s <;> simp [resolution,allowed,fits] at h hn ⊢ <;>
      (repeat' first | split at h | contradiction) <;> omega
  · intro h
    have l := h a ⟨by simp, by simp⟩
    have r := h (a+b) ⟨by simp, by simp⟩
    cases s <;> simp [resolution,allowed] at l r ⊢ <;>
      (repeat' first | split | contradiction | rfl | omega)

theorem no_completion (s : Bool) (t : Tally) :
    resolution s t = no ↔ ¬∃ n, fits t n ∧ allowed s n := by
  obtain ⟨a,b⟩ := t
  constructor
  · rintro h ⟨n,hn,ok⟩
    unfold resolution at h
    split at h
    · cases s <;> simp [allowed,fits] at * <;> omega
    · split at h <;> contradiction
  · intro h
    have w : ¬(fits ⟨a,b⟩ (max a 1) ∧ allowed s (max a 1)) := fun p => h ⟨_,p⟩
    cases s <;> simp [resolution,allowed,fits] at w ⊢ <;>
      (repeat' first | split | contradiction | rfl | omega)

theorem totals (xs : List Fact) (t : Tally) :
    xs.foldl add t = ⟨t.yeses + xs.count yes, t.unknown + xs.count missing⟩ := by
  induction xs generalizing t with
  | nil => simp
  | cons f xs ih =>
    cases f <;> rw [List.foldl_cons,ih] <;> simp [add] <;> omega

def judge (b : Batch) (xs : List Fact) : Fact :=
  if xs.length != b.rows.length || xs.isEmpty then missing
  else match b.relation with
    | .oneChoice => resolution true (tally xs)
    | .oneOrMore => resolution false (tally xs)
    | _ => missing

theorem only_explicit (b : Batch) (xs : List Fact) (h : judge b xs ≠ missing) :
    xs.length = b.rows.length ∧ (b.relation = .oneChoice ∨ b.relation = .oneOrMore) := by
  cases b with
  | mk _ _ _ k _ =>
    cases k <;> simp [judge] at h ⊢ <;> exact h.1

theorem one_not_many :
    resolution true (tally [yes,missing]) = missing ∧
    resolution true (tally [yes,yes]) = no ∧
    resolution false (tally [yes,yes]) = yes ∧
    resolution false (tally [no,missing]) = missing := by decide +kernel

end KzLaw.Alternatives
