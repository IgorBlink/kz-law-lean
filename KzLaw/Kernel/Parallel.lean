import KzLaw.Kernel.Basic

/-! Compare ordered three-line insertions and separately evaluate local
connectives. The language, boundaries and identity of each source are
external evidence. A text comparison never selects a controlling version. -/
namespace KzLaw.Parallel

structure Block where
  lead : Nat
  first : Nat
  second : Nat
  deriving DecidableEq, BEq, Repr

inductive Comparison where
  | assigned | neighbor | indistinct | other
  deriving DecidableEq, BEq, Repr

def compareBlock (source assigned neighbor : Block) : Comparison :=
  if source = assigned then
    if source = neighbor then .indistinct else .assigned
  else if source = neighbor then .neighbor else .other

theorem neighbor_iff (s a n : Block) :
    compareBlock s a n = .neighbor ↔ s ≠ a ∧ s = n := by
  unfold compareBlock
  split <;> split <;> simp_all

theorem different_inserts (s a n : Block) (h : compareBlock s a n = .neighbor) :
    n ≠ a := by
  obtain ⟨ne,rfl⟩ := (neighbor_iff s a n).mp h
  exact ne

theorem mixed_with_distinct_lead (a n : Block)
    (h : a.lead ≠ n.lead) (f : a.first ≠ n.first) :
    compareBlock ⟨a.lead,n.first,n.second⟩ a n = .other := by
  have ha : (Block.mk a.lead n.first n.second) ≠ a :=
    fun e => f (congrArg Block.first e).symm
  have hn : (Block.mk a.lead n.first n.second) ≠ n :=
    fun e => by
      have eq := congrArg Block.lead e
      exact h eq
  simp [compareBlock,ha,hn]

inductive Reading where
  | inclusive | together | exactlyOne | unresolved
  deriving BEq, DecidableEq, Repr

/-- For a local positive phrase only. Outer negation, modality, qualifications
and cross-references do not propagate through this interface. -/
def combine (op : Reading) (x y : Bool) : Option Bool :=
  match op with
  | .inclusive => some (x || y)
  | .together => some (x && y)
  | .exactlyOne => some (x != y)
  | .unresolved => none

def completions : Option Bool → List Bool
  | none => [false,true]
  | some b => [b]

def eval (op : Reading) (x y : Option Bool) : Option Bool :=
  let results := (completions x).flatMap fun a => (completions y).map fun b => combine op a b
  if results.all (· == some true) then some true
  else if results.all (· == some false) then some false else none

theorem may_complete (b : Option Bool) (a : Bool) :
    a ∈ completions b ↔ b = none ∨ b = some a := by
  cases b with
  | none => cases a <;> simp [completions]
  | some y => simp [completions,eq_comm]

theorem certain (op : Reading) (x y : Option Bool) (v : Bool) :
    eval op x y = some v ↔
      ∀ a ∈ completions x, ∀ b ∈ completions y, combine op a b = some v := by
  cases op <;> cases x with
  | none => cases y with
    | none => cases v <;> decide
    | some b => cases b <;> cases v <;> decide
  | some a =>
    cases y with
    | none => cases a <;> cases v <;> decide
    | some b => cases a <;> cases b <;> cases v <;> decide

theorem distinguish (a b : Bool) :
    combine .inclusive a b ≠ combine .together a b ↔ a ≠ b := by
  cases a <;> cases b <;> decide

theorem allow_both :
    eval .inclusive (some true) (some true) = some true ∧
    eval .exactlyOne (some true) (some true) = some false := by decide

theorem no_default (a b : Option Bool) : eval .unresolved a b = none := by
  cases a <;> cases b <;> rfl

structure Pair where
  owner : String
  article : String
  path : String
  index : Nat
  key : Nat
  family : Nat
  ru : Nat
  kk : Nat
  lru : Nat
  rru : Nat
  lkk : Nat
  rkk : Nat
  deriving Repr

def Pair.valid (p : Pair) : Bool :=
  decide (0 < p.key ∧ 0 < p.family ∧ 0 < p.ru ∧ 0 < p.kk ∧ p.lru < p.rru ∧ p.lkk < p.rkk)

def agrees (p : Pair) (l : Loc) : Bool :=
  p.valid && l.inForce && p.owner == l.art.act && p.article == l.art.num &&
    p.path == l.path && l.idx == some p.index

def anchored : List Pair → List Loc → Bool
  | [],[] => true
  | p :: ps,l :: ls => agrees p l && anchored ps ls
  | _,_ => false

theorem has_site (ps : List Pair) (ls : List Loc) (ok : anchored ps ls = true)
    (n : Nat) (p : Pair) (hp : ps[n]? = some p) :
    ∃ l, ls[n]? = some l ∧ agrees p l = true := by
  induction ps generalizing ls n with
  | nil => simp at hp
  | cons a rest ih =>
      cases ls with
      | nil => simp [anchored] at ok
      | cons b more =>
        simp only [anchored,Bool.and_eq_true] at ok
        cases n with
        | zero =>
          simp at hp
          subst p
          exact ⟨b,rfl,ok.1⟩
        | succ j => exact ih more ok.2 j hp

def solve (p : Pair) (key : Nat) (reviewed : Bool) (x y : Option Bool) : Option Bool :=
  if reviewed && key == p.key && p.valid then eval .inclusive x y else none

theorem located (p : Pair) (k : Nat) (reviewed : Bool) (x y : Option Bool) (z : Bool)
    (h : solve p k reviewed x y = some z) :
    reviewed = true ∧ k = p.key ∧ p.valid = true ∧
       ∀ a ∈ completions x, ∀ b ∈ completions y, (a || b) = z := by
  unfold solve at h
  split at h
  · rename_i q
    simp only [Bool.and_eq_true,beq_iff_eq] at q
    exact ⟨q.1.1,q.1.2,q.2,fun a ha b hb => Option.some.inj
      ((certain .inclusive x y z).mp h a ha b hb)⟩
  · contradiction

theorem withheld (p : Pair) (k : Nat) (x y : Option Bool) :
    solve p k false x y = none := by simp [solve]

theorem wrong_key (p : Pair) (k : Nat) (h : k ≠ p.key) (x y : Option Bool) :
    solve p k true x y = none := by simp [solve,h]

end KzLaw.Parallel
