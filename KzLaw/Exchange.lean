import KzLaw.Kernel.Clauses
import KzLaw.Kernel.Effect
import KzLaw.Acts.Z100000274_.S0
import KzLaw.Acts.K940001000_.S0
import KzLaw.Acts.K990000409_.S0

/-! Selected predicates for exchange and refund in retail. Article 14 refers
to article 30. A mismatch in the two time tests alone cannot establish
a contradiction. Inputs are days, not timestamps. No transition rule for
sales spanning the amendment is inferred from the date of a request. -/
namespace KzLaw.Exchange
open Lists Lists.Fact Acts Effect

theorem sources :
    ["1","2","3"].all Z100000274_.a14.live = true ∧
    ["1","1/1","1/2","1/3","1/4","1/5","1/6","1-1"].all Z100000274_.a30.live = true ∧
    ["1","2","3","4"].all K990000409_.a454.live = true ∧
    K990000409_.a452.live "2" = true ∧ K940001000_.a238.live "1" = true ∧
    K940001000_.a173.live "" = true ∧ K940001000_.a175.live "" = true := by decide +kernel

/-- 320-VIII, art. 1(10)(3). The deferred commencement in art. 2 concerns
1(7)(3), a different clause. Publication is an external input. -/
def former := "6) абонентского устройства сотовой связи"
def addition := ", прошедшего верификацию"
def amended := "6) абонентского устройства сотовой связи, прошедшего верификацию."
theorem wording : former ++ addition ++ "." = amended := by decide +kernel

def firstPublication := Date.ordinal ⟨2026,6,20⟩
def newText := Date.ordinal ⟨2026,8,20⟩
def revised (onDay : Nat) : Bool := decide (newText ≤ onDay)
theorem amendment :
    Trigger.start {published := some firstPublication} (.afterDays 60) = some newText ∧
    revised (Date.ordinal ⟨2026,8,19⟩) = false ∧ revised newText = true := by decide +kernel

inductive Product where
  | ordinary | medical | underwear | hosiery | animalsPlants | listedByLength | phone
  deriving Repr, DecidableEq

/-- Only the six exclusions in art. 30(1). No presumption that any
unverified device is saleable, suitable or of adequate quality. -/
def eligibleKind (newer : Bool) (p : Product) (verified : Fact) : Fact :=
  match p with
  | .ordinary => yes
  | .phone => if newer then Conditions.applyTest .unless yes verified else no
  | _ => no

theorem relaxed (newer : Bool) (p : Product) (v : Fact) :
    eligibleKind newer p v = yes ↔
      p = .ordinary ∨ (newer = true ∧ p = .phone ∧ v = no) := by
  cases newer <;> cases p <;> cases v <;> decide

theorem changed (p : Product) (v : Fact) :
    eligibleKind false p v ≠ eligibleKind true p v ↔ p = .phone ∧ v ≠ yes := by
  cases p <;> cases v <;> decide

inductive Receipt where
  | present | lost | notIssued | other
  deriving Repr, DecidableEq

def evidence (d : Receipt) (boughtHere : Fact) : Fact :=
  match d with
  | .present => yes
  | .lost | .notIssued => boughtHere
  | .other => missing

theorem alternate (d : Receipt) (x : Fact) :
    evidence d x = yes ↔ d = .present ∨ ((d = .lost ∨ d = .notIssued) ∧ x = yes) := by
  cases d <;> cases x <;> decide

structure Condition where
  nonFood : Fact
  adequate : Fact
  unused : Fact
  appearance : Fact
  properties : Fact
  seals : Fact
  labels : Fact

def Condition.check (g : Condition) : Fact :=
  allHold [g.nonFood,g.adequate,g.unused,g.appearance,g.properties,g.seals,g.labels]

def ordinary (other kind proofOfSale preservation : Fact) : Fact :=
  allHold [other,kind,proofOfSale,preservation]

