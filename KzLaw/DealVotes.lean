import KzLaw.Meetings

/-! Local decision paths for Act 415. All values use the same valuation
date and units within a pair. Evidence of affiliation, transaction scope
and aggregation must be established outside the counting functions. -/
namespace KzLaw.DealVotes
open Ballots

structure Attendance where
  registered : Bool
  representedByProxy : Bool
  authorised : Bool
  arrivedToVote : Bool
  mixed : Bool
  validBallotInTime : Bool

inductive Channel where
  | absent | paper | inPerson | check
  deriving Repr, DecidableEq

/-- Articles 45(4) and 48(2), (2-1). A timely, valid absentee ballot
includes authentication and admission to the list. An unresolved conflict
at registration never produces a second packet of votes. -/
def channel (x : Attendance) : Channel :=
  if x.arrivedToVote then
    if x.registered && (!x.representedByProxy || x.authorised) then
      if x.validBallotInTime && !x.mixed then .check else .inPerson
    else if x.validBallotInTime then .check else .absent
  else if x.validBallotInTime then .paper else .absent

theorem no_duplicate (x : Attendance) (h : x.arrivedToVote = true) :
    channel x ≠ .paper := by
  simp [channel,h]
  grind

structure Link where
  several : Bool
  sameAsset : Bool
  sameParty : Bool
  affiliatedGroup : Bool
  oneAgreement : Bool
  linkedAgreements : Bool
  charter : Bool
  meeting : Bool

def linked (x : Link) : Bool :=
  x.several && ((x.sameAsset && (x.sameParty || x.affiliatedGroup)) ||
    x.oneAgreement || x.linkedAgreements || x.charter || x.meeting)

structure Transaction where
  property : Option (Nat × Nat)
  securities : Option (Nat × Nat)
  majorByCharter : Bool
  shareholderByCharter : Bool

/-- A missing pair means the type does not apply. Unknown inputs must
be resolved before calling this function. Each sum is for a single
transaction or an already linked group. Art. 68(1), 36(1)(17-1), 70. -/
inductive Size where
  | invalid | ordinary | board | meeting
  deriving Repr, DecidableEq

def size (x : Transaction) : Size :=
  let (value, assets) := x.property.getD (0,1)
  let (count, placed) := x.securities.getD (0,1)
  if assets = 0 ∨ placed = 0 ∨ count > placed then .invalid
  else if 2*value ≥ assets then .meeting
  else if 4*value ≥ assets ∨ 4*count ≥ placed ∨ x.majorByCharter then
    if x.shareholderByCharter then .meeting else .board
  else .ordinary

theorem asset_route (v a : Nat) (h : 0 < a) :
    size ⟨some (v,a),none,false,false⟩ = .board ↔ a ≤ 4*v ∧ 2*v < a := by
  simp [size, Nat.ne_of_gt h]
  grind

theorem counts_not_assets :
    size ⟨none,some (50,100),false,false⟩ = .board ∧
    size ⟨some (50,100),none,false,false⟩ = .meeting := by decide +kernel

structure Relation where
  affiliate : Bool
  party : Bool
  agent : Bool
  intermediary : Bool
  affiliateOfParticipatingEntity : Bool

def interest (r : Relation) : Bool :=
  r.affiliate && (r.party || r.agent || r.intermediary || r.affiliateOfParticipatingEntity)

inductive Exception71 where
  | none | shareAcquisitionOrBuyback | secrecy | reorganisation | coveredProcurement | statutoryForm
  deriving DecidableEq, Repr

def involved (rs : List Relation) (exception : Exception71) : Bool :=
  decide (exception = .none) && rs.any interest

theorem interested_iff (rs : List Relation) (e : Exception71) :
    involved rs e = true ↔ e = .none ∧ ∃ r ∈ rs, interest r = true := by
  simp [involved]

/-- The article 71(2)(5) statutory form exclusion is different from the
article 73(1) proviso for standard terms approved by the board. -/
structure Facts where
  specialGroup74 : Bool
  interested : Bool
  major : Bool
  sole : Bool
  approvedTerms : Bool
  directorsAll : Bool
  commonAll : Bool
  insufficientBoardVotes : Bool
  deriving Repr

def par2 (f : Facts) : Bool := f.directorsAll || f.insufficientBoardVotes
def par3 (f : Facts) : Bool := (f.directorsAll && f.commonAll) || f.insufficientBoardVotes

inductive Route where
  | outside | noInterest | soleOwner | majorMeeting | checkTerms | board
  | disinterested | overlap
  deriving DecidableEq, Repr

/-- This comparison isolates the two ordinary fallback clauses. Major,
single-owner and approved-terms branches are reported separately for review. -/
def route (f : Facts) : Route :=
  if f.specialGroup74 then .outside
  else if !f.interested then .noInterest
  else if f.sole then .soleOwner
  else if f.major then .majorMeeting
  else if f.approvedTerms then .checkTerms
  else if par2 f then (if par3 f then .overlap else .disinterested)
  else .board

