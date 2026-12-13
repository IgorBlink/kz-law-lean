import KzLaw.Kernel.Exceptions

/-! A conditional reading of one citation group. Source status and number
resolution are claims about the parsed snapshot. Facts about satisfying a
cited condition, and agreement on its reading, must be supplied separately. -/
namespace KzLaw.Grouped
open Exceptions

inductive State where
  | live | removed | articleRemoved | repeated | absent
  deriving DecidableEq, Repr

structure Destination where
  article : String
  path : String
  idx : Option Nat
  state : State
  deriving DecidableEq, Repr

inductive Role where
  | compliance | procedure | conditions | grounds | exception | cases | identified | definedBy | disapply | link
  deriving DecidableEq, Repr

inductive Join where
  | single | series | alternative
  deriving DecidableEq, Repr

structure Entry where
  act : String
  article : String
  path : String
  idx : Option Nat
  key : Nat
  line : Nat
  role : Role
  join : Join
  transition : Bool
  targets : List Destination
  deriving Repr

def resolved (act : String) (t : Destination) (a : Art) : Bool :=
  a.act == act && a.num == t.article &&
  match t.state with
  | .live => (Loc.mk a t.path t.idx).inForce
  | .removed => a.status == .inForce && t.idx.isSome &&
      (Loc.mk a t.path t.idx).valid && !(a.live t.path)
  | .articleRemoved => t.idx.isNone && a.status == .excluded && !(a.live t.path)
  | .repeated => t.idx.isNone && a.status == .inForce && t.path != "" &&
      (a.subs.filter (fun x => x.1 == t.path)).length > 1
  | .absent => t.idx.isNone && a.status == .inForce && !(a.has t.path)

def checked (e : Entry) (a : Art) (ds : List Art) : Bool :=
  a.act == e.act && a.num == e.article && (Loc.mk a e.path e.idx).inForce &&
  e.line > 0 && !e.targets.isEmpty && (e.targets.length == 1) == (e.join == .single) &&
  e.targets.length == ds.length &&
  (e.targets.zip ds).all fun x => resolved e.act x.1 x.2

def aligned : List Entry → List (Art × List Art) → Bool
  | [], [] => true
  | e :: es, (a,ds) :: rest => checked e a ds && aligned es rest
  | _, _ => false

theorem source (e : Entry) (a : Art) (ds : List Art) (h : checked e a ds = true) :
    a.act = e.act ∧ a.num = e.article ∧ a.live e.path = true := by
  simp only [checked, Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨by grind, by grind, Loc.inForce_live (l := ⟨a,e.path,e.idx⟩) (by grind)⟩

theorem length_ok (es : List Entry) (xs : List (Art × List Art))
    (h : aligned es xs = true) : es.length = xs.length := by
  induction es generalizing xs with
  | nil => cases xs <;> simp_all [aligned]
  | cons x rest ih =>
    cases xs with
    | nil => simp [aligned] at h
    | cons p ps =>
      rw [aligned, Bool.and_eq_true] at h
      simp [ih ps h.2]

theorem live_link (act : String) (t : Destination) (a : Art)
    (hs : t.state = .live) (h : resolved act t a = true) :
    a.act = act ∧ a.num = t.article ∧ a.live t.path = true := by
  simp only [resolved,hs,Bool.and_eq_true,beq_iff_eq] at h
  exact ⟨h.1.1,h.1.2,Loc.inForce_live h.2⟩

def eligible (e : Entry) : Bool :=
  !e.transition && !e.targets.isEmpty && e.targets.all (fun d => d.state == .live) &&
  match e.role with
  | .identified | .definedBy | .link => false
  | _ => true

/-- The caller must affirm how the members combine. Mixed readings that
cannot be expressed by a single operator must be left unconfirmed. -/
inductive Mode where
  | every | someOf
  deriving BEq, Repr

def combine (m : Mode) (xs : List Evidence) : Evidence :=
  match m with
  | .every => xs.foldr Evidence.meet established
  | .someOf => xs.foldr Evidence.either rejected

/-- For a disapplication the evidence supports membership in the named
exclusion. For an exception it supports the remaining ordinary branch. -/
inductive Effect where
  | condition | ordinary | excluded
  deriving DecidableEq, Repr

def outcome (r : Role) (scope fact : Evidence) : Effect × Evidence :=
  match r with
  | .exception => (.ordinary,scope.meet fact.flip)
  | .disapply => (.excluded,scope.meet fact)
  | _ => (.condition,scope.meet fact)

def evaluate (e : Entry) (key : Nat) (confirmed : Option Mode) (scope : Evidence)
    (facts : List (Destination × Evidence)) : Option (Effect × Evidence) :=
  if eligible e && e.key == key && facts.map Prod.fst == e.targets then
    confirmed.map fun m => outcome e.role scope (combine m (facts.map Prod.snd))
  else none

theorem all_established (xs : List Evidence) :
    combine .every xs = established ↔ ∀ x ∈ xs, x = established := by
  induction xs with
  | nil => simp [combine]
  | cons x xs ih =>
    change x.meet (combine .every xs) = established ↔ _
    simp [meet_clear,ih]

theorem all_rejected (xs : List Evidence) :
    (combine .someOf xs).flip = established ↔ ∀ x ∈ xs, x = rejected := by
  induction xs with
  | nil => simp [combine,rejected,Evidence.flip,established]
  | cons x xs ih =>
    change (x.either (combine .someOf xs)).flip = established ↔ _
    have eq : ∀ a : Evidence, a = rejected ↔ a.flip = established := by
      rintro ⟨p,n⟩
      cases p <;> cases n <;> decide
    rw [either_clear,eq (combine .someOf xs),ih]
    simp

theorem exception_controls (xs : List Evidence) (s : Evidence) :
    outcome .exception s (combine .someOf xs) = (.ordinary, established) ↔
    s = established ∧ ∀ x ∈ xs, x = rejected := by
  simp [outcome,meet_clear,all_rejected]

theorem unconfirmed (e : Entry) (k : Nat) (s : Evidence) (f : List (Destination × Evidence)) :
    evaluate e k none s f = none := by simp [evaluate]

theorem incomplete (e : Entry) (k : Nat) (s : Evidence) (m : Option Mode)
    (f : List (Destination × Evidence)) (d : Destination) (hd : d ∈ e.targets)
    (bad : d.state ≠ .live) : evaluate e k m s f = none := by
  have no : e.targets.all (fun x => x.state == .live) ≠ true := by
    intro h
    exact bad (by simpa using (List.all_eq_true.mp h) d hd)
  simp [evaluate,eligible,Bool.eq_false_iff.mpr no]

theorem reordered (e : Entry) (k : Nat) (s : Evidence) (m : Option Mode)
    (f : List (Destination × Evidence)) (bad : f.map Prod.fst ≠ e.targets) :
    evaluate e k m s f = none := by
  simp [evaluate,bad]

end KzLaw.Grouped
