import KzLaw.Kernel.Exceptions
import KzLaw.Kernel.Definition

/-! Conditional membership in a class described by a head phrase and
a restriction. Both attachment and scope are input facts. New evidence
is needed to use the same spelling in another act. -/
namespace KzLaw.Subjects
open Exceptions Definition

inductive Head where
  | natural | corporate | person | named
  deriving DecidableEq, BEq, Repr

-- This table covers only literal alternatives. "Лицо" alone is left open.
def classify (s : String) : Head :=
  if ["физическое лицо","физические лица"].contains s then .natural
  else if ["юридическое лицо","юридические лица"].contains s then .corporate
  else if ["физическое или юридическое лицо","юридическое или физическое лицо",
           "любое физическое или юридическое лицо","физические или юридические лица",
           "физические и юридические лица","физические и (или) юридические лица"].contains s then .person
  else .named

structure Rule where
  sha : Nat
  base : String
  head : Head
  size : Nat
  -- Reference the actual definition in the same act, where unambiguous.
  parent : Option Entry

def localLink (owner : Entry) (s : Rule) : Bool :=
  match s.parent with
  | none => true
  | some p => p.valid && p.site.art.act == owner.site.art.act &&
       decide (p.scope = .act) && p.term == s.base && p.term != owner.term

def accepts (e : Entry) (s : Rule) : Bool :=
  e.valid && decide (e.scope = .act) && s.sha == e.fingerprint &&
  s.base != "" && s.base != e.term && s.head == classify s.base &&
  decide (s.base.length + 2 < s.size) && localLink e s

theorem local_only (e : Entry) (s : Rule) (p : Entry)
    (h : accepts e s = true) (hp : s.parent = some p) :
    e.scope = .act ∧ p.scope = .act ∧ e.site.art.act = p.site.art.act ∧
      s.base = p.term ∧ p.term ≠ e.term := by
  simp only [accepts,localLink,hp,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,
    bne_iff_ne] at h
  exact ⟨h.1.1.1.1.1.1.2,h.2.1.1.2,h.2.1.1.1.2.symm,h.2.1.2.symm,h.2.2⟩

/-- Do not zip away missing or excess rows. -/
def aligned : List Entry → List (Option Rule) → Bool
  | [], [] => true
  | _::es, none::ss => aligned es ss
  | e::es, some s::ss => accepts e s && aligned es ss
  | _,_ => false

theorem located (es : List Entry) (ss : List (Option Rule)) (ok : aligned es ss = true)
    (i : Nat) (s : Rule) (hs : ss[i]? = some (some s)) :
    ∃ e, es[i]? = some e ∧ accepts e s = true := by
  induction es generalizing ss i with
  | nil => cases ss <;> simp_all [aligned]
  | cons e es ih =>
    cases ss with
    | nil => simp at hs
    | cons opt ss =>
      cases opt <;> cases i <;> simp [aligned] at ok hs
      · exact ih ss ok _ hs
      · subst s
        exact ⟨e,rfl,ok.1⟩
      · exact ih ss ok.2 _ hs

def basis (k : Head) (natural corporate named : Evidence) : Evidence :=
  match k with
  | .natural => natural
  | .corporate => corporate
  | .person => natural.either corporate
  | .named => named

def memberOf (k : Head) (scope natural corporate named restriction : Evidence) :=
  (scope.meet (basis k natural corporate named)).meet restriction

theorem requires_both (k : Head) (s n c b r : Evidence) :
    memberOf k s n c b r = established ↔
    s = established ∧ basis k n c b = established ∧ r = established := by
  simp [memberOf, meet_clear, and_assoc]

theorem legal_excluded_here (s b r : Evidence) :
    memberOf .natural s rejected established b r = rejected := by
  cases s; cases r; simp [memberOf,basis,Evidence.meet,rejected]

theorem wrong_act (k : Head) (n c b r : Evidence) :
    memberOf k rejected n c b r = rejected := by rfl

/-- One confirmed premise is needed for each adopted link. A match of
words alone does not justify resolving a definition recursively. -/
def chain (leaf : Evidence) : List (Evidence × Evidence) → Evidence
  | [] => leaf
  | (scope,test)::xs => memberOf .named scope unknown unknown (chain leaf xs) test

theorem all_steps (leaf : Evidence) (xs : List (Evidence × Evidence)) :
    chain leaf xs = established ↔
      leaf = established ∧ ∀ x ∈ xs, x.1 = established ∧ x.2 = established := by
  induction xs with
  | nil => simp [chain]
  | cons x xs ih =>
    rcases x with ⟨s,t⟩
    simp only [chain,requires_both,basis,ih,List.forall_mem_cons]
    exact ⟨fun ⟨h,⟨a,b⟩,c⟩ => ⟨a,⟨h,c⟩,b⟩,fun ⟨a,⟨h,c⟩,b⟩ => ⟨h,⟨a,b⟩,c⟩⟩

end KzLaw.Subjects
