import KzLaw.Definitions.D31

/-! An act may assign more than one description to the same normalized name.
Distinguish a repeated headword from a disagreement about a specific case.
Minutes are offsets from the boundary printed in art. 1(20-3). There is no
default offset or default time zone for the current day in art. 1(19). -/
namespace KzLaw.OperatingDay
open Definition

/-- An observation concerns the whole description of one indexed entry.
A missing observation, an empty search, or disagreement means no joint verdict. -/
def consensus (evidence : Entry → Option Bool) (xs : List Entry) : Option Bool :=
  match xs with
  | [] => none
  | x :: tail =>
    let v := evidence x
    if tail.all (fun y => evidence y == v) then v else none

theorem consensus_iff (evidence : Entry → Option Bool) (xs : List Entry) (b : Bool) :
    consensus evidence xs = some b ↔ xs ≠ [] ∧ ∀ x ∈ xs, evidence x = some b := by
  cases xs with
  | nil => simp [consensus]
  | cons x xs =>
    simp only [consensus]
    split
    · rename_i agree
      have h := List.all_eq_true.mp agree
      simp only [beq_iff_eq] at h
      constructor
      · intro first
        refine ⟨by simp, ?_⟩
        intro y hy
        rcases List.mem_cons.mp hy with rfl | h'
        · exact first
        · exact (h y h').trans first
      · exact fun h' => h'.2 x (by simp)
    · rename_i no
      constructor
      · simp
      · intro hall
        exfalso
        apply no
        apply List.all_eq_true.mpr
        intro y hy
        exact beq_iff_eq.mpr ((hall.2 y (by simp [hy])).trans (hall.2 x (by simp)).symm)

theorem confined (ev : Entry → Option Bool) (xs : List Entry) (a t : String) (b : Bool)
    (h : consensus ev (search a t xs) = some b) :
    ∃ e ∈ xs, e.site.art.act = a ∧ e.term = t ∧ e.scope = .act ∧
      e.site.inForce = true ∧ ev e = some b := by
  obtain ⟨hne,hall⟩ := (consensus_iff _ _ _).mp h
  obtain ⟨e,he⟩ := List.exists_mem_of_ne_nil _ hne
  obtain ⟨ha,ht,hs,hi⟩ := in_scope he
  exact ⟨e,(List.mem_filter.mp he).1,ha,ht,hs,hi,hall e he⟩

noncomputable def hits :=
  search "Z040000588_" "операционные сутки" Definitions.D31.entries

set_option maxHeartbeats 3500000 in
theorem both :
    hits.map (fun e => (e.site.art.num,e.site.path,e.line,e.fingerprint)) =
      [("1","0/19",127431,0xd91faf4a8bb039433b5e6d6e2477961cfb7d3f6418b1c5878ea39afe30da954a),
       ("1","0/20-3",127435,0xe2e0a75aa2df4a643852e1ec5d0a096175ffbd45667e746cbf7e624cdde5f418)] := by
  decide +kernel

theorem payment_sources :
    Acts.Z040000588_.«a19-1».live "5" = true ∧
    Acts.Z040000588_.«a19-1».live "5/15" = true ∧
    Acts.Z040000588_.«a19-1».live "6" = true := by decide +kernel

/-- Agreement on one candidate period requires matching truth values.
An operator's current day and implementation of the daily schedule may
describe the same period. Their equivalence is not assumed. -/
def readings (managed scheduled : Bool) (e : Entry) : Option Bool :=
  if e.site.path == "0/19" then some managed
  else if e.site.path == "0/20-3" then some scheduled else none

set_option maxHeartbeats 6000000 in
theorem answer (managed scheduled : Bool) :
    consensus (readings managed scheduled) hits =
      if managed = scheduled then some managed else none := by
  cases managed <;> cases scheduled <;> decide +kernel

def early (payment start : Int) : Bool := decide (payment < start)
def current (payment : Int) (givenStart : Option Int) : Option Bool :=
  givenStart.map (early payment)

theorem unspecified (t : Int) : current t none = none := rfl

theorem changes (t a b : Int) :
    early t a ≠ early t b ↔ min a b ≤ t ∧ t < max a b := by
  simp only [early, ne_eq, decide_eq_decide]
  omega

theorem boundary (t : Int) : early t t = false := by simp [early]

/-- Condition in art. 19-1(5)(15), assuming the single-purchaser regime.
The second argument captures the express carve-out for a supplier.
Outside its scope this clause says nothing about the payment. -/
def advance (purchase supplier : Bool) (paid : Bool) : Option Bool :=
  if purchase && !supplier then some paid else none

/-- Trigger for the negative consequence in §6, comparing two readings
of whether the scope limitation of §5(15) carries over. False is only
absence of this trigger. It never proves admission. -/
def trigger (carry purchase supplier paid : Bool) : Bool :=
  purchase && !(carry && supplier) && !paid

theorem exception (purchase paid : Bool) :
    advance purchase true paid = none := by simp [advance]

theorem consequences (purchase supplier paid : Bool) :
    trigger false purchase supplier paid ≠ trigger true purchase supplier paid ↔
    purchase = true ∧ supplier = true ∧ paid = false := by
  cases purchase <;> cases supplier <;> cases paid <;> decide

theorem cutoff (t a b : Int) :
    trigger false true false (early t a) ≠ trigger false true false (early t b) ↔
    min a b ≤ t ∧ t < max a b := by
  simp [trigger, ← changes]

end KzLaw.OperatingDay
