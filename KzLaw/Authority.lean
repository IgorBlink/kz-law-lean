import KzLaw.Kernel.Effect
import KzLaw.Acts.Z1600000480.S0

/-! Decision procedures for selected clauses of Z1600000480. These compare
*already identified* conflicting rules. No title, cross-reference or difference
in wording is sufficient evidence of a conflict. A rule outside the hierarchy
requires a separate legal basis. Dates are days, not years of adoption. -/
namespace KzLaw.Authority
open KzLaw.Effect KzLaw.Acts.Z1600000480

theorem locations :
    ["1","2","2/1","2/2","2/3","2/4","2/5","2/6","2/7","2/8","2/9","2/10","3","4","5"].all a10.live = true ∧
    ["1","2","3"].all a12.live = true ∧
    ["2","3/1","3/1-1","3/2","3/3","4","5"].all a42.live = true ∧
    ["1","2","3","4"].all a43.live = true := by decide +kernel

/-- For derivative acts pass the main act's level (art. 10(4)). The ministerial
tier also includes the other central bodies enumerated in art. 10(2)(8). -/
inductive Tier where
  | constitution | constitutionAmendment | constitutionalLaw | code | statute
  | presidentialDecree | kurultai | cabinet | centralBody | department | localGov
  | outside
  deriving DecidableEq, Repr

def rank : Tier → Option Nat
  | .constitution => some 0
  | .constitutionAmendment => some 1
  | .constitutionalLaw => some 2
  | .code => some 3
  | .statute => some 4
  | .presidentialDecree => some 5
  | .kurultai => some 6
  | .cabinet => some 7
  | .centralBody => some 8
  | .department => some 9
  | .localGov => some 10
  | .outside => none

inductive Result where
  | first | second | undecided | noConflict | outOfWindow | insufficient
  deriving DecidableEq, Repr

/-- Art. 12(3): alignment with a later act can be supplied separately.
Same-day and same-act conflicts are never broken by order within a file. -/
inductive Alignment where
  | first | second | neither | unknown
  deriving DecidableEq, Repr

def newer (a b : Nat) (alignment : Alignment) : Result :=
  match alignment with
  | .unknown => .insufficient
  | .first => if a < b then .undecided else .first
  | .second => if b < a then .undecided else .second
  | .neither => if a < b then .second else if b < a then .first else .undecided

def precedence (x y : Tier) (a b : Nat) (alignment : Alignment) : Result :=
  match rank x,rank y with
  | some i,some j => if i < j then .first else if j < i then .second else newer a b alignment
  | _,_ => .insufficient

/-- A confirmed conflict and applicability of both norms are preconditions.
The openings used for tie-breaking must be verified independently of the
query date and of the archive capture date. -/
structure Rule where
  tier : Tier
  introduced : Nat
  stop : Option Nat := none
  confirmedApplicable : Bool := false
  deriving Repr

def compareRules (d : Nat) (x y : Rule) (clash : Bool) (e : Alignment) : Result :=
  if !clash then .noConflict
  else if !(x.confirmedApplicable && y.confirmedApplicable) then .insufficient
  else if window d (some x.introduced) x.stop != .opens ||
          window d (some y.introduced) y.stop != .opens then .outOfWindow
  else precedence x.tier y.tier x.introduced y.introduced e

theorem requires_both (d : Nat) (x y : Rule) (c : Bool) (e : Alignment)
    (h : compareRules d x y c e = .first ∨ compareRules d x y c e = .second) :
    c = true ∧ x.confirmedApplicable = true ∧ y.confirmedApplicable = true ∧
    window d (some x.introduced) x.stop = .opens ∧ window d (some y.introduced) y.stop = .opens := by
  unfold compareRules at h
  split at h <;> try simp at h
  split at h <;> try simp at h
  split at h <;> try simp at h
  simp_all

theorem higher (x y : Tier) (a b i j : Nat) (s : Alignment)
    (hx : rank x = some i) (hy : rank y = some j) (h : i < j) :
    precedence x y a b s = .first := by simp [precedence,hx,hy,h]

/-- As long as a conflict with a code remains, a later ordinary law
cannot displace it merely because it is newer (art. 12(1–2)). -/
theorem code_over_statute (a b : Nat) (e : Alignment) :
    precedence .code .statute a b e = .first ∧
    precedence .statute .code b a e = .second := by
  simp [precedence,rank]

theorem later_at_equal_tier (x y : Tier) (i a b : Nat) (hx : rank x = some i)
    (hy : rank y = some i) (h : a < b) : precedence x y a b .neither = .second := by
  simp [precedence,hx,hy,newer,h]

theorem outside (y : Tier) (a b : Nat) (e : Alignment) :
    precedence .outside y a b e = .insufficient ∧
    precedence y .outside a b e = .insufficient := by
  cases y <;> exact ⟨rfl,rfl⟩

/-- Art. 42(2–5). For acts affecting citizens' rights, freedoms or
obligations, publication is a prerequisite. A special commencement
clause is checked separately from the ordinary default and the statutory
minimum wait for a new or more severe liability. -/
inductive StartClass where
  | lawOrDecreeOrCabinet | kurultai | supremeCourt | constitutionalCourt
  deriving Repr

def ordinaryStart (k : StartClass) (e : Evidence) (adoption : Option Nat) : Option Nat :=
  match k with
  | .lawOrDecreeOrCabinet => Trigger.start e (.afterDays 10)
  | .kurultai | .constitutionalCourt => adoption
  | .supremeCourt => e.published

def earliest (touchesRights harsherLiability : Bool) (proposed published : Option Nat) :
    Option Nat := do
  let t ← proposed
  if harsherLiability then
    let p ← published
    return max t (p+61)
  if touchesRights then
    let p ← published
    return max t p
  return t

theorem sixty_days (p t : Nat) (rights : Bool) :
    earliest rights true (some t) (some p) = some (max t (p+61)) ∧
    p + 60 < max t (p+61) := by
  constructor
  · rfl
  · omega

theorem publication_required (t : Option Nat) (h : Bool) :
    earliest true h t none = none := by cases t <;> cases h <;> rfl

/-- Art. 43. The caller has established which legal change is at issue.
Only the temporal treatment of an earlier event is modelled. -/
inductive Change where
  | ordinary | burdensCitizen | harsherLiability | easesLiability
  deriving DecidableEq, Repr

def reachesEarlier (change : Change) (express : Bool) : Bool :=
  match change with
  | .ordinary => express
  | .burdensCitizen | .harsherLiability => false
  | .easesLiability => true

theorem retroactivity (express : Bool) :
    reachesEarlier .ordinary express = express ∧
    reachesEarlier .burdensCitizen express = false ∧
    reachesEarlier .harsherLiability express = false ∧
    reachesEarlier .easesLiability express = true := by
  cases express <;> decide +kernel

end KzLaw.Authority