theorem subset (f : Facts) (h : par3 f = true) : par2 f = true := by
  simp [par2,par3] at *
  grind

theorem overlap_iff (f : Facts) :
    route f = .overlap ↔ f.specialGroup74 = false ∧ f.interested = true ∧ f.sole = false ∧
      f.major = false ∧ f.approvedTerms = false ∧
      ((f.directorsAll = true ∧ f.commonAll = true) ∨ f.insufficientBoardVotes = true) := by
  simp [route,par2,par3]
  grind

structure Poll where
  disinterested : Nat
  others : Nat
  disinterestedYes : Nat
  otherYes : Nat
  deriving Repr

inductive Outcome where
  | invalid | emptyClass | both | onlyTwo | onlyThree | neither
  deriving Repr, DecidableEq

/-- Ordinary shares only, full attendance, one vote per share. The first
reading counts only those without an interest. The second counts all.
No assumption about which provision prevails. -/
def comparePoll (x : Poll) : Outcome :=
  if x.disinterestedYes > x.disinterested ∨ x.otherYes > x.others ∨
      x.disinterested+x.others = 0 then .invalid
  else if x.disinterested = 0 then .emptyClass
  else
    let a := 2*x.disinterestedYes > x.disinterested
    let b := 2*(x.disinterestedYes+x.otherYes) > x.disinterested+x.others
    if a then (if b then .both else .onlyTwo) else if b then .onlyThree else .neither

theorem opposite (x : Poll) :
    (comparePoll x = .onlyTwo ∨ comparePoll x = .onlyThree) ↔
      0 < x.disinterested ∧ x.disinterestedYes ≤ x.disinterested ∧ x.otherYes ≤ x.others ∧
      ((2*x.disinterestedYes > x.disinterested ∧ 2*(x.disinterestedYes+x.otherYes) ≤ x.disinterested+x.others) ∨
       (2*x.disinterestedYes ≤ x.disinterested ∧ 2*(x.disinterestedYes+x.otherYes) > x.disinterested+x.others)) := by
  unfold comparePoll
  grind

theorem witnesses :
    route ⟨false,true,false,false,false,false,false,true⟩ = .overlap ∧
    comparePoll ⟨40,60,25,0⟩ = .onlyTwo ∧
    comparePoll ⟨40,60,19,35⟩ = .onlyThree ∧
    comparePoll ⟨0,100,0,60⟩ = .emptyClass := by decide +kernel

theorem same_electorate (x : Poll) (h : x.others = 0) :
    comparePoll x ≠ .onlyTwo ∧ comparePoll x ≠ .onlyThree := by
  rw [← not_or, opposite]
  omega

/-- Every nonempty split of the electorate admits a vote that separates
the two tests, including when their numerical thresholds coincide. -/
theorem can_diverge (d o : Nat) :
    (∃ a b, comparePoll ⟨d,o,a,b⟩ = .onlyTwo ∨ comparePoll ⟨d,o,a,b⟩ = .onlyThree)
    ↔ d > 0 ∧ o > 0 := by
  simp only [opposite]
  constructor
  · rintro ⟨a,b,h⟩
    omega
  · intro h
    by_cases k : 2*(d/2+1) ≤ d+o
    · exact ⟨d/2+1,0,by omega⟩
    · exact ⟨d/2,o,by omega⟩

inductive Review where
  | scope | facts | register | attendance | vote (x : Outcome)
  deriving DecidableEq, Repr

/-- Closed example domain of ordinary shares, full attendance and all
eligible ballots cast. Totals from a different meeting cannot be substituted. -/
def review (f : Facts) (r : Meetings.Register) (p : Poll) : Review :=
  if route f ≠ .overlap then .scope
  else if f.commonAll ≠ decide (p.disinterested = 0) then .facts
  else if r.total ≠ p.disinterested + p.others ∨ r.yes ≠ p.disinterestedYes + p.otherYes ∨
          r.cast ≠ r.total then .register
  else if Meetings.attendance r .first ≠ .enough then .attendance
  else .vote (comparePoll p)

theorem linked_vote (f : Facts) (r : Meetings.Register) (p : Poll) (o : Outcome)
    (h : review f r p = .vote o) :
    route f = .overlap ∧ r.total = p.disinterested + p.others ∧ r.cast = r.total ∧
    Meetings.attendance r .first = .enough ∧ comparePoll p = o := by
  unfold review at h
  grind

theorem example_73 :
    let f : Facts := ⟨false,true,false,false,false,false,false,true⟩
    review f ⟨100,100,100,100,100,25⟩ ⟨40,60,25,0⟩ = .vote .onlyTwo ∧
    review f ⟨100,100,100,100,100,54⟩ ⟨40,60,19,35⟩ = .vote .onlyThree ∧
    review f ⟨100,100,100,100,100,55⟩ ⟨40,60,19,35⟩ = .register ∧
    review { f with major := true } ⟨100,100,100,100,100,54⟩ ⟨40,60,19,35⟩ = .scope := by decide +kernel

end KzLaw.DealVotes
