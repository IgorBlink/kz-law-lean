import KzLaw.TreatyData

/-! Conditional readings of Articles 1–5 in the VAT agreement attached
to Z980000271_. No inference of present status or of an actual exchange date. -/
namespace KzLaw.TreatyCases
open KzLaw.Treaty KzLaw.TreatyData KzLaw.Exceptions

def vat : Entry := b44[11]

theorem directive :
    vat.act = "Z980000271_" ∧ (vat.ru.map (·.dates)) = some [19970210] ∧
    (vat.kk.map (·.dates)) = some [19970218] ∧
    direction vat vat.key true established established = some .ratification ∧
    direction vat vat.key false established established = some .ratification := by decide +kernel

theorem differing :
    [b41[4],b43[18],vat,b44[14]].map Treaty.compare =
      [.singleDifference,.singleDifference,.singleDifference,.singleDifference] ∧
    Treaty.compare b12[3] = .sameOrder ∧
    Treaty.compare b13[0] = .differentLists ∧ Treaty.compare b38[1] = .differentLists :=
  by decide +kernel

inductive Gate where
  | missing | invalid | before | reached
  deriving DecidableEq, Repr

/-- Closed lower bound when a date is supplied. The two events are
independent. Missing evidence of exchange is not evidence of no exchange. -/
def crossed (onDay : Nat) (event : Option Nat) : Gate :=
  if !(calendar onDay).valid then .invalid else
  match event with
  | none => .missing
  | some d => if !(calendar d).valid then .invalid else
      if d ≤ onDay then .reached else .before

structure Timeline where
  signature : Option Nat
  exchange : Option Nat

def milestones (t : Timeline) (day : Nat) : Gate × Gate :=
  (crossed day t.signature, crossed day t.exchange)

theorem independent (s x y : Option Nat) (d : Nat) :
    (milestones ⟨s,x⟩ d).1 = (milestones ⟨s,y⟩ d).1 ∧
    (milestones ⟨x,s⟩ d).2 = (milestones ⟨y,s⟩ d).2 := ⟨rfl,rfl⟩

theorem effect_needs_event (day : Nat) (e : Option Nat) (h : crossed day e = .reached) :
    ∃ n, e = some n ∧ (calendar n).valid = true ∧ n ≤ day := by
  cases e with
  | none => unfold crossed at h; split at h <;> contradiction
  | some n =>
    refine ⟨n,rfl,?_⟩
    simp [crossed] at h
    split at h
    · contradiction
    · split at h
      · contradiction
      · rename_i ok
        split at h
        · exact ⟨by simpa using ok,by assumption⟩
        · contradiction

/-- The two proposed signature dates give different answers for exactly
the days 10 to 17 February inclusive. This is a sensitivity test. -/
theorem interval (day : Nat) (d : (calendar day).valid = true) :
    crossed day (some 19970210) ≠ crossed day (some 19970218) ↔
    19970210 ≤ day ∧ day < 19970218 := by
  have x : (calendar 19970210).valid = true := by decide +kernel
  have y : (calendar 19970218).valid = true := by decide +kernel
  simp [crossed,d,x,y]
  split <;> split <;> simp <;> omega

theorem one_week_later :
    milestones ⟨some 19970210,none⟩ 19970217 = (.reached,.missing) ∧
    milestones ⟨some 19970218,none⟩ 19970217 = (.before,.missing) ∧
    milestones ⟨some 19970218,none⟩ 19970218 = (.reached,.missing) := by decide +kernel

inductive Kind where
  | goods | works | services
  deriving DecidableEq, Repr

inductive Treatment where
  | zero | importerLaw
  deriving DecidableEq, Repr

structure Tax where
  basis : Treatment
  customsAtImport : Bool
  deriving DecidableEq, Repr

/-- Articles 1–3. Scope includes the right counterparties and movement
from one party to the other. The importer rate is supplied by domestic law. -/
def destination (scope : Evidence) (exporting : Bool) (k : Kind) : Option Tax :=
  if scope = established then
    if exporting then some ⟨.zero,false⟩ else some ⟨.importerLaw,decide (k = .goods)⟩
  else none

theorem zero_and_import (k : Kind) :
    destination established true k = some ⟨.zero,false⟩ ∧
    destination established false k = some ⟨.importerLaw,decide (k = .goods)⟩ :=
  by cases k <;> decide

theorem other_goods (k : Kind) (scope : Evidence) (h : scope ≠ established) (exporting : Bool) :
    destination scope exporting k = none := by simp [destination,h]

/-- Article 4 read together with the designated authorities in Article 1. -/
def consultation (parties interpretationOrApplication : Evidence) : Evidence :=
  parties.meet interpretationOrApplication

theorem finance_ministries (p q : Evidence) :
    consultation p q = established ↔ p = established ∧ q = established := meet_clear p q

/-- Article 5(3). Timeliness refers to at least six months' advance
notice. The caller confirms the period and settlement of all obligations. -/
def departure (written timely settled : Evidence) : Evidence :=
  written.meet (timely.meet settled)

theorem conditions (w t s : Evidence) :
    departure w t s = established ↔ w = established ∧ t = established ∧ s = established := by
  simp [departure,meet_clear]

end KzLaw.TreatyCases
