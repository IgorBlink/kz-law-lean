import KzLaw.CitationReview
import KzLaw.Kernel.Effect

/-! Separate proof of an edited reference from a proposed reading.
The editions and effective-date premises come from the source ledger.
The numerical tests are independent conditions, never a binding decision. -/
namespace KzLaw.CitationCases
open KzLaw.Acts KzLaw.Citation KzLaw.Effect
set_option maxRecDepth 6000
set_option maxHeartbeats 8000000

theorem housing_candidates :
    Z970000094_.a42.live "6" = true ∧
    Z970000094_.a42.has "6/9" = false ∧ Z970000094_.a42.has "6/11" = false ∧
    common Z970000094_.a42 ["9","11"] = ["5","14"] ∧
    ["5/9","5/11","14/9","14/11"].all Z970000094_.a42.live = true := by decide +kernel

theorem agenda_locations :
    ["1","2","3","4","5","6","7","8","9","11","14","15","17"].all Z970000094_.a42.live = true ∧
    (List.range 22).all (fun n => Z970000094_.a42.live ("5/" ++ toString (n+1))) = true := by
  decide +kernel

theorem no_numeric_repair :
    common Z2500000245.a59 ["2","3","5","1"] = ["2","8"] ∧
    ["9/1","9/2","9/3","9/5"].any Z2500000245.a59.has = false ∧
    ["8","8/1","8/2","8/3","8/4","8/5","9"].all Z2500000245.a59.live = true ∧
    Z2500000245.a66.live "5" = true := by decide +kernel

def publication : Date := ⟨2026,5,20⟩

/-- For these two editions of Article 66(5) only. Dates before the snapshot
or an unverified publication day fall outside this comparison. -/
def citedParent (d : Date) (first : Option Nat) : Option Nat := do
  let start ← Trigger.publication.start { published := first }
  if !d.valid || d.ordinal < (Date.mk 2026 5 12).ordinal then none
  else some (if d.ordinal < start then 9 else 8)

theorem exception_applies :
    citedParent ⟨2026,5,12⟩ (some publication.ordinal) = some 9 ∧
    citedParent ⟨2026,5,19⟩ (some publication.ordinal) = some 9 ∧
    citedParent publication (some publication.ordinal) = some 8 ∧
    citedParent ⟨2026,5,20⟩ none = none ∧
    (Date.mk 2026 7 1).ordinal = publication.ordinal + 42 := by decide +kernel

theorem after_publication (day : Date) (valid : day.valid = true)
    (start : publication.ordinal ≤ day.ordinal) :
    citedParent day (some publication.ordinal) = some 8 := by
  have lower : (Date.mk 2026 5 12).ordinal ≤ publication.ordinal := by decide +kernel
  have h := Nat.not_lt.mpr (Nat.le_trans lower start)
  simp [citedParent, Trigger.start, valid, h, Nat.not_lt.mpr start]

/-- Article 59(8). The individual legal and factual findings are inputs.
Each item has its own flag, since more than one ground may apply. -/
structure Facts where
  reformEstablished : Bool
  favorableReport : Bool
  termExpired : Bool
  extensionGround : Bool
  sentencedToImprisonment : Bool
  minorReachedEighteen : Bool
  deceased : Bool

def grounds (f : Facts) : List Bool :=
  [f.reformEstablished && f.favorableReport, f.termExpired && !f.extensionGround,
   f.sentencedToImprisonment, f.minorReachedEighteen, f.deceased]

/-- Article 66(5) points to the whole paragraph first, then specific
subsets. The fourth ground has no separate route in the next two sentences. -/
def mappings (f : Facts) : Bool × Bool × Bool :=
  ((grounds f).any id, (grounds f)[1]! || (grounds f)[2]! || (grounds f)[4]!, (grounds f)[0]!)

theorem unassigned_fourth (f : Facts) :
    mappings f = (true,false,false) ↔ grounds f = [false,false,false,true,false] := by
  obtain ⟨a,b,c,d,e,g,h⟩ := f
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases g <;> cases h <;> decide

/-- One voting unit per distinct property, including one jointly owned unit.
An allocation to owners is not a count of unique people. -/
def votes (ordinary joint : Nat) : Nat := ordinary + joint

