import KzLaw.Kernel.Effect

/-! A source record is a file index. No force-of-law is assigned to the
secondary files. A repeal premise requires a separate, explicit Change. -/
namespace KzLaw.Sources
open KzLaw.Effect

structure File where
  num : String
  fingerprint : Nat

structure Record where
  key : String
  marked : Bool
  articles : List File

def Record.ok (r : Record) : Bool :=
  !r.key.isEmpty && r.articles.all (fun x => !x.num.isEmpty && x.fingerprint != 0)

structure Change where
  oldKey : String
  newKey : String
  article : String
  line : Nat
  cut : Date
  evidence : Nat
  oldHeader : Nat

def Change.valid (x : Change) : Bool :=
  !(x.oldKey.isEmpty || x.newKey.isEmpty || x.article.isEmpty) &&
  x.oldKey != x.newKey && x.line != 0 && x.cut.valid && x.evidence != 0 && x.oldHeader != 0

/-- A dated transition with no exception in the selected clause.
Dates before the cut do not by themselves establish earlier applicability. -/
def Change.gate (x : Change) (key : String) (d : Nat) : Gate :=
  if !x.valid then .invalid
  else if key = x.oldKey then window d none (some x.cut.ordinal)
  else if key = x.newKey then window d (some x.cut.ordinal) none
  else .noEvidence

theorem stop_iff (x : Change) (d : Nat) (ok : x.valid = true) :
    x.gate x.oldKey d = .expired ↔ x.cut.ordinal ≤ d := by
  simp [Change.gate,ok,window]

theorem start_iff (x : Change) (d : Nat) (ok : x.valid = true) :
    x.gate x.newKey d = .opens ↔ x.cut.ordinal ≤ d := by
  have ne : x.newKey ≠ x.oldKey := by
    intro eq
    simp [Change.valid,eq] at ok
  simp [Change.gate,ok,ne,window]

theorem together (x : Change) (d : Nat) (ok : x.valid = true) :
    x.gate x.oldKey d = .expired ↔ x.gate x.newKey d = .opens :=
  (stop_iff x d ok).trans (start_iff x d ok).symm

theorem unrelated (x : Change) (k : String) (d : Nat) (ok : x.valid = true)
    (h : k ≠ x.oldKey) (g : k ≠ x.newKey) : x.gate k d = .noEvidence := by
  simp [Change.gate,ok,h,g]

theorem before (x : Change) (d : Nat) (ok : x.valid = true)
    (earlier : d < x.cut.ordinal) : x.gate x.oldKey d = .noEvidence := by
  simp [Change.gate,ok,window,earlier]
end KzLaw.Sources
