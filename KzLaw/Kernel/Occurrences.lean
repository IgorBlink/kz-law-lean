import KzLaw.Kernel.Basic

/-! A printed address can name several positions. The order of the
positions is evidence, never a tie-breaker. The parser supplies source
lines and any independent evidence about the intended part or table. -/
namespace KzLaw.Occurrences

structure Place where
  index : Nat
  parsed : Nat
  line : Nat
  hash : Nat
  lead : Nat
  row13 : Nat
  deriving Repr

structure Group where
  art : Art
  path : String
  places : List Place

def liveAt (p : String) : List (String × Status) → Nat → List Nat
  | [], _ => []
  | (q,s)::xs, k =>
    let rest := liveAt p xs (k+1)
    if p == q && s == .inForce then k::rest else rest

def Group.correct (g : Group) (x : Place) : Bool :=
  (Loc.mk g.art g.path (some x.index)).inForce &&
  x.parsed > 0 && x.hash > 0 && x.lead < x.line &&
  (x.row13 == 0 || x.line < x.row13)

def Group.valid (g : Group) : Bool :=
  g.path != "" && 2 ≤ g.places.length &&
  g.places.map Place.index == liveAt g.path g.art.subs 0 &&
  g.places.all g.correct

theorem complete {g : Group} (ok : g.valid = true) :
    g.places.map Place.index = liveAt g.path g.art.subs 0 := by
  simp only [Group.valid, Bool.and_eq_true, beq_iff_eq] at ok
  exact ok.1.2

theorem supported {g : Group} (ok : g.valid = true) {x : Place} (hx : x ∈ g.places) :
    (Loc.mk g.art g.path (some x.index)).inForce = true := by
  simp only [Group.valid, Bool.and_eq_true, List.all_eq_true] at ok
  have h := ok.2 x hx
  simp only [Group.correct, Bool.and_eq_true] at h
  exact h.1.1.1.1

inductive Cue
  | absent
  | table13
  | leadLine (line : Nat)
  deriving Repr

def narrow (xs : List Place) : Cue → List Place
  | .absent => xs
  | .table13 => xs.filter (fun x => x.row13 != 0)
  | .leadLine n => xs.filter (fun x => n != 0 && x.lead == n)

def choose : List Place → Option Nat
  | [x] => some x.index
  | _ => none

theorem multiple (x y : Place) (xs : List Place) :
    choose (x::y::xs) = none := rfl

theorem unspecified {g : Group} (ok : g.valid = true) :
    choose (narrow g.places .absent) = none := by
  simp only [Group.valid, Bool.and_eq_true, decide_eq_true_eq] at ok
  have h := ok.1.1.2
  match he : g.places with
  | [] => simp [he] at h
  | [_] => simp [he] at h
  | _::_::_ => rfl

theorem selected {xs : List Place} {c : Cue} {i : Nat}
    (ok : choose (narrow xs c) = some i) :
    ∃ x ∈ xs, x.index = i ∧ narrow xs c = [x] := by
  have sub : ∀ y ∈ narrow xs c, y ∈ xs := by
    cases c <;> simp [narrow] <;> grind
  cases he : narrow xs c with
  | nil => simp [he, choose] at ok
  | cons x rest =>
    cases rest with
    | nil =>
      simp [he, choose] at ok
      exact ⟨x, sub x (by simp [he]), ok, rfl⟩
    | cons => simp [he, choose] at ok

structure Link where
  src : Loc
  line : Nat
  hash : Nat
  dest : Option Group
  cue : Cue
  expected : Option Nat

def Link.valid (r : Link) : Bool :=
  r.src.inForce && r.line > 0 && r.hash > 0 &&
  match r.dest with
  | none => false
  | some g => g.valid && choose (narrow g.places r.cue) == r.expected

end KzLaw.Occurrences
