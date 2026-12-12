import KzLaw.Paragraphs

/-! The amendment acts are compared as texts. A row number is not a unique
key. We do not infer that two competing obligations were ever effective. -/
namespace KzLaw.VersionCases
open KzLaw.Effect KzLaw.Paragraph KzLaw.Paragraphs
set_option maxHeartbeats 5000000
set_option maxRecDepth 5000

def names (p : Pair) (s : Site) (x y : Date) (xs : List Nat) : Bool :=
  p.valid && decide (p.site = s ∧ p.left.trigger = .fixed x ∧
    p.right.trigger = .fixed y ∧ overlap p.left p.right = some xs)

theorem power :
    (batch1[14]?).any (fun p => names p ⟨"Z1400000269",64,2⟩
      ⟨2016,1,1⟩ ⟨2019,1,1⟩ [2,8,17]) = true := by decide +kernel

/-- Projection of the two *insertions* at art. 3(1) in 269-V. Texts
verified against 394-V art. 1(4) and 432-V art. 1(19) in paragraphs.py. -/
structure Addition where
  source : String
  number : Nat
  point : Nat
  sub : Nat
  paragraphs : List Nat
  first : Date
  deriving DecidableEq, Repr

def a : Addition := ⟨"Z1500000394",9,64,2,[2,8,17],⟨2019,1,1⟩⟩
def b : Addition := ⟨"Z1500000432",9,9,33,[4,5,6,7],⟨2020,1,1⟩⟩

def numbered (rs : List Addition) (n : Nat) := rs.filter (fun r => r.number == n)

def lookup (rs : List Addition) (n : Nat) : Option Addition :=
  match numbered rs n with
  | [x] => some x
  | _ => none

theorem duplicate :
    a ≠ b ∧ numbered [a,b] 9 = [a,b] ∧ lookup [a,b] 9 = none ∧
    lookup [b,a] 9 = none ∧ lookup [a] 9 = some a := by decide +kernel

theorem not_a_key : ¬ ∃ f : Nat → Addition, f a.number = a ∧ f b.number = b := by
  rintro ⟨f,ha,hb⟩
  exact duplicate.1 (ha.symm.trans hb)

theorem finance :
    (batch11[13]?).any (fun p => names p ⟨"Z2600000259",25,19⟩
      ⟨2026,7,1⟩ ⟨2027,1,1⟩ [78,136]) = true := by decide +kernel

/-- External supplement 352-VIII art. 1(31), art. 2(1).
The first amendment adds 136 to the early set and is already present in
the Russian snapshot. The second replaces the inclusive range 40..220.
The default start is calculated from first publication, not signing. -/
def later : List Nat :=
  List.range' 40 38 ++ List.range' 79 57 ++ List.range' 137 84

def patch (xs : List Nat) : Option (List Nat) :=
  if xs = List.range' 40 181 then some later else none

def publication := Date.ordinal ⟨2026,8,21⟩
def activated := Date.ordinal ⟨2026,10,21⟩

theorem sixty :
    Trigger.start {published := some publication} (.afterDays 60) = some activated ∧
    Date.ordinal ⟨2026,9,7⟩ < activated ∧ activated < Date.ordinal ⟨2027,1,1⟩ :=
  by decide +kernel

def checkPatch (p : Pair) : Bool :=
  decide (patch p.right.parts = some later ∧ common p.left.parts later = [] ∧
    later = p.right.parts.filter (fun x => x != 78 && x != 136))

theorem resolved :
    (batch11[13]?).any checkPatch = true ∧ later.length = 179 ∧
    patch later = none := by decide +kernel

def edition (d : Nat) (p : Pair) : Option (List Nat) :=
  if d < activated then some p.right.parts else patch p.right.parts

theorem before_after :
    (batch11[13]?).any (fun p =>
      decide (edition (Date.ordinal ⟨2026,10,20⟩) p = some p.right.parts ∧
              edition (Date.ordinal ⟨2026,10,21⟩) p = some later)) = true := by
  decide +kernel

/-- Independent reading of 196-VIII, art. 1 point 39 subpoint 14.
The Russian ordinal was not parsed. Preserve that result and compare
the manually transcribed Kazakh ordinals as a separate witness. -/
theorem kazakh :
    (batch10[20]?).any (fun p =>
      decide (p.site = ⟨"Z2500000196",39,14⟩ ∧ p.left.line = 4101 ∧
        p.right.line = 4105 ∧ overlap p.left p.right = none ∧
        p.right.parts = [103,104] ∧
        common [67,92,93,94,95,96] p.right.parts = [])) = true := by
  decide +kernel

end KzLaw.VersionCases