theorem necessary (o k e g : Fact) :
    ordinary o k e g = yes ↔ o = yes ∧ k = yes ∧ e = yes ∧ g = yes := by
  cases o <;> cases k <;> cases e <;> cases g <;> decide

/-- The seller must lack the needed substitute for this refund route.
The independent duty to ensure exchange or return is left disjunctive. -/
def refund (exchange stock : Fact) : Fact := Conditions.applyTest .unless exchange stock

theorem stock_test (ex stock : Fact) :
    refund ex stock = yes ↔ ex = yes ∧ stock = no := by cases ex <;> cases stock <;> decide

def placeOfExchange (purchase : String) (agreed : Option String) := agreed.getD purchase

/-- Day of event = 0. The next day is day 1 under Civil Code 173.
Only compare positive elapsed days after delivery. The supplied shift
is to the next working day per art. 175, not a generated holiday calendar. -/
def limit (start longer shift : Nat) : Nat := start + max 14 longer + shift
def within (start deadline day : Nat) : Bool := decide (start < day ∧ day ≤ deadline)
def clock (start longer shift day : Nat) := within start (limit start longer shift) day

/-- Difference between tests when both periods last exactly 14 days
with no shift, for every acquisition, transfer and claim day. -/
theorem split_iff (a t d : Nat) (order : a ≤ t) :
    (clock t 14 0 d = true ∧ clock a 14 0 d = false) ↔
    t < d ∧ a + 14 < d ∧ d ≤ t + 14 := by
  simp [clock,within,limit]
  omega

theorem same_event (a t l s d : Nat) (h : a = t) : clock t l s d = clock a l s d := by
  rw [h]

theorem extension (a t l s d : Nat) (h : a ≤ t) (cover : t + 14 ≤ a + l + s)
    (ok : clock t 14 0 d = true) : clock a l s d = true := by
  have ok2 : t < d ∧ d ≤ t + max 14 14 + 0 := of_decide_eq_true ok
  apply decide_eq_true
  show a < d ∧ d ≤ a + max 14 l + s
  omega

theorem gap_size (a t : Nat) (h : a ≤ t) :
    limit t 14 0 - max t (limit a 14 0) = min 14 (t - a) := by
  unfold limit
  omega

def testTime (ok : Bool) (base : Fact) : Fact := if ok then base else no

/-- The p.1-1 category is supplied as a single legal fact. It is not
a synonym for every defect and does not depend on the art.30(1) list. -/
def exceptional (qualified : Fact) (a shift day : Nat) : Fact :=
  testTime (within a (a + 30 + shift) day) qualified

theorem thirty (q : Fact) (a s d : Nat) :
    exceptional q a s d = yes ↔ q = yes ∧ a < d ∧ d ≤ a + 30 + s := by
  by_cases h : a < d ∧ d ≤ a + 30 + s
  · simp [exceptional,testTime,within,h]
  · simp [exceptional,testTime,within,h]

theorem witness :
    clock 3 14 0 15 = true ∧ clock 0 14 0 15 = false ∧
    clock 3 14 0 17 = true ∧ clock 3 14 0 18 = false ∧
    clock 0 17 0 17 = true ∧ clock 0 14 1 15 = true ∧
    exceptional yes 0 0 30 = yes ∧ exceptional yes 0 0 31 = no := by decide +kernel

/-- Two possible readings, with or without the additional deadline.
Neither reading turns a failed test into a prohibition. -/
def readings (base : Fact) (buyer seller : Bool) : Fact × Fact :=
  (testTime buyer base, testTime (buyer && seller) base)

theorem divergence (base : Fact) (buyer seller : Bool) :
    (readings base buyer seller).1 = yes ∧ (readings base buyer seller).2 = no ↔
    base = yes ∧ buyer = true ∧ seller = false := by
  cases base <;> cases buyer <;> cases seller <;> decide
end KzLaw.Exchange
