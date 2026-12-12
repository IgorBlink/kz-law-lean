import KzLaw.Kernel.Basic

/-! Consequence projections. A guard includes the disposition, subject,
qualifiers, edition and branch-specific facts. A local numeric match says
nothing about the final outcome after applying other provisions. -/
namespace KzLaw.Sanctions

inductive Kind where
  | fine | warning | custody | restriction | correction | arrest | service
  | deprivation | suspension | prohibition | expulsion | unstated
  deriving Repr, DecidableEq, BEq

inductive Actor where
  | person | officer | small | medium | large | nonprofit | corporate | joined | general | asWritten
  deriving Repr, DecidableEq, BEq

/-- Only categories with a common literal maximum, including a reviewed
group of officers, small businesses and/or nonprofit entities. -/
def Actor.limit : Actor → Option Nat
  | .person => some 200
  | .officer | .small | .nonprofit | .joined => some 750
  | .medium => some 1000
  | .large => some 2000
  | _ => none

inductive Bound where
  | exact | range | ceiling
  deriving Repr, DecidableEq, BEq
inductive Origin where
  | direct | shared | same | bilingual
  deriving Repr, DecidableEq, BEq
inductive Scale where
  | mrp | years | days | hours
  deriving Repr, DecidableEq, BEq

structure Band where
  kind : Kind
  actor : Actor
  bound : Bound
  low : Nat
  high : Nat
  start : Nat
  stop : Nat
  origin : Origin
  deriving Repr, DecidableEq

def Kind.scale : Kind → Option Scale
  | .fine | .correction => some .mrp
  | .custody | .restriction => some .years
  | .arrest => some .days
  | .service => some .hours
  | _ => none

def Band.valid (width : Nat) (admin : Bool) (b : Band) : Bool :=
  decide (b.start < b.stop ∧ b.stop ≤ width ∧ 0 < b.high) &&
  b.kind.scale.isSome &&
  (b.origin != .bilingual || (!admin && b.kind == .fine && b.low == 3000 && b.high == 7000)) &&
  (if admin then b.kind == .fine && b.bound == .exact && b.origin != .same
   else b.actor == .general && b.origin != .shared) &&
  (match b.bound with
   | .ceiling => b.low == 0
   | .range => decide (0 < b.low ∧ b.low < b.high)
   | .exact => b.low == b.high)

/-- For "up to" the text gives no lower bound. Check only the printed
inequality on positive integer amounts in the correct unit. -/
def Band.test (b : Band) (u : Scale) (amount : Nat) : Option Bool :=
  if b.kind.scale = some u ∧ 0 < amount then
    some (decide (b.low ≤ amount ∧ amount ≤ b.high))
  else none

theorem band_iff (b : Band) (u : Scale) (v : Nat) :
    b.test u v = some true ↔ b.kind.scale = some u ∧ 0 < v ∧ b.low ≤ v ∧ v ≤ b.high := by
  unfold Band.test
  split <;> simp_all

def Band.audit (b : Band) : Bool :=
  match b.actor.limit with
  | none => true
  | some cap => decide (b.high ≤ cap)

theorem cap (b : Band) (u : Scale) (v c : Nat) (h : b.audit = true)
    (k : b.actor.limit = some c) (p : b.test u v = some true) : v ≤ c := by
  simp [Band.audit,k] at h
  exact Nat.le_trans ((band_iff b u v).mp p).2.2.2 h

structure Rule where
  site : Loc
  line : Nat
  sha : Nat
  width : Nat
  kind : Kind
  life : Bool
  bands : List Band

def Rule.valid (r : Rule) : Bool :=
  r.site.inForce && decide (0 < r.line ∧ 0 < r.sha ∧ 0 < r.width) &&
  (r.site.art.act == "K1400000235" || r.site.art.act == "K1400000226") &&
  r.bands.all (Band.valid r.width (r.site.art.act == "K1400000235")) &&
  r.bands.all Band.audit && (r.kind != .unstated || r.bands.isEmpty)

theorem located {r : Rule} (h : r.valid = true) :
    r.site.inForce = true ∧ ∀ b ∈ r.bands, b.audit = true := by
  simp only [Rule.valid,Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1,List.all_eq_true.mp h.1.2⟩

inductive Outcome where
  | outside | unknown | checkText | stated (head : Kind)
  deriving Repr, DecidableEq

def project (k : Kind) (applies : Option Bool) : Outcome :=
  match applies with
  | none => .unknown
  | some false => .outside
  | some true => if k = .unstated then .checkText else .stated k

theorem no_imputation (k : Kind) (applies : Option Bool) (x : Kind) :
    project k applies = .stated x ↔ applies = some true ∧ k ≠ .unstated ∧ k = x := by
  cases applies with
  | none => simp [project]
  | some v => cases v <;> cases k <;> simp [project]

def hasWindow (lower upper numerator denominator : Nat) : Bool :=
  decide (denominator * lower ≤ numerator * upper)

/-- A purely arithmetic test of simultaneous inequalities on a fixed
scale. Article 56's possible interaction with general or exceptional
rules must be checked before attributing legal significance to a miss. -/
theorem window_iff (l u n d : Nat) :
    hasWindow l u n d = true ↔ ∃ x : Nat, l ≤ x ∧ d*x ≤ n*u := by
  simp only [hasWindow,decide_eq_true_eq]
  exact ⟨fun h => ⟨l,Nat.le_refl _,h⟩,
         fun ⟨_,h,p⟩ => Nat.le_trans (Nat.mul_le_mul_left _ h) p⟩

def Band.tension (n d : Nat) (b : Band) : Bool :=
  b.kind == .custody && b.low > 0 && !(hasWindow b.low b.high n d)

def metrics (xs : List Rule) : List Nat :=
  let bs := xs.flatMap Rule.bands
  [xs.length, bs.length, (bs.filter fun b => b.actor.limit.isSome).length,
   (bs.filter (Band.tension 1 2)).length, (bs.filter (Band.tension 3 4)).length]

end KzLaw.Sanctions
