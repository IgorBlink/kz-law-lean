import KzLaw.Kernel.Filing
import KzLaw.Kernel.ScopeList
import KzLaw.Kernel.Alternatives

/-! Parent-level tests with keyed evidence. An input describes one complete
subpoint, including its qualifications. The witness modes ask whether the
record supplies a listed ground, category or exclusion. Neither a missing
witness nor an unlisted ground settles the legal outcome. -/
namespace KzLaw.Parent
open Filing

inductive Mode where
  | every | someOf | one | noneOf | witness | exceptionAt
  deriving DecidableEq, Repr, BEq, Inhabited

structure Head where
  site : Loc
  mode : Mode
  prior : List Nat

def ofList (g : Lists.Group) : Head :=
  ⟨g.parent, match g.kind with
    | .require | .contents | .every => .every
    | .someOf => .someOf
    | .forbid => .noneOf
    | .exemption => .exceptionAt
    | _ => .witness, g.items.map (·.index)⟩

def ofRelation (b : Conditions.Batch) : Head :=
  ⟨b.parent, match b.relation with
    | .oneChoice => .one
    | .oneOrMore => .someOf
    | .carveout => .exceptionAt
    | _ => .witness, b.rows.map (·.item.index)⟩

def ofScope (s : ScopeList.Frame) : Head :=
  ⟨s.parent, if s.negative then .exceptionAt else .witness, s.items.map (·.index)⟩

def ofFile (f : Filing.Frame) : Head :=
  ⟨f.parent, if f.mode = .all then .every else .someOf, f.items.map (·.index)⟩

structure Plan where
  key : Nat
  mode : Mode
  indices : List Nat
  deriving Repr, DecidableEq, Inhabited

/-- Check consecutive locations starting just after the parent. Retain
excluded labels in the source comparison and remove them from evidence. -/
def scan (path : String) (i : Nat) : List (String × Status) → List (String × Bool) → Option (List Nat)
  | [], [] => some []
  | (q,_) :: _, [] => if q.toList.contains '/' then none else some []
  | [], _ :: _ => none
  | (q,state) :: rest, (label,live) :: xs => do
    if q != path ++ "/" ++ label || label == "" || (state == .inForce) != live then none else
      let ns ← scan path (i+1) rest xs
      return if live then i :: ns else ns

theorem truncated (path next : String) (i : Nat) (status : Status)
    (rest : List (String × Status)) (h : next.toList.contains '/' = true) :
    scan path i ((next,status)::rest) [] = none := by simp only [scan,h,↓reduceIte]

def bindPlan (h : Head) (layout : List (String × Bool)) (key : Nat) : Option Plan := do
  let k ← h.site.idx
  let ns ← scan h.site.path (k+1) (h.site.art.subs.drop (k+1)) layout
  if key == 0 || !h.site.inForce || h.prior.isEmpty || ns.take h.prior.length != h.prior then none
  else return ⟨key,h.mode,ns⟩

def check (h : Option Head) (layout : List (String × Bool)) (p : Plan) : Bool :=
  decide (h.bind (fun g => bindPlan g layout p.key) = some p)

/-- Each input must be keyed to its precise parent and carry the active
article indices in source order. Unknown and disputed are different facts. -/
structure Inputs where
  key : Nat
  confirmed : Bool
  facts : List (Nat × Entry)

inductive Outcome where
  | outside | pending | disputed | met | gap | found | noMatch | exceptionFound | prohibited
  deriving Repr, DecidableEq

def allResult (xs : List Entry) : Outcome :=
  match Filing.assess .all xs with
  | .met => .met
  | .gap => .gap
  | .unknown => .pending
  | .disputed => .disputed
  | .outside => .outside

def aggregate (mode : Mode) (xs : List Entry) : Outcome :=
  if mode == .every then allResult xs
  else if .disputed ∈ xs then .disputed
  else if xs.all (· == .excused) then .outside
  else if mode == .one && (xs.filter (· == .present)).length > 1 then .gap
  else if mode == .one && .unknown ∈ xs then .pending
  else if .present ∈ xs then
    match mode with
    | .noneOf => .prohibited
    | .witness => .found
    | .exceptionAt => .exceptionFound
    | _ => .met
  else if .unknown ∈ xs then .pending
  else match mode with
    | .noneOf => .met
    | .witness | .exceptionAt => .noMatch
    | _ => .gap

def Plan.run (p : Plan) (s : Inputs) : Option Outcome :=
  if s.confirmed && p.key == s.key && p.indices == s.facts.map Prod.fst then
    some (aggregate p.mode (s.facts.map Prod.snd))
  else none

theorem keyed (p : Plan) (s : Inputs) (o : Outcome) (h : p.run s = some o) :
    s.confirmed = true ∧ p.key = s.key ∧ p.indices = s.facts.map Prod.fst := by
  simp [Plan.run] at h
  exact ⟨h.1.1.1,h.1.1.2,h.1.2⟩

theorem excluded (p : Plan) (s : Inputs) (n : Nat) (e : Entry)
    (absent : n ∉ p.indices) (extra : (n,e) ∈ s.facts) : p.run s = none := by
  cases eq : p.run s with
  | none => rfl
  | some o =>
    have he := (keyed p s o eq).2.2
    exact (absent (he.symm ▸ List.mem_map.mpr ⟨(n,e),extra,rfl⟩)).elim

theorem conflictStops (m : Mode) (xs : List Entry) (h : .disputed ∈ xs) :
    aggregate m xs = .disputed := by
  cases m <;> simp [aggregate,allResult,assess,h]

theorem witness (xs : List Entry) :
    aggregate .witness xs = .found ↔ Entry.disputed ∉ xs ∧ Entry.present ∈ xs := by
  have ne : Entry.present ∈ xs → xs.all (· == Entry.excused) ≠ true := by
    intro hx ha
    have e := List.all_eq_true.mp ha .present hx
    contradiction
  have ha : (Mode.witness == Mode.every) = false := rfl
  have hb : (Mode.witness == Mode.one) = false := rfl
  by_cases hp : Entry.present ∈ xs
  · simp [aggregate,hp,ne hp,ha,hb]
  · simp [aggregate,hp,ha,hb]
    repeat' split
    all_goals simp

theorem distinguish :
    aggregate .one [.present,.present] = .gap ∧
    aggregate .someOf [.present,.present] = .met ∧
    aggregate .one [.present,.unknown] = .pending ∧
    aggregate .someOf [.present,.unknown] = .met ∧
    aggregate .noneOf [.unknown,.present] = .prohibited ∧
    aggregate .exceptionAt [.absent,.unknown] = .pending ∧
    aggregate .every [.excused,.excused] = .outside := by decide +kernel

end KzLaw.Parent
