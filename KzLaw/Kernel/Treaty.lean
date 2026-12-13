import KzLaw.Kernel.Effect
import KzLaw.Kernel.Exceptions

/-! Treaty directions and dates in domestic enactments. A direction alone
supplies no exchange of instruments, commencement date or status. -/
namespace KzLaw.Treaty
open Exceptions

inductive Move where
  | ratification | accession | denunciation
  deriving DecidableEq, Repr

inductive Comparison where
  | neither | oneSided | differentAction | incomplete
  | sameOrder | reordered | singleDifference | differentLists
  deriving DecidableEq, Repr

def calendar (stamp : Nat) : Effect.Date :=
  ⟨stamp / 10000,stamp / 100 % 100,stamp % 100⟩

structure Passage where
  first : Nat
  last : Nat
  sha : Nat
  action : Move
  dates : List Nat
  deriving Repr

def Passage.valid (p : Passage) : Bool :=
  decide (0 < p.first ∧ p.first ≤ p.last ∧ 0 < p.sha) &&
  p.dates.all (fun d => (calendar d).valid)

structure Entry where
  act : String
  key : Nat
  category : Move
  ru : Option Passage
  kk : Option Passage
  deriving Repr

def Entry.checked (e : Entry) : Bool :=
  !e.act.isEmpty && e.key != 0 &&
    [e.ru,e.kk].all (fun p => p.all (fun x => x.valid && decide (x.action = e.category)))

def put (n : Nat) : List Nat → List Nat
  | [] => [n]
  | x::xs => if n ≤ x then n::x::xs else x::put n xs

def order : List Nat → List Nat
  | [] => []
  | x::xs => put x (order xs)

theorem put_perm (n : Nat) (xs : List Nat) : (n::xs).Perm (put n xs) := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons x xs ih =>
    rw [put]
    split
    · exact List.Perm.refl _
    · exact (List.Perm.swap x n xs).trans (List.Perm.cons x ih)

theorem order_perm (xs : List Nat) : xs.Perm (order xs) := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons x xs ih => exact (List.Perm.cons x ih).trans (put_perm x _)

def dates (xs ys : List Nat) : Comparison :=
  if xs.isEmpty || ys.isEmpty then .incomplete
  else if xs == ys then .sameOrder
  else if order xs == order ys then .reordered
  else if xs.length == 1 && ys.length == 1 then .singleDifference else .differentLists

def compare (e : Entry) : Comparison :=
  match e.ru,e.kk with
  | none,none => .neither
  | some _,none | none,some _ => .oneSided
  | some a,some b => if a.action = b.action then dates a.dates b.dates else .differentAction

/-- Conditional reading of a direction in one selected language. The
reviewer must verify the object and any declarations or reservations. -/
def direction (e : Entry) (key : Nat) (kazakh : Bool) (scope object : Evidence) : Option Move :=
  if e.key == key && e.checked && decide (scope.meet object = established) then
    (if kazakh then e.kk else e.ru).map (·.action)
  else none

theorem requires_review (e : Entry) (key : Nat) (k : Bool) (s o : Evidence) (m : Move)
    (h : direction e key k s o = some m) :
    e.key = key ∧ e.checked = true ∧ s = established ∧ o = established := by
  unfold direction at h
  split at h
  · rename_i ok
    simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,meet_clear] at ok
    exact ⟨ok.1.1,ok.1.2,ok.2⟩
  · contradiction

theorem no_invention (e : Entry) (key : Nat) (k : Bool) (s o : Evidence)
    (h : (if k then e.kk else e.ru) = none) : direction e key k s o = none := by
  simp [direction,h]

theorem permutation (xs ys : List Nat) (h : dates xs ys = .reordered) :
    xs.Perm ys ∧ xs ≠ ys := by
  unfold dates at h
  split at h
  · contradiction
  · split at h
    · contradiction
    · rename_i neq
      split at h
      · rename_i eq
        simp only [beq_iff_eq] at eq neq
        constructor
        · have p := order_perm xs
          rw [eq] at p
          exact p.trans (order_perm ys).symm
        · exact neq
      · split at h <;> contradiction

theorem singleton (x y : Nat) (h : x ≠ y) : dates [x] [y] = .singleDifference := by
  simp [dates,order,put,h]

theorem duplicates : dates [20140529,20140529] [20140529] = .differentLists ∧
    dates [20070907,20071101] [20071101,20070907] = .reordered ∧
    dates [] [] = .incomplete := by decide +kernel

end KzLaw.Treaty
