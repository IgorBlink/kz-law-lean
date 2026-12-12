import KzLaw.Subjects
import KzLaw.Exchange

/-! Conditional readings of defined terms. The exact wordings and parallel
sources are checked by tools/subject_cases.py. Scope includes date, context,
and the applicability of the provision being tested. Disagreement and lack
of evidence are distinct. Neither is a legal conclusion against a person. -/
namespace KzLaw.SubjectCases
open KzLaw.Subjects Exceptions Acts
set_option maxHeartbeats 4000000

theorem sites :
    ["0/1","0/18","0/47"].all Z1400000228.a1.live = true ∧
    ["0/11","0/17-2","0/25"].all Z030000476_.a1.live = true ∧
    Z030000476_.a1.has "n/25" = false ∧
    ["0/2","0/6","0/8"].all Z070000306_.a1.live = true ∧
    Z100000274_.a1.live "0/15" = true ∧ Z040000588_.a1.live "0/25" = true ∧
    Z1800000204.a4.live "0/29" = true ∧ Z2400000120.a1.live "0/30" = true ∧
    Z010000178_.«a1-1».live "0/6" = true ∧ Z060000126_.a1.live "0/10-2" = true ∧
    Z1200000056.a1.live "0/3" = true ∧
    ["0/24","0/30","0/30-1","0/37","0/39","0/42-1","0/44"].all Z1200000532.a1.live = true ∧
    Z1200000532.a8.live "4-1" = true := by decide +kernel

def target (xs : List (Option Rule)) (offset : Nat) (key : String) (head : Head) : Bool :=
  match xs[offset]? with
  | some (some s) => s.base == key && s.head == head
  | _ => false

theorem headwords :
    target R51.rules 23 "спортсмен высокого класса" .named = true ∧
    target R51.rules 50 "спортсмен" .named = true ∧
    target R51.rules 98 "физическое лицо" .natural = true ∧
    target R27.rules 24 "такси" .named = true ∧
    target R27.rules 33 "легковой автомобиль" .named = true ∧
    target R27.rules 13 "автотранспортное средство" .named = true ∧
    target R37.rules 42 "физическое или юридическое лицо" .person = true ∧
    target R41.rules 71 "физическое лицо" .natural = true ∧
    target R18.rules 44 "юридическое лицо" .corporate = true ∧
    target R34.rules 61 "юридическое лицо" .corporate = true ∧
    target R45.rules 22 "физическое или юридическое лицо" .person = true := by decide +kernel

/-- Gas Act, 8(4-1). Annual aggregate amount of commercial gas acquired.
Use thousandths of one cubic metre. Individual equipment counts are immaterial. -/
def threshold : Nat := 10000000 * 1000
def amount (q : Nat) : Evidence := if threshold ≤ q then established else rejected
def volumeTest (isCompany volume : Evidence) := isCompany.meet volume

/-- Article 1(42-1) refers back to the criterion above. The two exceptions
are memberships, not the presence of a document with a similar name. -/
def large (company volume own investor power : Evidence) :=
  ((volumeTest company volume).meet own).meet (investor.either power).flip

theorem large_iff (c v o i p : Evidence) :
    large c v o i p = established ↔ volumeTest c v = established ∧ o = established ∧
      i = rejected ∧ p = rejected := by
  simp [large,meet_clear,either_clear,and_assoc]

theorem volume_iff (q : Nat) :
    volumeTest established (amount q) = established ↔ 10000000000 ≤ q := by
  by_cases h : 10000000000 ≤ q <;> simp [volumeTest,amount,threshold,h,established,rejected,Evidence.meet]

theorem volume_gap (q : Nat) (o i p : Evidence) :
    (volumeTest established (amount q) = established ∧
     large established (amount q) o i p ≠ established) ↔
    threshold ≤ q ∧ (o ≠ established ∨ i ≠ rejected ∨ p ≠ rejected) := by
  simp only [large_iff,volume_iff,threshold,ne_eq]
  grind

/-- A partition by equipment is a valid input only if disjoint records
sum to the same annual purchase volume. -/
theorem equipment (xs ys : List Nat) (a b : Nat) :
    amount ((xs ++ a :: b :: ys).sum) = amount ((xs ++ (a+b) :: ys).sum) := by
  simp [List.sum_append, List.sum_cons, Nat.add_assoc]

theorem aggregate_example :
    amount 5000000000 = rejected ∧ amount (5000000000 + 5000000000) = established := by decide

theorem edge :
    amount 9999999999 = rejected ∧ amount 10000000000 = established ∧
    large established (amount 10000000000) established rejected rejected = established ∧
    large established (amount 10000000000) established rejected established = rejected ∧
    large established (amount 10000000000) established unknown rejected = unknown := by decide +kernel

/-- Article 1(44) includes actual or planned use. Article 1(30-1) permits
either listed industrial investment or the independent gas conversion branch.
Deal-specific legal and factual qualifications are required as inputs. -/
def station (c listed actual planned : Evidence) :=
  (c.meet listed).meet (actual.either planned)
def industrialInvestor (c production project listed conversion : Evidence) :=
  c.meet (((production.meet project).meet listed).either conversion)

theorem power_qualification (c l a p : Evidence) :
    station c l a p = established ↔
      c = established ∧ l = established ∧ a.either p = established := by
  simp [station,meet_clear,and_assoc]

theorem investor_alternative (x y z : Evidence) :
    industrialInvestor established x y z established = established := by
  cases x; cases y; cases z
  simp [industrialInvestor,Evidence.meet,Evidence.either,established]

