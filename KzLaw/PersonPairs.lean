import KzLaw.Subjects

/-! Compare exactly one requirement from two definitions, independently
assuming all other conditions of each. These are witnesses against blind
substitution of a word. They do not show a conflict between the acts. -/
namespace KzLaw.PersonPairs
open KzLaw.Subjects KzLaw.Exceptions KzLaw.Definition
set_option maxHeartbeats 6500000

def passes (s : Rule) (company : Bool) : Evidence :=
  memberOf s.head established
    (if company then rejected else established)
    (if company then established else rejected) unknown established

def pair (as' : List Entry) (xs : List (Option Rule)) (i : Nat)
    (bs : List Entry) (ys : List (Option Rule)) (j : Nat)
    (company left right : Bool) : Bool :=
  match as'[i]?,xs[i]?,bs[j]?,ys[j]? with
  | some a,some (some x),some b,some (some y) =>
    accepts a x && accepts b y && a.site.art.act != b.site.art.act &&
    a.term == b.term && left != right &&
    passes x company == (if left then established else rejected) &&
    passes y company == (if right then established else rejected)
  | _,_,_,_ => false

noncomputable def checks : List Bool := [
  pair Definitions.D18.entries R18.rules 44 Definitions.D45.entries R45.rules 22 false false true,
  pair Definitions.D34.entries R34.rules 61 Definitions.D45.entries R45.rules 22 false false true,
  pair Definitions.D16.entries R16.rules 20 Definitions.D35.entries R35.rules 99 false true false,
  pair Definitions.D16.entries R16.rules 20 Definitions.D39.entries R39.rules 42 false true false,
  pair Definitions.D16.entries R16.rules 20 Definitions.D64.entries R64.rules 26 false true false,
  pair Definitions.D16.entries R16.rules 81 Definitions.D35.entries R35.rules 99 false true false,
  pair Definitions.D16.entries R16.rules 81 Definitions.D39.entries R39.rules 42 false true false,
  pair Definitions.D16.entries R16.rules 81 Definitions.D64.entries R64.rules 26 false true false,
  pair Definitions.D35.entries R35.rules 99 Definitions.D45.entries R45.rules 26 false false true,
  pair Definitions.D39.entries R39.rules 42 Definitions.D45.entries R45.rules 26 false false true,
  pair Definitions.D45.entries R45.rules 26 Definitions.D64.entries R64.rules 26 false true false,
  pair Definitions.D31.entries R31.rules 34 Definitions.D41.entries R41.rules 71 true true false,
  pair Definitions.D37.entries R37.rules 42 Definitions.D41.entries R41.rules 71 true true false,
  pair Definitions.D41.entries R41.rules 71 Definitions.D60.entries R60.rules 20 true false true,
  pair Definitions.D37.entries R37.rules 28 Definitions.D45.entries R45.rules 96 false true false]

theorem witnesses : checks.length = 15 ∧ checks.all id = true := by decide +kernel

end KzLaw.PersonPairs
