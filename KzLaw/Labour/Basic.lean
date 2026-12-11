import Logic.Kernel.Grid
import Logic.Kernel.Norm
import KzLaw.Kernel.Basic

/-!
# The rules of the Labour Code, question by question

Layer 2 of `KzLaw`: what the norms of the Labour Code of the Republic of Kazakhstan (K1500000414) say, read by hand,
article by article, and stated in the kernel of `Logic` (lexifina/lean-us-law, CC0).

The rules are grouped by **question**: what is the most a worker may work in a week, how many days of leave a year,
may the employer send this worker on a night shift. Every rule of a question looks at a few **measures** of the case (an
age in years, a count of days, a yes/no feature as 0 or 1) and yields an **outcome**:

* `norm n`: a duty, prohibition, permission or exemption (`Logic.Norm`) about the act the question names;
* `atLeast k` / `atMost k`: a floor or a ceiling on the quantity the question names;
* `value v`: the quantity is exactly `v`.

Two outcomes **clash** when nothing can comply with both: a duty and a prohibition, a floor above a ceiling, two
different exact values, an exact value outside a limit. Two ceilings never clash: the lower one binds.

For each question the kernel proves, with no witness given, over the grid of every threshold the rules name
(`Logic.GLaw.consistent_iff`, which covers every combination of values, not only the grid):

* `consistent`: no case of any combination of values gets two outcomes that clash;
* `live`: each rule applies to some case;
* `sourced`: each rule is read from a unit of the code that exists and is in force in layer 1.

Where the search finds a clash, the question's file proves the contradiction instead and names it.

What is proved and what is read: Lean proves the rules as written are consistent or contradict. Whether a rule matches
the words rests on the reading; every rule therefore carries the words it is read from.
-/

namespace KzLaw.Labour
open Logic

/-- What a rule yields about its question. -/
inductive Out where
  | norm (n : Norm)
  | atLeast (k : Nat)
  | atMost (k : Nat)
  | value (v : Nat)
  deriving DecidableEq, Repr

/-- Two outcomes nothing can comply with at once. -/
def Out.clash : Out → Out → Bool
  | .norm a, .norm b => decide (Norm.Clash a b)
  | .atLeast a, .atMost b => decide (b < a)
  | .atMost b, .atLeast a => decide (b < a)
  | .value a, .value b => a != b
  | .value v, .atLeast k => decide (v < k)
  | .atLeast k, .value v => decide (v < k)
  | .value v, .atMost k => decide (k < v)
  | .atMost k, .value v => decide (k < v)
  | _, _ => false

/-- A rule read from one unit of the code: the unit (`art`, `path` as in layer 1) and its words. -/
structure Prov where
  rule : GRule Out
  art : Art
  path : String
  words : String := ""

/-- A question the code answers, the measures its rules look at, and its rules. -/
structure Question where
  /-- what the outcome is about -/
  about : String
  /-- names of measures `0, 1, …`, with their unit -/
  measures : List String
  provs : List Prov

namespace Question
variable (q : Question)

def law : GLaw Out := ⟨q.measures.length, q.provs.map (·.rule), Out.clash⟩

/-- The grid of the thresholds the rules name: settles every combination of values. -/
def points : List (List Nat) := grid q.law.consts q.law.measures

/-- The outcomes the rules yield for a case given as values of the measures. -/
def answers (v : List Nat) : List Out := (q.provs.filter fun p => p.rule.cond.eval (vecFun v)).map (·.rule.out)

/-- What the kernel checks: the rules look only at the question's measures, no point of the grid gets a clash, each
rule applies at some point, each rule's unit exists and is in force. -/
def check : Bool :=
  decide q.law.WellScoped &&
  (q.law.toDLaw.contradictions q.points).isEmpty &&
  q.law.rules.all (fun r => q.points.any fun v => r.cond.eval (vecFun v)) &&
  q.provs.all (fun p => p.art.live p.path)

/-- The clashes the search finds, for a question that has them. -/
def clashes : List (List Nat × String × String) :=
  (q.law.toDLaw.contradictions q.points).map fun x => (x.1, x.2.1.cite, x.2.2.cite)

/-- A question with clashes: everything but consistency checks. -/
def checkFaulty : Bool :=
  decide q.law.WellScoped &&
  !(q.law.toDLaw.contradictions q.points).isEmpty &&
  q.law.rules.all (fun r => q.points.any fun v => r.cond.eval (vecFun v)) &&
  q.provs.all (fun p => p.art.live p.path)

/-- What a passed check means. -/
structure Sound : Prop where
  consistent : q.law.toLaw.Consistent
  live : ∀ r ∈ q.law.toLaw.rules, ∃ x, r.covers x
  sourced : ∀ p ∈ q.provs, p.art.live p.path = true

