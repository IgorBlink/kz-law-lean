import KzLaw.Kernel.Basic

/-! Names are extracted from numbered definitions. Hash calculation and
linguistic equivalence are outside Lean. A match of normalized characters
does not transfer a definition to another act. -/
namespace KzLaw.Definition

inductive Scope where
  | act | chapter | paragraph | unspecified
  deriving DecidableEq, Repr

structure Entry where
  site : Loc
  line : Nat
  term : String
  scope : Scope
  fingerprint : Nat

def Entry.valid (e : Entry) : Bool :=
  e.site.inForce && decide (0 < e.line) && e.term != "" && decide (0 < e.fingerprint)

theorem source (es : List Entry) (h : es.all Entry.valid = true) (e : Entry) (he : e ∈ es) :
    e.site.inForce = true ∧ 0 < e.line := by
  have p := List.all_eq_true.mp h e he
  simp only [Entry.valid, Bool.and_eq_true, decide_eq_true_eq] at p
  exact p.1.1

/-- Conservative lookup for an act-wide definition. Local headings and
unclassified scopes require an explicit reference to the particular row. -/
def search (owner term : String) (es : List Entry) : List Entry :=
  es.filter fun e => e.site.art.act == owner && e.term == term &&
    decide (e.scope = .act) && e.valid

theorem in_scope {a k : String} {es : List Entry} {e : Entry}
    (h : e ∈ search a k es) :
    e.site.art.act = a ∧ e.term = k ∧ e.scope = .act ∧ e.site.inForce = true := by
  simp only [search, List.mem_filter, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  exact ⟨h.2.1.1.1,h.2.1.1.2,h.2.1.2,(source [e] (by simp [h.2.2]) e (by simp)).1⟩

theorem isolated {a b term : String} {es : List Entry} (h : a ≠ b)
    (e : Entry) (ha : e ∈ search a term es) : e ∉ search b term es :=
  fun hb => h ((in_scope ha).1.symm.trans (in_scope hb).1)

end KzLaw.Definition
