import KzLaw.Kernel.Basic

/-! A vote and a quorum can have different numerators, denominators and
boundary conventions. A vote here is just a test of one count. Failure to
reach a threshold is not a ruling on tie breakers or on the motion. -/
namespace KzLaw.Ballots

inductive Cut where
  | majority | half | twoThirds | aboveTwoThirds | threeQuarters
  | fourFifths | unanimous | oneThird | nineteenTwentieths | twoFifths | fifteenPercent
  deriving Repr, DecidableEq

def minimum (n : Nat) : Cut → Nat
  | .majority => n/2+1
  | .half => (n+1)/2
  | .twoThirds => (2*n+2)/3
  | .aboveTwoThirds => 2*n/3+1
  | .threeQuarters => (3*n+3)/4
  | .fourFifths => (4*n+4)/5
  | .unanimous => n
  | .oneThird => (n+2)/3
  | .nineteenTwentieths => (19*n+19)/20
  | .twoFifths => (2*n+4)/5
  | .fifteenPercent => (3*n+19)/20

def reaches (n y : Nat) : Cut → Prop
  | .majority => 2*y > n
  | .half => 2*y ≥ n
  | .twoThirds => 3*y ≥ 2*n
  | .aboveTwoThirds => 3*y > 2*n
  | .threeQuarters => 4*y ≥ 3*n
  | .fourFifths => 5*y ≥ 4*n
  | .unanimous => y ≥ n
  | .oneThird => 3*y ≥ n
  | .nineteenTwentieths => 20*y ≥ 19*n
  | .twoFifths => 5*y ≥ 2*n
  | .fifteenPercent => 20*y ≥ 3*n

theorem exact_cut (n y : Nat) (c : Cut) : minimum n c ≤ y ↔ reaches n y c := by
  cases c <;> simp only [minimum, reaches] <;> omega

theorem sharp (n : Nat) (c : Cut) (h : n > 0) :
    minimum n c ≤ n ∧ reaches n (minimum n c) c ∧ ¬ reaches n (minimum n c - 1) c := by
  rw [← exact_cut, ← exact_cut]
  cases c <;> simp only [minimum] <;> omega

inductive Base where
  | members | present | participating | deputies | chamber | perChamber | perClass
  | allVotes | represented | votingShares | attendingShares | votingOnItem | adjustedShares
  | disinterestedShares | disinterestedDirectors | disinterestedTrustees | preference | activeJudges
  | remaining | founders | chamberMembers | registered | appointed | elected | owners
  | participatingOwners | delegates | eligible | eachCompany | creditors | attendingCreditors
  | workerBody | panel | perBody | perParty | experts | units | attendees
  deriving DecidableEq, Repr

inductive Purpose where
  | assent | attendance | initiative | restriction | composition
  deriving DecidableEq, Repr

structure Rule where
  site : Loc
  id : Nat
  line : Nat
  sha : Nat
  purpose : Purpose
  base : Base
  cut : Cut

def Rule.valid (r : Rule) : Bool := r.site.inForce && r.line != 0 && r.sha != 0

inductive Answer where
  | wrongBase | invalid | met | shortBy (gap : Nat)
  deriving Repr, DecidableEq

def tally (c : Cut) (n y : Nat) : Answer :=
  if n = 0 ∨ n < y then .invalid
  else if minimum n c ≤ y then .met else .shortBy (minimum n c - y)

def Rule.assess (r : Rule) (unit : Base) (n y : Nat) : Answer :=
  if unit = r.base then tally r.cut n y else .wrongBase

theorem supported (r : Rule) (u : Base) (n y : Nat) :
    r.assess u n y = .met ↔ u = r.base ∧ n ≠ 0 ∧ y ≤ n ∧ reaches n y r.cut := by
  rw [← exact_cut]
  simp only [Rule.assess, tally]
  split <;> simp_all <;> split <;> simp_all <;> omega

theorem enough (c : Cut) (n votes remaining : Nat) (h : votes+remaining ≤ n) (pos : 0 < n) :
    (∃ k ≤ remaining, tally c n (votes+k) = .met) ↔ minimum n c ≤ votes + remaining := by
  constructor
  · rintro ⟨k,hk,hv⟩
    unfold tally at hv
    split at hv
    · contradiction
    split at hv
    · omega
    contradiction
  · intro v
    exact ⟨remaining, Nat.le_refl _, by simp [tally, Nat.ne_of_gt pos, Nat.not_lt.mpr h,v]⟩

theorem two_thirds_boundary (n y : Nat) :
    (minimum n .twoThirds ≤ y ∧ y < minimum n .aboveTwoThirds) ↔ 3*y = 2*n := by
  simp only [minimum]
  omega

end KzLaw.Ballots