theorem live_of {q : Question} (h : q.law.rules.all (fun r => q.points.any fun v => r.cond.eval (vecFun v)) = true) :
    ∀ r ∈ q.law.toLaw.rules, ∃ x, r.covers x := by
  intro r hr
  simp only [GLaw.toLaw, List.mem_map] at hr
  obtain ⟨g, hg, rfl⟩ := hr
  obtain ⟨v, _, hv⟩ := List.any_eq_true.1 (List.all_eq_true.1 h g hg)
  exact ⟨vecFun v, hv⟩

theorem sound_of_check {q : Question} (h : q.check = true) : q.Sound := by
  simp only [check, Bool.and_eq_true] at h
  obtain ⟨⟨⟨hs, hc⟩, hl⟩, hp⟩ := h
  exact ⟨(q.law.consistent_iff (of_decide_eq_true hs)).2 (List.isEmpty_iff.1 hc), live_of hl,
    fun p hp' => List.all_eq_true.1 hp p hp'⟩

theorem inconsistent_of_check {q : Question} (h : q.checkFaulty = true) : ¬ q.law.toLaw.Consistent := by
  simp only [checkFaulty, Bool.and_eq_true, Bool.not_eq_true'] at h
  obtain ⟨⟨⟨hs, hc⟩, _⟩, _⟩ := h
  intro hcons
  have : q.law.toDLaw.contradictions q.points = [] := (q.law.consistent_iff (of_decide_eq_true hs)).1 hcons
  rw [this] at hc
  exact absurd hc (by decide)

/-- The cases of `dom` no rule answers, found on the grid of the rules' and the domain's thresholds. -/
def gapsIn (dom : GCond) : List (List Nat) :=
  q.law.toDLaw.gaps (grid (q.law.gapConsts dom) q.law.measures) (fun v => dom.eval (vecFun v))

/-- The rules leave some case of `dom` without an answer. -/
def checkGap (dom : GCond) : Bool :=
  decide (∀ p ∈ q.law.gapConsts dom, p.1 < q.law.measures) && !(q.gapsIn dom).isEmpty

theorem incomplete_of_check {q : Question} {dom : GCond} (h : q.checkGap dom = true) :
    ¬ q.law.toLaw.Complete (fun x => dom.eval x = true) := by
  simp only [checkGap, Bool.and_eq_true, Bool.not_eq_true'] at h
  obtain ⟨hs, hg⟩ := h
  intro hc
  have : q.gapsIn dom = [] := (q.law.complete_iff dom (of_decide_eq_true hs)).1 hc
  rw [this] at hg
  exact absurd hg (by decide)

/-- The question read with rule `i` not applying where `c` holds: an exception the text does not state, added by
reading (a special rule set aside a general one). -/
def except (i : Nat) (c : GCond) : Question :=
  { q with provs := q.provs.mapIdx fun j p =>
      if j == i then { p with rule := { p.rule with cond := .both p.rule.cond (.neg c) } } else p }

end Question

/-- Every case `a` covers, `b` covers too: checked on the grid of both conditions' thresholds, which settles every value. -/
theorem GCond.within_of (a b : GCond) (n : Nat) (hs : ∀ p ∈ (GCond.both a b).consts ++ a.consts, p.1 < n)
    (h : (grid ((GCond.both a b).consts ++ a.consts) n).all
      (fun v => (GCond.both a b).eval (vecFun v) == a.eval (vecFun v)) = true) :
    ∀ x, a.eval x = true → b.eval x = true := by
  intro x hx
  have := (GCond.agree_iff (GCond.both a b) a n hs).2 h x
  rw [← this] at hx
  simp only [GCond.eval, Bool.and_eq_true] at hx
  exact hx.2

/-! ## Conditions, by name -/

/-- yes/no feature `i` holds (the measure is 1) -/
abbrev yes (i : Nat) : GCond := .atLeast i 1
/-- yes/no feature `i` does not hold -/
abbrev no (i : Nat) : GCond := .under i 1
abbrev lt (i k : Nat) : GCond := .under i k
abbrev ge (i k : Nat) : GCond := .atLeast i k
abbrev le (i k : Nat) : GCond := .under i (k + 1)
abbrev gt (i k : Nat) : GCond := .atLeast i (k + 1)
/-- measure `i` equals `k` (a category given by its number) -/
abbrev eq (i k : Nat) : GCond := .both (.atLeast i k) (.under i (k + 1))
def allOf : List GCond → GCond
  | [] => .always
  | [c] => c
  | c :: cs => .both c (allOf cs)
def anyOf : List GCond → GCond
  | [] => .neg .always
  | [c] => c
  | c :: cs => .either c (anyOf cs)

abbrev must : Out := .norm .must
abbrev mustNot : Out := .norm .mustNot
abbrev may : Out := .norm .may
abbrev mayNot : Out := .norm .mayNot

/-- A rule read from `art`, unit `path`: when `cond` holds it yields `out`. -/
def rd (art : Art) (path : String) (cond : GCond) (out : Out) (words : String := "") : Prov :=
  ⟨⟨art.num ++ (if path == "" then "" else "." ++ path), cond, out⟩, art, path, words⟩

end KzLaw.Labour
