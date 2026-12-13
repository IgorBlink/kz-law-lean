import KzLaw.Kernel.Exceptions

namespace KzLaw.HeadingReadings
open Exceptions

/-- The scope input includes all conditions and legal qualifications beyond the selected words. -/
structure Clause where
  act : String
  article : String
  kind : String
  effect : String
  source : Nat
  choices : List (List String)
  thousands : Option Nat

def branch (facts : String → Evidence) : List String → Evidence
  | [] => established
  | k :: ks => (facts k).meet (branch facts ks)

def alternatives (facts : String → Evidence) : List (List String) → Evidence
  | [] => rejected
  | a :: bs => (branch facts a).either (alternatives facts bs)

def test (c : Clause) (scope : Evidence) (facts : String → Evidence) : Evidence :=
  scope.meet (alternatives facts c.choices)

theorem scope_required (c : Clause) (s : Evidence) (f : String → Evidence)
    (h : test c s f = established) : s = established := (meet_clear _ _ |>.mp h).1

def verified (c : Clause) (l : Loc) : Bool :=
  l.inForce && l.art.act == c.act && l.art.num == c.article && l.path == "" &&
  l.idx.isNone && c.source != 0 && !c.choices.isEmpty && c.choices.all (fun xs => !xs.isEmpty) &&
  decide (test c established (fun _ => established) = established) &&
  decide (test c established (fun _ => rejected) = rejected) &&
  decide (test c established (fun _ => unknown) = unknown) &&
  decide (test c established (fun _ => disputed) = disputed) &&
  (c.kind == "amount") == c.thousands.isSome

end KzLaw.HeadingReadings
