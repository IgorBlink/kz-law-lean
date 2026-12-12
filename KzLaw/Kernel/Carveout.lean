import KzLaw.Kernel.Exceptions

/-! An exception narrows exactly one basis. It cannot supply the opposite
    consequence or remove a second independent basis. -/
namespace KzLaw.Carveout
open KzLaw.Exceptions

inductive Shape where
  | bracket | middle | tail | expanded | nested
  deriving BEq, DecidableEq, Repr

def exceptFor (basis exception : Evidence) : Evidence :=
  basis.meet exception.flip

def narrow (shape : Shape) (basis exception inner : Evidence) : Evidence :=
  if shape = .nested then exceptFor basis (exceptFor exception inner)
  else exceptFor basis exception

theorem admitted (base cut : Evidence) :
    exceptFor base cut = established ↔ base = established ∧ cut = rejected := by
  cases base with
  | mk a b => cases cut with
    | mk c d => cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem never_enlarges (s : Shape) (b c d : Evidence) (h : narrow s b c d = established) :
    b = established := by
  unfold narrow at h
  split at h <;> exact ((admitted _ _).mp h).1

theorem double_exception (b c : Evidence) :
    narrow .nested b c established = b := by
  rcases b with ⟨a,z⟩
  rcases c with ⟨x,y⟩
  simp [narrow,exceptFor,Evidence.flip,Evidence.meet,established]

theorem only_outer (b c : Evidence) :
    narrow .nested b c rejected = exceptFor b c := by
  rcases c with ⟨x,y⟩
  simp [narrow,exceptFor,Evidence.flip,Evidence.meet,rejected]

theorem incomplete :
    exceptFor established unknown = unknown ∧ exceptFor established disputed = disputed ∧
    exceptFor rejected unknown = rejected ∧ narrow .nested established established unknown = unknown := by decide

theorem other_basis (a b : Evidence) :
    (exceptFor a b).either established = established := by
  simp [Evidence.either,established]

theorem no_auto_restore (a : Evidence) :
    narrow .nested a established established = established ↔ a = established := by
  rw [double_exception]

structure Entry where
  act : String
  article : String
  path : String
  index : Nat
  key : Nat
  line : Nat
  first : Nat
  leadStop : Nat
  cue : Nat
  cueStop : Nat
  cut : Nat
  stop : Nat
  right : Nat
  last : Nat
  inner : Nat
  innerStop : Nat
  shape : Shape
  deriving Repr

def Entry.valid (p : Entry) : Bool :=
  p.act != "" && p.article != "" && p.path != "" &&
  decide (0 < p.key ∧ 0 < p.line ∧ p.first < p.leadStop ∧ p.leadStop ≤ p.cue ∧
          p.cue < p.cueStop ∧ p.cueStop < p.cut ∧ p.cut < p.stop ∧ p.stop ≤ p.right ∧ p.right ≤ p.last) &&
  (if p.shape == .nested then decide (p.cut < p.inner ∧ p.inner < p.innerStop ∧ p.innerStop < p.stop)
   else p.inner == 0 && p.innerStop == 0)

def replay (p : Entry) (key : Nat) (scopeConfirmed : Bool) (base cut inner : Evidence) : Option Evidence :=
  if p.valid && p.key == key && scopeConfirmed then some (narrow p.shape base cut inner) else none

theorem reviewed (p : Entry) (k : Nat) (ok : Bool) (a b c r : Evidence)
    (h : replay p k ok a b c = some r) :
    p.valid = true ∧ p.key = k ∧ ok = true ∧ r = narrow p.shape a b c := by
  unfold replay at h
  split at h
  · rename_i good
    simp only [Bool.and_eq_true,beq_iff_eq] at good
    cases h
    exact ⟨good.1.1,good.1.2,good.2,rfl⟩
  · contradiction

def bound (e : Entry) (l : Loc) : Bool :=
  e.valid && l.inForce && l.art.act == e.act && l.art.num == e.article &&
    l.path == e.path && l.idx == some e.index

def aligned : List Entry → List Loc → Bool
  | [],[] => true
  | e :: es,l :: ls => bound e l && aligned es ls
  | _,_ => false

theorem source (es : List Entry) (ls : List Loc) (h : aligned es ls = true)
    (i : Nat) (e : Entry) (a : es[i]? = some e) :
    ∃ l, ls[i]? = some l ∧ bound e l = true := by
  induction es generalizing ls i with
  | nil => simp at a
  | cons b bs ih =>
    cases ls with
    | nil => contradiction
    | cons l ls =>
      simp only [aligned, Bool.and_eq_true] at h
      cases i with
      | zero => simp at a; subst b; exact ⟨l,rfl,h.1⟩
      | succ i => exact ih _ h.2 i a

end KzLaw.Carveout
