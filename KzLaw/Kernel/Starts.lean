import KzLaw.Kernel.Effect
import KzLaw.Kernel.Basic

/-! Conditional opening dates for identified clauses. A grant of evidence is
specific to one rule and one target. No date is selected from newspaper
metadata. Lengths in months need a separately confirmed last day. -/
namespace KzLaw.Starts
open Effect

structure Rule where
  key : Nat
  act : String
  source : String
  atPath : String
  line : Nat
  kind : Trigger
  qualified : Bool
  special : Bool
  target : String
  targetPath : String
  deriving Repr

def Rule.bound (r : Rule) (loc : Loc) (x : Option Loc) (general : Option Clause) : Bool :=
  r.key != 0 && r.line != 0 && loc.inForce && loc.art.act == r.act &&
  loc.art.num == r.source && loc.path == r.atPath &&
  (match x with
   | none => !r.special && r.target == "" && r.targetPath == ""
   | some l => r.special && l.art.act == r.act && l.inForce &&
       r.target == l.art.num && r.targetPath == l.path) &&
  (match r.kind with
   | .fixed d => d.valid
   | .afterDays n | .afterMonths n => n != 0
   | .publication => true
   | _ => false) &&
  (match general with
   | some c => !r.special && c.valid && r.act == c.owner && r.line == c.line &&
               r.qualified == c.qualified && decide (r.kind = c.trigger)
   | none => true)

structure Evidence where
  key : Nat
  reviewed : Bool
  published : Option Date := none
  periodEnd : Option (Nat × Date) := none
  deriving Repr

inductive Answer where
  | wrongRule | unreviewed | insufficient | invalid | before | reached
  deriving Repr, DecidableEq

def compareDay (d : Date) (start : Nat) : Answer :=
  if start > (Date.mk 9999 12 31).ordinal then .invalid
  else if d.ordinal < start then .before else .reached

def fromPrint (p : Option Date) (f : Date → Answer) : Answer :=
  match p with
  | none => .insufficient
  | some day => if day.valid then f day else .invalid

/-- Matching a scope and reviewing the applicability of general and special
clauses are caller obligations, including when there is no explicit proviso. -/
def run (r : Rule) (e : Evidence) (onDay : Date) : Answer :=
  if e.key != r.key || r.key == 0 then .wrongRule
  else if !e.reviewed then .unreviewed
  else if !onDay.valid then .invalid
  else match r.kind with
  | .fixed start => if start.valid then compareDay onDay start.ordinal else .invalid
  | .publication => fromPrint e.published fun day => compareDay onDay day.ordinal
  | .afterDays n => fromPrint e.published fun day =>
      if n == 0 then .invalid else compareDay onDay (day.ordinal + n + 1)
  | .afterMonths n => fromPrint e.published fun day =>
      match e.periodEnd with
      | none => .insufficient
      | some (k,last) =>
        if k != n || k == 0 || !last.valid || last.ordinal ≤ day.ordinal then .invalid
        else compareDay onDay (last.ordinal + 1)
  | _ => .insufficient

theorem prerequisites (r : Rule) (e : Evidence) (d : Date) (h : run r e d = .reached) :
    e.key = r.key ∧ r.key ≠ 0 ∧ e.reviewed = true ∧ d.valid = true := by
  unfold run at h
  split at h
  · contradiction
  · rename_i k
    split at h
    · contradiction
    · rename_i v
      split at h
      · contradiction
      · rename_i z
        simp at k v z
        exact ⟨k.1,k.2,v,z⟩

theorem needsPublication (r : Rule) (e : Evidence) (d : Date)
    (missing : e.published = none) (notFixed : ∀ s, r.kind ≠ .fixed s) :
    run r e d ≠ .reached ∧ run r e d ≠ .before := by
  cases h : r.kind <;> simp [run,h,fromPrint,missing]
  all_goals first | exact (notFixed _ h).elim | (repeat' split) <;> simp_all

theorem endRequired (r : Rule) (e : Evidence) (d : Date) (n : Nat)
    (months : r.kind = .afterMonths n) (missing : e.periodEnd = none) :
    run r e d ≠ .reached ∧ run r e d ≠ .before := by
  cases h : e.published <;> simp [run,months,fromPrint,missing,h] <;>
    (repeat' split) <;> simp_all

theorem fullDays (d p : Date) (n : Nat) (cap : p.ordinal + n + 1 ≤ (Date.mk 9999 12 31).ordinal) :
    compareDay d (p.ordinal + n + 1) = .reached ↔ p.ordinal + n < d.ordinal := by
  simp [compareDay,Nat.not_lt.mpr cap]
  omega

/-- When both possibilities use the same delay, the answers diverge on
exactly the half-open interval between the candidate starts. -/
theorem disagreement (a b days day : Nat) (order : a ≤ b) :
    (decide (a + days + 1 ≤ day) ≠ decide (b + days + 1 ≤ day)) ↔
      a + days + 1 ≤ day ∧ day < b + days + 1 := by
  by_cases x : a + days + 1 ≤ day <;> by_cases y : b + days + 1 ≤ day <;> simp [x,y] <;> omega

end KzLaw.Starts
