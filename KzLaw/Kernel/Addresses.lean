import KzLaw.Kernel.Sources

/-! An archive key identifies a file. The numeral printed after "Article" may
instead identify several pages. Lookup never treats a file suffix as a
legislative subdivision and reports ambiguity before descending. All results
concern printed line markers, independently of an act's legal status. -/
namespace KzLaw.Addresses
open KzLaw.Sources

inductive Body where
  | text | blank | removed
  deriving Repr, DecidableEq

structure Anchor where
  line : Nat
  point : String
  sub : String
  body : Body
  deriving Repr, DecidableEq

structure Page where
  printed : String
  suffix : String
  lines : Nat
  removed : Bool
  markers : List Anchor
  deriving Repr, DecidableEq

def Page.fileKey (p : Page) : String :=
  if p.suffix.isEmpty then p.printed else p.printed ++ "-" ++ p.suffix

/-- A bare point replaces the current parent. The initial empty parent
means that no numbered point has been observed since the heading. -/
def ordered (last stop : Nat) (parent : String) : List Anchor → Bool
  | [] => true
  | a :: rest =>
    decide (last < a.line ∧ a.line ≤ stop) &&
    (if a.sub.isEmpty then !a.point.isEmpty else a.point == parent) &&
    ordered a.line stop a.point rest

def backed (p : Page) (f : File) : Bool :=
  p.fileKey == f.num && !p.printed.isEmpty && f.fingerprint != 0 &&
    p.lines != 0 && ordered 1 p.lines "" p.markers

def matched : List Page → List File → Bool
  | [], [] => true
  | p :: ps, f :: fs => backed p f && matched ps fs
  | _, _ => false

theorem same_length (ps : List Page) (fs : List File) (h : matched ps fs = true) :
    ps.length = fs.length := by
  induction ps generalizing fs with
  | nil => cases fs <;> simp_all [matched]
  | cons p ps ih =>
    cases fs with
    | nil => simp [matched] at h
    | cons f fs =>
      simp only [matched, Bool.and_eq_true] at h
      simp [ih fs h.2]

theorem inside (lo hi : Nat) (parent : String) (xs : List Anchor)
    (h : ordered lo hi parent xs = true) :
    ∀ x ∈ xs, lo < x.line ∧ x.line ≤ hi := by
  induction xs generalizing lo parent with
  | nil => simp
  | cons a xs ih =>
    simp only [ordered, Bool.and_eq_true, decide_eq_true_eq] at h
    intro x hx
    rcases List.mem_cons.mp hx with rfl | r
    · exact h.1.1
    · have ht := ih _ _ h.2 x r
      exact ⟨Nat.lt_trans h.1.1.1 ht.1, ht.2⟩

inductive Answer where
  | missing | many | marked | emptyLine | found (line : Nat)
  deriving Repr, DecidableEq

def atMarker (xs : List Anchor) (point sub : String) : Answer :=
  match xs.filter (fun x => x.point == point && x.sub == sub) with
  | [] => .missing
  | [x] => match x.body with
    | .removed => .marked
    | .blank => .emptyLine
    | .text => .found x.line
  | _ => .many

def below (p : Page) (point sub : String) : Answer :=
  if p.removed then .marked
  else if point.isEmpty && sub.isEmpty then .found 1
  else if point.isEmpty || sub.isEmpty then atMarker p.markers point sub
  else match atMarker p.markers point "" with
    | .found _ => atMarker p.markers point sub
    | other => other

def resolve (pages : List Page) (printed point sub : String) : Answer :=
  match pages.filter (fun x => x.printed == printed) with
  | [] => .missing
  | [p] => below p point sub
  | _ => .many

theorem unique_heading (pages : List Page) (n p s : String) (line : Nat) :
    resolve pages n p s = .found line ↔
    ∃ a, pages.filter (fun x => x.printed == n) = [a] ∧ below a p s = .found line := by
  unfold resolve
  cases pages.filter (fun x => x.printed == n) with
  | nil => simp
  | cons a tail => cases tail <;> simp

theorem duplicate_heading (a b : Page) (xs : List Page) (n p s : String)
    (ha : a.printed = n) (hb : b.printed = n) :
    resolve (a :: b :: xs) n p s = .many := by simp [resolve,ha,hb]

theorem parent_required (x : Page) (p s : String) (line : Nat)
    (hp : p.isEmpty = false) (hs : s.isEmpty = false)
    (ok : below x p s = .found line) :
    (∃ m, atMarker x.markers p "" = .found m) ∧ atMarker x.markers p s = .found line := by
  simp [below, hp, hs] at ok
  cases h : atMarker x.markers p "" <;> cases hr : x.removed <;> simp_all

theorem filename_trap :
    let base : Page := ⟨"1","",1,false,[]⟩
    let another : Page := ⟨"1","2",1,false,[]⟩
    another.fileKey = "1-2" ∧ resolve [base,another] "1-2" "" "" = .missing ∧
    resolve [base,another] "1" "" "" = .many := by decide +kernel

end KzLaw.Addresses
