import KzLaw.Addresses
import KzLaw.Acts.K2600000000
import KzLaw.Acts.Z010000267_

/-! Selected provisions of the two archived constitutions. A negative
membership test never authorizes a restriction. A date selects between
these two texts only, conditional on there being an applicable edition.
Numbered addresses refer to the printed text, not the archive file key. -/
namespace KzLaw.Constitution
open KzLaw.Addresses KzLaw.Acts.K2600000000 KzLaw.Effect

set_option maxHeartbeats 4000000
set_option maxRecDepth 8000

theorem old_sites :
    (["11","13","14","15","16","17","19","22","26","39"].all fun a =>
      resolve a_K950001000_ a "" "" == .found 1) = true ∧
    resolve a_K950001000_ "16" "1" "" = .found 2 ∧
    resolve a_K950001000_ "26" "2" "" = .found 3 ∧
    resolve a_K950001000_ "39" "3" "" = .found 4 := by decide +kernel

theorem current_sites :
    ([«a12»,«a14»,«a16»,«a17»,«a20»,«a22»,«a25»].map Art.num =
      ["12","14","16","17","20","22","25"]) ∧
    [«a12»,«a14»,«a16»,«a17»,«a20»,«a22»,«a25»].all (·.live "") ∧
    «a18».live "1" ∧ «a29».live "2" ∧ ["1","2","3"].all «a41».live ∧
    ["1","2"].all «a94».live ∧ ["1","2","3","4","5","6"].all «a95».live ∧
    ["1","2","3"].all «a96».live ∧ KzLaw.Acts.Z010000267_.«a3».live "" := by decide +kernel

theorem split_file :
    resolve a_K930001000_ "1" "" "" = .many ∧
    resolve a_K930001000_ "1-2" "" "" = .missing := by decide +kernel

def cut := Date.ordinal ⟨2026,7,1⟩
def changed (onDay : Nat) := decide (cut ≤ onDay)

/-- Art 39(3) 1995, Art 41(3) 2026. Test the cross-reference, not all
possible sources or the merits of a particular case. -/
def cited (newer : Bool) (a p : Nat) : Bool :=
  if newer then [12,14,16,17,20,22,25].contains a
  else [11,13,14,15,17,19,22].contains a || (a == 16 && p == 1) || (a == 26 && p == 2)

-- Each row is one topic. It contains a point from each text, not an
-- assertion that every right or exception in these articles is identical.
def topics : List (Nat × Nat × Nat × Nat) :=
  [(11,1,14,1),(13,1,12,1),(14,1,16,1),(15,1,17,1),(16,1,18,1),
   (17,1,20,1),(19,1,22,1),(22,1,25,1),(26,2,29,2)]

theorem by_topic :
    topics.all (fun (a,p,_,_) => cited false a p) = true ∧
    topics.filter (fun (_,_,a,p) => !(cited true a p)) =
      [(16,1,18,1),(26,2,29,2)] := by decide +kernel

theorem partial_old (p : Nat) :
    (cited false 16 p = true ↔ p = 1) ∧ (cited false 26 p = true ↔ p = 2) := by
  simp [cited]

/-- Art 41: input facts about the aim, necessity, motive and whether the
action is capable of breaking the specified forms of concord are external.
Political motive applies to a restriction of citizens' rights. Paragraph 2
is a separate test even when no restriction has been identified. -/
structure Facts where
  restricting : Bool
  citizen : Bool
  political : Bool
  statutory : Bool
  necessaryExtent : Bool
  recognizedAim : Bool
  breaksConcord : Bool
  deriving Repr

def bars (named : Bool) (f : Facts) :=
  f.breaksConcord || (f.restricting &&
    (named || (f.citizen && f.political) || !f.statutory || !f.necessaryExtent || !f.recognizedAim))

theorem listed (f : Facts) (h : f.restricting = true) : bars true f = true := by
  simp [bars,h]

theorem other_checks (f : Facts) (h : f.restricting = true) :
    bars false f = false ↔ f.breaksConcord = false ∧
    (f.citizen = true → f.political = false) ∧ f.statutory = true ∧
    f.necessaryExtent = true ∧ f.recognizedAim = true := by
  simp [bars,h,and_assoc]

theorem political_motive (f : Facts) (b : Bool) (h : f.restricting = true)
    (c : f.citizen = true) (p : f.political = true) : bars b f = true := by
  simp [bars,h,c,p]