theorem owners_and_units :
    votes 2 1 = 3 ∧ votes 0 1 = 1 ∧ votes 3 0 = 3 := by decide +kernel

structure Tally where
  total : Nat
  present : Nat
  yes : Nat

def Tally.valid (t : Tally) : Bool :=
  decide (0 < t.total ∧ t.yes ≤ t.present ∧ t.present ≤ t.total)

/-- Test owner support in either eligible group, independently. -/
def initiators (total backing : Nat) : Option Bool :=
  if total == 0 || total < backing then none else some (decide (total ≤ 10 * backing))

/-- Article 42(15), owner-initiated special signature condition. -/
def signatures (total backing signed : Nat) : Option Bool := do
  let ok ← initiators total backing
  if !ok || backing < signed then none else some (decide (3 ≤ signed))

theorem two_cannot_sign (t b s : Nat) (small : b ≤ 2) : signatures t b s ≠ some true := by
  unfold signatures initiators
  split <;> simp [Option.bind]
  omega

/-- Exact calendar offset in paragraph 6. No inference on earlier delivery. -/
def fiveDays (notice meeting : Date) : Option Bool :=
  if notice.valid && meeting.valid && notice.ordinal ≤ meeting.ordinal
  then some (notice.ordinal + 5 == meeting.ordinal) else none

/-- The opening quorum counts owners of apartments and non-residential
premises. This is always shown separately from the parking vote. -/
def quorum (t : Tally) : Option Bool :=
  if t.valid then some (decide (t.total < 2 * t.present)) else none

def allOwners (item : Nat) : Bool := decide ((6 ≤ item ∧ item ≤ 16) ∨ item = 21)

def parkingItem (item : Nat) : Bool := item == 9 || item == 11

/-- Apply the rule in paragraph 8 to the specified item considered in
isolation. For 9 and 11 this is a comparator, not a choice of electorate. -/
def chamber (item : Nat) (t : Tally) : Option Bool := do
  let q ← quorum t
  if item == 0 || 22 < item then none
  else some (q && decide ((if allOwners item then t.total else t.present) < 2 * t.yes))

/-- Paragraph 9 has an explicit vote count but a missing reference.
The caller must first supply the hypothesis about paragraph 5. -/
def parking (useFive : Bool) (item : Nat) (t : Tally) : Option Bool :=
  if useFive && parkingItem item && t.valid then some (decide (t.total < 2 * t.yes)) else none

/-- Paragraph 11, an entrance-specific contribution. -/
def entrance (t : Tally) (outsideBudget otherAffected minutes : Bool) : Option Bool :=
  if t.valid then some (outsideBudget && !otherAffected && minutes && decide (2*t.total < 3*t.yes))
  else none

theorem ordinary_threshold (t : Tally) (valid : t.valid = true) :
    chamber 3 t = some true ↔ t.total < 2*t.present ∧ t.present < 2*t.yes := by
  simp [chamber, quorum, valid, allOwners]

theorem special_threshold (t : Tally) (valid : t.valid = true) :
    chamber 7 t = some true ↔ t.total < 2*t.yes := by
  have le : t.yes ≤ t.present := by
    simp [Tally.valid] at valid
    exact valid.2.1
  simp [chamber, quorum, valid, allOwners]
  omega

theorem different_denominators (t : Tally) (v : t.valid = true) :
    chamber 3 t = some true ∧ chamber 7 t ≠ some true ↔
    t.total < 2*t.present ∧ t.present < 2*t.yes ∧ 2*t.yes ≤ t.total := by
  rw [ordinary_threshold t v, Ne, special_threshold t v]
  omega

theorem contrasting_votes :
    chamber 3 ⟨10,6,4⟩ = some true ∧ chamber 7 ⟨10,6,4⟩ = some false ∧
    chamber 9 ⟨10,6,4⟩ = some false ∧ parking false 9 ⟨7,5,4⟩ = none ∧
    parking true 9 ⟨7,5,4⟩ = some true ∧ parking true 11 ⟨8,6,4⟩ = some false ∧
    entrance ⟨6,5,4⟩ true false true = some false ∧
    entrance ⟨6,5,5⟩ true false true = some true ∧
    fiveDays ⟨2028,2,25⟩ ⟨2028,3,1⟩ = some true := by decide +kernel

end KzLaw.CitationCases
