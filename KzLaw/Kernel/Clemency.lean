import KzLaw.Kernel.Exceptions

/-! Local readings of three historical enactments. Scope, other exclusions,
applicability of earlier articles and any unsettled interpretation are
inputs. The calculator does not determine a person's eligibility. -/
namespace KzLaw.Clemency
open Exceptions

structure Term where
  months : Nat
  served : Nat
  deriving DecidableEq, Repr

def Term.valid (t : Term) : Bool := decide (0 < t.months ∧ t.served ≤ t.months)

inductive Test where
  | named (name : String)
  | cap (months : Nat)
  | served (denominator : Nat)
  | near
  deriving DecidableEq, Repr

structure Situation where
  scope : Evidence
  facts : String → Evidence
  prior : Nat → Evidence
  term : Option Term

def test (s : Situation) (x : Test) : Evidence :=
  match x with
  | .named name => s.facts name
  | _ =>
    match s.term with
    | none => unknown
    | some t =>
      if t.valid then
        let ok := match x with
          | .cap m => decide (t.months ≤ m)
          | .served d => decide (t.months ≤ d*t.served)
          | .near => decide (t.months-t.served < 6)
          | .named _ => false
        if ok then established else rejected
      else unknown

def allOf (s : Situation) : List Test → Evidence
  | [] => established
  | t :: ts => (test s t).meet (allOf s ts)

def anyOf (s : Situation) : List (List Test) → Evidence
  | [] => rejected
  | a :: bs => (allOf s a).either (anyOf s bs)

def excludedPrior (s : Situation) : List Nat → Evidence
  | [] => established
  | n :: ns => (s.prior n).flip.meet (excludedPrior s ns)

inductive Cut where
  | half | third | twoThirds
  deriving DecidableEq, Repr

structure Rule where
  year : Nat
  article : Nat
  item : Nat
  key : Nat
  effect : String
  alternatives : List (List Test)
  prior : List Nat
  cut : Option Cut
  deriving Repr

def evaluate (r : Rule) (s : Situation) : Evidence :=
  s.scope.meet ((excludedPrior s r.prior).meet (anyOf s r.alternatives))

theorem admitted (r : Rule) (s : Situation) :
    evaluate r s = established ↔
    s.scope = established ∧ excludedPrior s r.prior = established ∧
      anyOf s r.alternatives = established := by
  simp [evaluate,meet_clear]

theorem prior_resolved (s : Situation) (ns : List Nat) (h : excludedPrior s ns = established)
    (n : Nat) (m : n ∈ ns) : s.prior n = rejected := by
  induction ns with
  | nil => contradiction
  | cons a l ih =>
    rw [excludedPrior,meet_clear] at h
    rcases List.mem_cons.mp m with eq | mem
    · subst a
      have p := h.1
      cases e : s.prior n
      simp [e,Evidence.flip,established] at p
      simp [p,rejected]
    · exact ih h.2 mem

theorem earlier_applies (r : Rule) (s : Situation) (n : Nat) (m : n ∈ r.prior)
    (h : s.prior n ≠ rejected) : evaluate r s ≠ established :=
  fun ok => h (prior_resolved s _ ((admitted r s).mp ok).2.1 n m)

/-- Membership in an Article 1 category and the applicability of the
entire article are separate. Conditions outside the list may differ. -/
def listed (rules : List Rule) (year : Nat) (s : Situation) : Evidence :=
  anyOf s ((rules.filter fun r => r.year == year && r.article == 1 && r.item != 0).flatMap (·.alternatives))

def inject (s : Situation) (v : Evidence) : Situation :=
  {s with facts := fun k => if k == "listed" then v else s.facts k}

structure Ratio where
  removed : Nat
  retained : Nat
  den : Nat
  deriving DecidableEq, Repr

def split (c : Cut) (left : Nat) : Ratio :=
  match c with
  | .half => ⟨left,left,2⟩
  | .third => ⟨left,2*left,3⟩
  | .twoThirds => ⟨2*left,left,3⟩

theorem accounting (c : Cut) (n : Nat) :
    0 < (split c n).den ∧
    (split c n).removed + (split c n).retained = n*(split c n).den := by
  cases c <;> simp [split] <;> omega

structure RefList where
  year : Nat
  source : Nat
  targets : List Nat
  deriving Repr

def points (clock : RefList) (r : Rule) : Bool :=
  clock.year == r.year && clock.targets.contains r.article

/-- Only compute under an explicit cross-reference to the reduction
article. An absent pointer leaves the date open in this model. -/
def fromStart (clock : RefList) (r : Rule) (s : Situation) : Option Ratio := do
  let c ← r.cut
  let t ← s.term
  if points clock r && t.valid && decide (evaluate r s = established) then
    some (split c (t.months-t.served))
  else none

theorem unlisted (clock : RefList) (r : Rule) (s : Situation) (h : points clock r = false) :
    fromStart clock r s = none := by
  unfold fromStart
  cases r.cut <;> cases s.term <;> simp [h]

theorem linked (clock : RefList) (r : Rule) (s : Situation) (z : Ratio)
    (h : fromStart clock r s = some z) : points clock r = true ∧ evaluate r s = established := by
  unfold fromStart at h
  cases a : r.cut <;> cases b : s.term <;> simp [a,b] at h
  exact ⟨h.1.1.1,h.1.2⟩

def diff (clock : RefList) (rules : List Rule) : List Nat :=
  (rules.filter fun r => r.year == clock.year && r.item == 0 && r.cut.isSome &&
    !points clock r).map (·.article)

def valid (r : Rule) (loc : Loc) (act physical path : String) (idx : Option Nat) : Bool :=
  ((r.year == 1996 && act == "Z960000027_") || (r.year == 1999 && act == "Z990000415_") ||
   (r.year == 2000 && act == "Z000000134_")) &&
  loc.inForce && loc.art.act == act && loc.art.num == physical && loc.path == path &&
  loc.idx == idx && r.key != 0 && !r.effect.isEmpty && !r.alternatives.isEmpty &&
  r.alternatives.all (fun xs => !xs.isEmpty) && r.prior.all (fun k => k > 0 && k < r.article) &&
  if r.year == 2000 && ((r.article == 25 && r.item == 3) || r.article == 26)
  then physical == "25" && path == "0/2" && idx == some 1
  else physical == toString r.article &&
    if r.item == 0 then idx.isNone && path == ""
    else idx == some (r.item-1) && path == "0/" ++ toString r.item

end KzLaw.Clemency
