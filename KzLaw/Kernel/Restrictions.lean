import KzLaw.Kernel.Subjects

/-! The two readings of a trailing condition are deliberately kept separate.
The caller must confirm the act, circumstances and linguistic analysis. -/
namespace KzLaw.Restrictions
open KzLaw.Exceptions KzLaw.Subjects KzLaw.Definition

inductive Cue where
  | relative | modifier | exception
  deriving DecidableEq, Repr

structure Reading where
  first : Rule
  other : Option Rule
  cue : Cue
  offset : Nat

-- The parser supplies Unicode offsets. Keep the parent proof tied to
-- a specific definition identifier even when the modifier is opaque.
def backed (e : Entry) (r : Rule) : Bool :=
  e.valid && decide (e.scope = .act) && r.sha == e.fingerprint &&
    r.base != "" && r.base != e.term && r.head == classify r.base && localLink e r

def valid (e : Entry) (r : Reading) : Bool :=
  backed e r.first &&
    decide (2 < r.offset ∧ r.offset < r.first.size) &&
    match r.other with
    | none => true
    | some b => backed e b && b.base != r.first.base &&
        decide (b.size = r.first.size ∧ 6 < r.offset)

def aligned : List Entry → List (Option Reading) → Bool
  | [],[] => true
  | _::es,none::xs => aligned es xs
  | e::es,some r::xs => valid e r && aligned es xs
  | _,_ => false

theorem anchored (es : List Entry) (xs : List (Option Reading)) (ok : aligned es xs = true)
    (i : Nat) (r : Reading) (h : xs[i]? = some (some r)) :
    ∃ e, es[i]? = some e ∧ valid e r = true := by
  induction es generalizing xs i with
  | nil => cases xs <;> simp_all [aligned]
  | cons e es ih =>
    cases xs with
    | nil => simp at h
    | cons opt xs =>
      cases opt <;> cases i <;> simp [aligned] at ok h
      · exact ih xs ok _ h
      · subst r
        exact ⟨e,rfl,ok.1⟩
      · exact ih xs ok.2 _ h

theorem first_local (e p : Entry) (r : Reading) (h : valid e r = true)
    (hp : r.first.parent = some p) :
    p.site.art.act = e.site.art.act ∧ p.term = r.first.base := by
  simp only [valid, Bool.and_eq_true] at h
  have v := h.1.1
  simp only [backed,localLink,hp,Bool.and_eq_true,beq_iff_eq] at v
  exact ⟨v.2.1.1.1.2,v.2.1.2⟩

theorem other_local (e p : Entry) (r : Reading) (b : Rule) (h : valid e r = true)
    (ho : r.other = some b) (hp : b.parent = some p) :
    p.site.art.act = e.site.art.act ∧ p.term = b.base := by
  simp only [valid, ho, Bool.and_eq_true] at h
  have v := h.2.1.1
  simp only [backed,localLink,hp,Bool.and_eq_true,beq_iff_eq] at v
  exact ⟨v.2.1.1.1.2,v.2.1.2⟩

def qualify (c : Cue) (q : Evidence) :=
  match c with
  | .exception => q.flip
  | _ => q

structure Results where
  whole : Evidence
  lastOnly : Option Evidence
  deriving Repr, DecidableEq

def compare (verified : Bool) (cue : Cue) (a : Evidence) (b : Option Evidence)
    (q : Evidence) : Option Results :=
  if !verified then none else
    let test := qualify cue q
    match b with
    | none => some ⟨a.meet test, none⟩
    | some y => some ⟨(a.either y).meet test, some (a.either (y.meet test))⟩

def run (r : Reading) (verified : Bool) (natural corporate first second q : Evidence) :=
  compare verified r.cue (basis r.first.head natural corporate first)
    (r.other.map fun y => basis y.head natural corporate second) q

theorem no_assumption (r : Reading) (n c a b q : Evidence) :
    run r false n c a b q = none := by simp [run,compare]

theorem exception_test (a q : Evidence) :
    compare true .exception a none q = some ⟨established,none⟩ ↔
    a = established ∧ q = rejected := by
  simp [compare,qualify,meet_clear]
  cases q; simp [Evidence.flip,established,rejected,and_comm]

theorem undetermined :
    compare true .modifier established none unknown = some ⟨unknown,none⟩ ∧
    compare true .relative established none disputed = some ⟨disputed,none⟩ ∧
    compare true .exception established none unknown = some ⟨unknown,none⟩ :=
  by decide +kernel

/-- All three predicates below are understood as classical, settled facts. -/
def known (x : Bool) := if x then established else rejected

theorem exactly_when (a b q : Bool) :
    compare true .modifier (known a) (some (known b)) (known q) =
      some ⟨rejected, some established⟩ ↔ a = true ∧ q = false := by
  cases a <;> cases b <;> cases q <;> decide

theorem never_reverse (a b q : Bool) :
    compare true .modifier (known a) (some (known b)) (known q) ≠
      some ⟨established, some rejected⟩ := by
  cases a <;> cases b <;> cases q <;> decide

end KzLaw.Restrictions
