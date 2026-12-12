import KzLaw.Kernel.Basic

/-! Reading one conditional basis. A qualification attaches to the stated
branch only. Outside facts include the subject, time, interpretation, other
conditions and the correct scope of the cue. An unsupported derivation is
not evidence for the opposite legal consequence. -/
namespace KzLaw.Exceptions

/-- Sources can support and dispute the same premise independently. -/
structure Evidence where
  pos : Bool
  neg : Bool
  deriving DecidableEq, BEq, Repr

def established : Evidence := ⟨true,false⟩
def rejected : Evidence := ⟨false,true⟩
def unknown : Evidence := ⟨false,false⟩
def disputed : Evidence := ⟨true,true⟩
def Evidence.flip (x : Evidence) : Evidence := ⟨x.neg,x.pos⟩
def Evidence.meet (x y : Evidence) : Evidence := ⟨x.pos && y.pos,x.neg || y.neg⟩
def Evidence.either (x y : Evidence) : Evidence := ⟨x.pos || y.pos,x.neg && y.neg⟩
def Evidence.merge (x y : Evidence) : Evidence := ⟨x.pos || y.pos,x.neg || y.neg⟩

theorem meet_clear (x y : Evidence) :
    x.meet y = established ↔ x = established ∧ y = established := by
  cases x; cases y
  simp [Evidence.meet, established, and_assoc, and_left_comm]

theorem either_clear (x y : Evidence) :
    (x.either y).flip = established ↔ x = rejected ∧ y = rejected := by
  cases x; cases y
  simp [Evidence.either,Evidence.flip,rejected,established,and_assoc,and_left_comm,and_comm]

theorem sources_disagree : established.merge rejected = disputed ∧
    established.merge rejected ≠ established ∧ disputed ≠ unknown := by decide

theorem independent_refusal (x : Evidence) : rejected.meet x = rejected := by rfl

inductive Kind where
  | given | present | absent | excepted | fallback | either
  | differ | priority | direct | both | selectDirect | selectExcept | prioritySelect | combined
  deriving DecidableEq, BEq, Repr

def Kind.treaty : Kind → Bool
  | .given | .present | .absent | .excepted | .fallback | .either => false
  | _ => true

/-- Absence means a negative finding on the embedded noun. In an otherwise
clause the evidence is for a controlling exception, *not* the negated phrase. -/
def applyLocal (k : Kind) (scope x y : Evidence) : Option Evidence :=
  match k with
  | .given | .present => some (scope.meet x)
  | .absent | .excepted | .fallback => some (scope.meet x.flip)
  | .either => some (scope.meet (x.either y).flip)
  | _ => none

theorem two_sources (s x y : Evidence) :
    applyLocal .either s x y = some established ↔
      s = established ∧ x = rejected ∧ y = rejected := by
  simp [applyLocal,meet_clear,either_clear]

theorem no_default (x : Evidence) :
    applyLocal .fallback x unknown unknown ≠ some established ∧
    applyLocal .fallback x disputed unknown ≠ some established := by
  simp only [applyLocal,ne_eq,Option.some.injEq,meet_clear]
  simp [unknown,disputed,established,Evidence.flip]

theorem local_only (k : Kind) (s x y : Evidence) :
    (applyLocal k s x y).isSome = !k.treaty := by
  cases k <;> rfl

theorem no_scope (k : Kind) (s x y : Evidence) (h : applyLocal k s x y = some established) :
    s = established := by
  cases k <;> simp only [applyLocal,Option.some.injEq,meet_clear] at h <;> first | exact h.1 | contradiction

/-- None means no such conclusion is extracted here. A difference in the
underlying provisions and the need for an implementing act are supplied
separately. Requiring an act affects the direct-application sentence. -/
structure Channels where
  priority : Option Evidence
  selection : Option Evidence
  immediate : Option Evidence
  deriving DecidableEq, BEq, Repr

def treaty (k : Kind) (scope ratified effective different needsAct : Evidence) : Channels :=
  let ok := (scope.meet ratified).meet effective
  let pick := ok.meet different
  let now := ok.meet needsAct.flip
  match k with
  | .differ => ⟨none,some pick,none⟩
  | .priority => ⟨some ok,none,none⟩
  | .direct => ⟨none,none,some now⟩
  | .both => ⟨some ok,none,some now⟩
  | .selectDirect => ⟨none,some pick,some now⟩
  | .selectExcept => ⟨none,some (pick.meet needsAct.flip),none⟩
  | .prioritySelect => ⟨some ok,some pick,none⟩
  | .combined => ⟨some ok,some pick,some now⟩
  | _ => ⟨none,none,none⟩

theorem separate_questions (s r e d n : Evidence) :
    (treaty .both s r e d n).priority = some established ↔
      s = established ∧ r = established ∧ e = established := by
  simp [treaty,meet_clear,and_assoc]

theorem direct_iff (s r e d n : Evidence) :
    (treaty .both s r e d n).immediate = some established ↔
      s = established ∧ r = established ∧ e = established ∧ n = rejected := by
  have h : n.flip = established ↔ n = rejected := by
    cases n
    simp [Evidence.flip,established,rejected,and_comm]
  simp [treaty,meet_clear,h,and_assoc]

theorem different_iff (s r e d n : Evidence) :
    (treaty .differ s r e d n).selection = some established ↔
      s = established ∧ r = established ∧ e = established ∧ d = established := by
  simp [treaty,meet_clear,and_assoc]

theorem narrower (s r e d n : Evidence)
    (h : (treaty .selectExcept s r e d n).selection = some established) :
    (treaty .differ s r e d n).selection = some established := by
  simp only [treaty,Option.some.injEq,meet_clear] at *
  exact h.1

theorem need_legislation :
    treaty .combined established established established established established =
      ⟨some established,some established,some rejected⟩ ∧
    (treaty .selectExcept established established established established established).selection =
      some rejected := by decide

structure Occurrence where
  site : Loc
  line : Nat
  sha : Nat
  kind : Kind
  width : Nat
  cut : Nat
  cue : Nat
  after : Nat
  left : Nat
  right : Nat
  first : Nat
  last : Nat

def Occurrence.spans (r : Occurrence) : Bool :=
  decide (r.first < r.last ∧ r.last ≤ r.width) &&
  if r.kind.treaty then
    r.cut == 0 && r.cue == r.after && r.after == r.left && r.left == r.right && r.right == r.first
  else
    decide (r.cue < r.after ∧ r.after < r.left ∧ r.left < r.right ∧ r.right ≤ r.width ∧
      (r.right < r.first ∨ r.last < r.cue)) &&
    if r.kind == .either then decide (r.left < r.cut ∧ r.cut < r.right) else r.cut == 0

def Occurrence.valid (r : Occurrence) : Bool :=
  r.site.inForce && r.line != 0 && r.sha != 0 && r.spans

theorem source (r : Occurrence) (h : r.valid = true) :
    r.site.inForce = true ∧ r.spans = true := by
  simp only [Occurrence.valid,Bool.and_eq_true] at h
  exact ⟨h.1.1.1,h.2⟩

end KzLaw.Exceptions
