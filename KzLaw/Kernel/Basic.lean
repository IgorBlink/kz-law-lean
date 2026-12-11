/-!
# The kernel: articles, places, references

Everything in `KzLaw` is built on these few definitions. The generated modules state the Constitution, codes,
constitutional laws and laws of Kazakhstan as data (`Art`, `Act`), every cross-reference read from their words (`Ref`)
and every reference that fails (`Fault`, in `Fault.lean`); the theorems beside the data are checked by Lean's kernel
with `decide +kernel`.

Adapted from `UsLaw.Kernel.Basic` of lexifina/lean-us-law (CC0 1.0): there a section of the US Code, here an article.

What a theorem here establishes, and what it does not:
* `Ref.ok` theorems: each cross-reference read from the text names an article, point or subpoint that exists and is in
  force in the structure read from the consolidated text (`Ref.ok_sound` states exactly that).
* Fault certificates prove the fault from that structure: the cited article is in none of the acts the words name, the
  cited point is not in the article, the cited unit was excluded. They do not prove that the parser read the words
  right, nor that the consolidated text is complete; every fault quotes the words, for a reader to check.

A place (`Loc`) carries the position of its unit in the article's list, so the kernel checks one entry instead of
searching; `Loc.valid_has` and `Loc.inForce_live` show that the check at the position implies the search.
-/

namespace KzLaw

/-- Status of an act, article or unit, as the consolidated text shows it: in force, excluded or expired
("Исключен", "Утратил силу", "Действовал до ..."), or, for a whole act, repealed. -/
inductive Status where
  | inForce | excluded | repealed
  deriving DecidableEq, Repr, Inhabited

/-- An article: the act it belongs to (its Adilet identifier, `K1500000414`), its number (`65-1`), its status, and
every numbered unit below it as a path with its status. `"2"` is point (or part) 2, `"2/3"` subpoint 3) of point 2,
`"0/3"` subpoint 3) of the article's unnumbered lead, `"n/3"` item 3) of its note. -/
structure Art where
  act : String
  num : String
  status : Status
  subs : List (String × Status)
  deriving Repr, Inhabited

namespace Art

/-- The unit `path` exists ("" is the article itself). -/
def has (s : Art) (path : String) : Bool :=
  path == "" || s.subs.any (fun x => x.1 == path)

/-- The unit `path` exists and is in force, in an article in force. -/
def live (s : Art) (path : String) : Bool :=
  s.status == .inForce && (path == "" || s.subs.any (fun x => x.1 == path && x.2 == .inForce))

theorem live_has {s : Art} {p : String} (h : s.live p = true) : s.has p = true := by
  unfold live at h
  unfold has
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true] at h ⊢
  obtain ⟨_, h | ⟨x, hx, hx2⟩⟩ := h
  · exact Or.inl h
  · exact Or.inr ⟨x, hx, hx2.1⟩

end Art

/-- The entry at position `i` (from 0). -/
def nth : List (String × Status) → Nat → Option (String × Status)
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nth xs n

theorem nth_mem : ∀ (l : List (String × Status)) (i : Nat) (x : String × Status), nth l i = some x → x ∈ l
  | [], _, _, h => by simp [nth] at h
  | y :: ys, 0, x, h => by
      simp only [nth, Option.some.injEq] at h
      subst h
      exact List.mem_cons.2 (Or.inl rfl)
  | y :: ys, i + 1, x, h => by
      simp only [nth] at h
      exact List.mem_cons.2 (Or.inr (nth_mem ys i x h))

/-- A place in the law: an article, a unit path ("" for the article itself), and where that path sits in the article's
list (`none` for the article itself). -/
structure Loc where
  art : Art
  path : String
  idx : Option Nat
  deriving Repr, Inhabited

namespace Loc

/-- The place exists: the article itself, or the unit found at its position. -/
def valid (l : Loc) : Bool :=
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.art.subs i with
    | some x => x.1 == l.path
    | none => false

/-- The place exists and is in force. -/
def inForce (l : Loc) : Bool :=
  l.art.status == .inForce &&
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.art.subs i with
    | some x => x.1 == l.path && x.2 == .inForce
    | none => false

theorem valid_has {l : Loc} (h : l.valid = true) : l.art.has l.path = true := by
  obtain ⟨s, p, i⟩ := l
  cases i with
  | none =>
    simp only [valid, beq_iff_eq] at h
    simp [Art.has, h]
  | some i =>
    simp only [valid] at h
    cases hx : nth s.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, beq_iff_eq] at h
      simp only [Art.has, Bool.or_eq_true, List.any_eq_true, beq_iff_eq]
      exact Or.inr ⟨x, nth_mem _ _ _ hx, h⟩

theorem inForce_live {l : Loc} (h : l.inForce = true) : l.art.live l.path = true := by
  obtain ⟨s, p, i⟩ := l
  simp only [inForce, Bool.and_eq_true] at h
  obtain ⟨hs, h⟩ := h
  cases i with
  | none =>
    simp only [beq_iff_eq] at h
    simp only [Art.live, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hs ⊢
    exact ⟨hs, Or.inl h⟩
  | some i =>
    cases hx : nth s.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, Bool.and_eq_true, beq_iff_eq] at h
      simp only [Art.live, Bool.and_eq_true, Bool.or_eq_true, List.any_eq_true, beq_iff_eq] at hs ⊢
      exact ⟨hs, Or.inr ⟨x, nth_mem _ _ _ hx, h⟩⟩

end Loc

/-- A cross-reference read from the words at `src` to `dst`. -/
structure Ref where
  src : Loc
  dst : Loc
  deriving Repr, Inhabited

/-- A reference is sound when the citing unit exists and the cited one exists and is in force. -/
def Ref.ok (r : Ref) : Bool := r.src.valid && r.dst.inForce

theorem Ref.ok_sound {r : Ref} (h : r.ok = true) :
    r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true := by
  simp only [Ref.ok, Bool.and_eq_true] at h
  exact ⟨Loc.valid_has h.1, Loc.inForce_live h.2⟩

theorem Ref.all_sound {rs : List Ref} (h : rs.all Ref.ok = true) :
    ∀ r ∈ rs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true := by
  intro r hr
  exact Ref.ok_sound (List.all_eq_true.1 h r hr)

/-- An act: its Adilet identifier, its status and its articles, in the order printed. -/
structure Act where
  id : String
  status : Status
  arts : List Art

/-- No article of the act carries the number `num`. -/
def Act.lacks (a : Act) (num : String) : Bool := a.arts.all (fun s => s.num != num)

theorem Act.lacks_sound {a : Act} {num : String} (h : a.lacks num = true) : ∀ s ∈ a.arts, s.num ≠ num := by
  intro s hs
  have := List.all_eq_true.1 h s hs
  simpa using this

/-- Every article of the act says it belongs to the act: checked when the act's module is built. -/
def Act.own (a : Act) : Bool := a.arts.all (fun s => s.act == a.id)

end KzLaw