/-- Article 95. Computation of the last day of a month-based period
requires a separate calendar. The trigger must be available first. -/
inductive Duty where
  | announce | elect | vicePresident | constitutionalCourt | electionsBoard | auditBoard | otherHeads
  deriving Repr, DecidableEq

def trigger (session : Option Nat) : Duty → Option Nat
  | .announce | .elect | .otherHeads => some cut
  | _ => session.filter (fun d => decide (cut ≤ d))

def months : Duty → Nat
  | .announce => 1
  | _ => 2

def timely (d : Duty) (session lastDay : Option Nat) (actual : Nat) (consent : Bool) : Option Bool := do
  let start ← trigger session d
  let limit ← lastDay
  if limit < start then none
  else some (decide (start ≤ actual ∧ actual ≤ limit) && (d != .vicePresident || consent))

theorem two_origins :
    trigger none .announce = some cut ∧ months .announce = 1 ∧
    trigger none .elect = some cut ∧ months .elect = 2 ∧
    trigger none .otherHeads = some cut ∧
    [.vicePresident,.constitutionalCourt,.electionsBoard,.auditBoard].all
      (fun d => trigger none d == none && months d == 2) := by decide +kernel

theorem consent_needed (s t : Option Nat) (d : Nat) :
    timely .vicePresident s t d false ≠ some true := by
  cases h : trigger s .vicePresident <;> cases t <;> simp [timely,h] <;> split <;> simp

/-- Separate events for the constitutional court, election commission
and audit chamber. A late appointment alone does not terminate continuity. -/
def retained (day : Nat) (termination : Option Nat) : Bool :=
  changed day && !(termination.any (fun t => decide (t ≤ day)))

theorem stays_until (day endDay : Nat) :
    retained day (some endDay) = true ↔ cut ≤ day ∧ day < endDay := by
  simp [retained,changed]

theorem parliament_end (day : Nat) :
    changed day = true ↔ cut ≤ day := by simp [changed]

/-- Art 96(1,3). Apply separately to each part of an existing instrument
or of an eligible normative decision. Pending comparison remains open. -/
def carried (eligible : Bool) (conflict : Option Bool) : Option Bool :=
  if eligible then conflict.map (!·) else none

theorem separate_parts :
    carried true (some false) = some true ∧ carried true (some true) = some false ∧
    carried true none = none ∧ carried false (some false) = none := by decide +kernel

/-- Art 96(2): this is a duty to take the required measures. Whether the
authority is covered and the measures are necessary are supplied facts. -/
def alignmentGap (covered necessary taken : Bool) := covered && necessary && !taken

theorem alignment_iff (c n t : Bool) :
    alignmentGap c n t = true ↔ c = true ∧ n = true ∧ t = false := by
  simp [alignmentGap,and_assoc]

/-- Art 94(2) and amending law 306-VIII art 1 para 26. The first paragraph
introduces the list. Remaining codes identify start dates (month*100+day).
The unchanged ranges are compared separately in the source checker. -/
def before : List Nat := [0,101,308,321,501,507,509,706,830,1216]
def after : List Nat := [0,101,308,315,321,501,507,509,706,1216]
def insertFourth (xs : List Nat) := xs.take 3 ++ [315] ++ xs.drop 3
def deleteNinth (xs : List Nat) := xs.take 8 ++ xs.drop 9

theorem edits :
    insertFourth (deleteNinth before) = after ∧
    deleteNinth (insertFourth before) ≠ after ∧
    (deleteNinth (insertFourth before)).contains 706 = false ∧
    (deleteNinth (insertFourth before)).contains 830 = true ∧
    after.contains 706 = true ∧ after.contains 830 = false := by decide +kernel

def anniversary (d : Date) : Bool :=
  d.valid && (d.month * 100 + d.day == if changed d.ordinal then 315 else 830)

/-- Only the two dates under these two versions. No assumption here about
days off, special decrees, weekends or retroactive recognition. -/
theorem calendar_cases :
    anniversary ⟨2025,8,30⟩ = true ∧ anniversary ⟨2026,3,15⟩ = false ∧
    anniversary ⟨2026,8,30⟩ = false ∧ anniversary ⟨2027,3,15⟩ = true ∧
    changed (Date.ordinal ⟨2026,6,30⟩) = false ∧ changed cut = true := by decide +kernel

end KzLaw.Constitution
