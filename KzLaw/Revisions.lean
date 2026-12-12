import KzLaw.Notices
import KzLaw.Acts.K1500000414.S0

/-! Art. 204(1–2) illustrates why a different opening date for a revision
is not automatically contradictory. We model the choice between the original
and the listed revision, prior to any subsequent changes. -/
namespace KzLaw.Revisions
open KzLaw.Effect KzLaw.Notice KzLaw.Acts.K1500000414

inductive Version where
  | beforeAct | original | revised | badOrder
  deriving Repr, DecidableEq

def select (intro change d : Nat) : Version :=
  if change < intro then .badOrder
  else if d < intro then .beforeAct
  else if d < change then .original else .revised

theorem revised_iff (i r d : Nat) (h : i ≤ r) :
    select i r d = .revised ↔ r ≤ d := by
  unfold select
  repeat' first | split | (simp_all; try omega)

theorem original_iff (i r d : Nat) :
    select i r d = .original ↔ i ≤ d ∧ d < r := by
  unfold select
  repeat' first | split | (simp_all; try omega)

def intro := Date.ordinal ⟨2016,1,1⟩
def change := Date.ordinal ⟨2017,1,1⟩

theorem locations :
    ["1","2","2/1","2/2","2/3","2/4","2/5"].all a204.live = true ∧
    a1.live "1/64" = true ∧ a26.live "1/4" = true ∧ a30.live "1/6" = true ∧
    a57.live "1/1" = true ∧ a60.live "0/3" = true := by decide +kernel

def isChange (g : Group) : Bool :=
  g.owner == "K1500000414" && g.count == 5 &&
  decide (g.label = .different) &&
  g.note.start {} == some change && g.base.bind (fun c => c.trigger.start {}) == some intro

theorem trace : (KzLaw.Notices.batch8[33]?).any isChange = true := by decide +kernel

theorem correct_boundary :
    select intro change (Date.ordinal ⟨2015,12,31⟩) = .beforeAct ∧
    select intro change (Date.ordinal ⟨2016,1,1⟩) = .original ∧
    select intro change (Date.ordinal ⟨2016,12,31⟩) = .original ∧
    select intro change (Date.ordinal ⟨2017,1,1⟩) = .revised := by decide +kernel

end KzLaw.Revisions
