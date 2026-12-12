import KzLaw.Kernel.Basic

/-! A deontic reading is conditional on review of a complete local predicate.
  Each State names a nonempty set of permissible outcomes. Permit the
  omission of an act and forbid the act are different constraints. -/
namespace KzLaw.Modal

inductive Force where
  | mayAct | barAct | mayOmit | barOmit
  deriving BEq, DecidableEq, Repr

inductive State where
  | actOnly | either | omitOnly
  deriving BEq, DecidableEq, Repr

def allows (s : State) (doing : Bool) : Bool :=
  match s with
  | .actOnly => doing
  | .either => true
  | .omitOnly => !doing

def fits (f : Force) (s : State) : Bool :=
  match f with
  | .mayAct => allows s true
  | .barAct => !(allows s true)
  | .mayOmit => allows s false
  | .barOmit => !(allows s false)

def options (fs : List Force) : List State :=
  [State.actOnly, .either, .omitOnly].filter fun s => fs.all fun f => fits f s

theorem exact_states (fs : List Force) (s : State) :
    s ∈ options fs ↔ ∀ f ∈ fs, fits f s = true := by
  have member : s ∈ [State.actOnly, .either, .omitOnly] := by cases s <;> simp
  simp [options, member, List.mem_filter, List.all_eq_true]

theorem monotone (fs : List Force) (f : Force) (s : State)
    (ok : s ∈ options (f::fs)) : s ∈ options fs := by
  rw [exact_states] at *
  exact fun g h => ok g (List.mem_cons_of_mem f h)

theorem omission_is_weaker :
    options [.mayOmit] = [.either,.omitOnly] ∧ options [.barAct] = [.omitOnly] ∧
    options [.mayAct,.mayOmit] = [.either] := by decide

theorem two_permissions (s : State) :
    fits .mayAct s = true ∧ fits .mayOmit s = true ↔ s = .either := by
  cases s <;> decide

theorem contradiction (fs : List Force) (x : Force.mayAct ∈ fs) (y : Force.barAct ∈ fs) :
    options fs = [] := by
  apply List.eq_nil_iff_forall_not_mem.mpr
  intro s h
  have yes := (exact_states fs s).mp h _ x
  have no := (exact_states fs s).mp h _ y
  cases s <;> simp_all [fits,allows]

inductive Outcome where
  | yes | no | undetermined | inconsistent | withheld
  deriving BEq, DecidableEq, Repr

def ask (fs : List Force) (doing : Bool) : Outcome :=
  let ss := options fs
  if ss.isEmpty then .inconsistent
  else if ss.all (fun s => allows s doing) then .yes
  else if ss.all (fun s => !allows s doing) then .no
  else .undetermined

theorem no_silent_default (doing : Bool) :
    ask [] doing = .undetermined := by cases doing <;> decide

theorem different_questions :
    ask [.mayOmit] true = .undetermined ∧ ask [.barAct] true = .no ∧
    ask [.mayOmit] false = .yes ∧ ask [.barAct] false = .yes ∧
    ask [.mayAct,.barAct] false = .inconsistent := by decide

theorem no_explosion (fs : List Force) (doing : Bool) :
    ask fs doing = .inconsistent ↔ options fs = [] := by
  unfold ask
  cases options fs with
  | nil => simp
  | cons a l =>
    simp only [List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte]
    split
    · simp
    · split <;> simp

structure Entry where
  act : String
  article : String
  path : String
  index : Nat
  key : Nat
  line : Nat
  start : Nat
  cue : Nat
  afterCue : Nat
  verb : Nat
  stop : Nat
  last : Nat
  force : Force
  deriving Repr

def Entry.valid (p : Entry) : Bool :=
  p.act != "" && p.article != "" && p.path != "" &&
  decide (0 < p.key ∧ 0 < p.line ∧ p.start < p.cue ∧ p.cue < p.afterCue ∧
          p.afterCue < p.verb ∧ p.verb < p.stop ∧ p.stop ≤ p.last)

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

structure Review where
  key : Nat
  normative : Bool
  inScope : Bool
  effective : Bool

def confirmed (e : Entry) (r : Review) : Bool :=
  e.valid && r.key == e.key && r.normative && r.inScope && r.effective

def replay (e : Entry) (r : Review) (doing : Bool) : Outcome :=
  if confirmed e r then ask [e.force] doing else .withheld

def together (e f : Entry) (r s : Review) (sameFacts doing : Bool) : Outcome :=
  if sameFacts && confirmed e r && confirmed f s then ask [e.force,f.force] doing
  else .withheld

theorem requires_review (e : Entry) (r : Review) (d : Bool)
    (h : replay e r d ≠ .withheld) :
    r.key = e.key ∧ r.normative = true ∧ r.inScope = true ∧ r.effective = true := by
  unfold replay at h
  split at h
  · rename_i ok
    simp only [confirmed, Bool.and_eq_true, beq_iff_eq] at ok
    exact ⟨ok.1.1.1.2,ok.1.1.2,ok.1.2,ok.2⟩
  · contradiction

theorem requires_alignment (e f : Entry) (r s : Review) (same d : Bool)
    (h : together e f r s same d = .inconsistent) :
    same = true ∧ confirmed e r = true ∧ confirmed f s = true := by
  unfold together at h
  split at h
  · rename_i ok
    simpa [Bool.and_eq_true,and_assoc] using ok
  · contradiction
end KzLaw.Modal
