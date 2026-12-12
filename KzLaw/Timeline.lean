import KzLaw.Authority
import KzLaw.Boundaries
import KzLaw.Commencement
import KzLaw.Acts.K2600000000.S0

/-! Opening dates and a clash of end dates. This is a statement about the
archived text and a specified interpretation of an end date as exclusive.
It cannot establish priority of amendments or a particular tax liability. -/
namespace KzLaw.Timeline
open KzLaw.Effect KzLaw.Boundaries KzLaw.Authority KzLaw.Acts
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

def day (year month date : Nat) := Date.ordinal ⟨year,month,date⟩

theorem calendar :
    Date.valid ⟨2000,2,29⟩ = true ∧ Date.valid ⟨1900,2,29⟩ = false ∧
    Date.valid ⟨2027,2,29⟩ = false ∧ Date.valid ⟨2028,2,29⟩ = true ∧
    day 2028 2 29 + 1 = day 2028 3 1 ∧ day 2027 12 31 + 1 = day 2028 1 1 ∧
    day 2029 1 1 - day 2027 1 1 = 731 := by decide +kernel

theorem calendarExample :
    ordinaryStart .lawOrDecreeOrCabinet {published:=some (day 2028 2 20)} none =
       some (day 2028 3 2) ∧
    ordinaryStart .lawOrDecreeOrCabinet {signed:=some (day 2028 2 10)} none = none ∧
    ordinaryStart .kurultai {} (some 400) = some 400 := by decide +kernel

/-- Constitutional commencement K2600000000, art. 94(1); distinct from
the referendum date and the snapshot date. No retroactive effect inferred. -/
def constitutionGate (d : Nat) : Gate := window d (some (day 2026 7 1)) none

theorem constitutionOpening :
    K2600000000.a94.live "1" = true ∧
    constitutionGate (day 2026 6 30) = .pending ∧
    constitutionGate (day 2026 7 1) = .opens := by decide +kernel

def taxEntry (c : Clause) : Bool := c.owner == "K2500000214"
def taxOpens : Option Nat :=
  (Commencement.batch0.find? taxEntry).bind fun c => c.trigger.start {}

/-- A provision printed in the act can be scheduled for a later date. -/
noncomputable def delayed (on : Nat) : List String :=
  ((rules.filter fun b => b.source.art.act == "K2500000214" &&
    b.direction == .start && b.blocks on).map fun b => b.provision.art.num)

theorem taxOpening :
    taxOpens = some (day 2026 1 1) ∧
    delayed (day 2026 6 30) = ["189","92","790","791","792","793","794","795","796","797"] ∧
    delayed (day 2026 12 31) = ["92","790","791","792","793","794","795","796","797"] ∧
    delayed (day 2027 1 1) = [] := by decide +kernel

/-- Key retains the exact position and the part qualifier. The test does
not regard other subpoints of art. 337(2) as the same provision. -/
def exact337 (b : Bound) : Bool :=
  b.provision.art.act == "K2500000214" && b.provision.art.num == "337" &&
  b.provision.path == "2/13" && b.provision.idx == some 21 &&
  b.qualifier == "part1" && b.direction == .stop

noncomputable def stops : List (String × String × Nat) :=
  (rules.filter exact337).map fun b => (b.source.art.num,b.source.path,b.day)

/-- Both references resolve to the same live structural location. -/
theorem twoStops :
    K2500000214.a337.live "2/13" = true ∧
    stops = [("848","2/1",day 2027 1 1),("848","2/3",day 2029 1 1)] :=
  by decide +kernel

theorem noSingleStop :
    ¬ ∃ t : Nat, ∀ s ∈ stops, s.2.2 = t := by
  rw [twoStops.2]
  rintro ⟨t,h⟩
  have a : day 2027 1 1 = t := h ("848","2/1",day 2027 1 1) (by simp)
  have b : day 2029 1 1 = t := h ("848","2/3",day 2029 1 1) (by simp)
  exact (by decide +kernel : day 2027 1 1 ≠ day 2029 1 1) (a.trans b.symm)

def passes (t d : Nat) : Prop :=
  window d (some (day 2026 1 1)) (some t) = .opens

/-- An iff over all ordinal days, not a check of a few example dates.
Before the later bound but from the earlier bound, only the second reading
passes the start-and-stop test. Other applicability requirements are separate. -/
theorem disagreement (d : Nat) :
    (¬ (passes (day 2027 1 1) d ↔ passes (day 2029 1 1) d)) ↔
      day 2027 1 1 ≤ d ∧ d < day 2029 1 1 := by
  have h : day 2026 1 1 < day 2027 1 1 := by decide +kernel
  have g : day 2027 1 1 < day 2029 1 1 := by decide +kernel
  simp only [passes, half_open]
  omega

/-- The numbers 1 and 3 are subpoint labels, not timestamps.
Without evidence of a later governing act, leave priority unresolved. -/
theorem noTextualTieBreak :
    precedence .code .code (day 2026 1 1) (day 2026 1 1) .neither = .undecided ∧
    precedence .code .code (day 2026 1 1) (day 2026 1 1) .unknown = .insufficient :=
  by decide +kernel

end KzLaw.Timeline