/-- A consumer may fall under another branch of article 1(39) even if
article 1(42-1) does not apply. "Other" combines the other four grounds. -/
def gasConsumer (largeBuyer i p other : Evidence) := ((largeBuyer.either i).either p).either other

theorem station_example :
    let p := station established established rejected established
    let big := large established (amount threshold) established rejected p
    big = rejected ∧ gasConsumer big rejected p rejected = established := by decide +kernel

/-- All four earlier classifications must pertain to the same person and time. -/
def high (physical active competes team : Evidence) :=
  memberOf .named established unknown unknown
    (memberOf .natural established physical unknown unknown (active.meet competes)) team

def veteran (physical ended active competes team : Evidence) :=
  ended.meet (high physical active competes team)

theorem veteran_iff (n e a c t : Evidence) :
    veteran n e a c t = established ↔
      e = established ∧ n = established ∧ a = established ∧ c = established ∧ t = established := by
  simp [veteran,high,memberOf,basis,meet_clear,and_assoc]

theorem at_one_time (n a t : Evidence) :
    veteran n established a rejected t = rejected := by
  cases a; cases n; cases t
  simp [veteran,high,memberOf,basis,Evidence.meet,rejected,established]

/-- A reading that looks back for one common time before the career ended.
Never combine team membership at t₁ with competition only at t₂. -/
def former (endTime : Nat) (memberAt : Nat → Prop) := ∃ t, t < endTime ∧ memberAt t
theorem former_witness : former 1 (fun t => t = 0) := ⟨0,by decide,rfl⟩
theorem cannot_splice :
    former 2 (fun t => t = 0) ∧ former 2 (fun t => t = 1) ∧
    ¬ former 2 (fun t => t = 0 ∧ t = 1) := by
  exact ⟨⟨0,by decide,rfl⟩,⟨1,by decide,rfl⟩,fun ⟨t,_,a,b⟩ => by omega⟩

theorem two_readings (n e a c t u v w : Evidence) :
    (veteran n e a c t = established ∧ veteran n e u v w ≠ established) ↔
      e = established ∧ n = established ∧ a = established ∧ c = established ∧ t = established ∧
      (u ≠ established ∨ v ≠ established ∨ w ≠ established) := by
  simp only [ne_eq,veteran_iff]
  grind

/-- Road Transport Act 1(11), (25), (17-2). Only the definitions. -/
def seats (passengers : Nat) := if passengers ≤ 8 then established else rejected
def vehicle (motor passengersAndLuggage capacity equipped dedicated : Evidence) :=
  let car := (motor.meet passengersAndLuggage).meet capacity
  let taxi := car.meet equipped
  (car,taxi,taxi.meet dedicated)

theorem accessible (m d e s : Evidence) (n : Nat) :
    (vehicle m d (seats n) e s).2.2 = established ↔ m = established ∧ d = established ∧
      n ≤ 8 ∧ e = established ∧ s = established := by
  have ne : rejected ≠ established := by decide
  by_cases h : n ≤ 8 <;> simp [vehicle,meet_clear,seats,h,and_assoc,ne]

theorem driver_not_counted (total : Nat) (h : 0 < total) :
    total - 1 ≤ 8 ↔ total ≤ 9 := by omega

/-- Scope here is a transaction concerning an item made exclusively for children's play,
with the other scope and exclusion checks supplied independently. -/
def toy (n c buying : Evidence) := memberOf .person established n c unknown buying
def general (n deal privateUse : Evidence) :=
  memberOf .natural established n unknown unknown (deal.meet privateUse)
def retail (n buying intent usingItem privateUse : Evidence) :=
  general n ((buying.either intent).either usingItem) privateUse

theorem company_buys (intent usingItem privateUse : Evidence) :
    toy rejected established established = established ∧
    retail rejected established intent usingItem privateUse = rejected := by
  refine ⟨rfl,?_⟩
  cases intent; cases usingItem; cases privateUse
  simp [retail,general,memberOf,basis,Evidence.meet,rejected,established]

theorem intention :
    toy established rejected rejected = rejected ∧
    retail established rejected established rejected established = established := by decide

/-- A selected art. 30(1) route also requires an actual retail purchase.
Intent alone does not meet this condition. Disputed premises stay visible. -/
def asEvidence : Lists.Fact → Evidence
  | .yes => established | .no => rejected | .missing => unknown
def exchangeGate (consumer purchase : Evidence) (o k b g : Lists.Fact) :=
  (consumer.meet purchase).meet (asEvidence (Exchange.ordinary o k b g))

theorem exchange_iff (consumer purchase : Evidence) (o k b g : Lists.Fact) :
    exchangeGate consumer purchase o k b g = established ↔
    consumer = established ∧ purchase = established ∧ o = .yes ∧ k = .yes ∧ b = .yes ∧ g = .yes := by
  have h (z : Lists.Fact) : asEvidence z = established ↔ z = .yes := by cases z <;> decide
  simp [exchangeGate,meet_clear,h,Exchange.necessary,and_assoc]

def loan (n c bank syndicated micro : Evidence) :=
  (c.meet bank,c.meet syndicated,(n.either c).meet micro)
theorem borrower (bank syndicated : Evidence) :
    loan established rejected bank syndicated established = (rejected,rejected,established) := by rfl

def utility (n c electric regulated plan heat own resale : Evidence) :=
  let person := n.either c
  (person.meet electric,person.meet (regulated.either plan),
    (person.meet heat).meet (own.either resale))
theorem heat_resale :
    (utility rejected established rejected rejected rejected established rejected established).2.2 =
    established := by decide

end KzLaw.SubjectCases
