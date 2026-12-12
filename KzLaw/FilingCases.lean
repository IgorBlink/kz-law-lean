import KzLaw.FilingData

/-! Kazakhstan Act 73-V on identity documents. These are tests of the
listed fields in Art. 7 and the existence of a basis under Art. 19.
They do not decide issuance, authenticity, use, or other legislation. -/
namespace KzLaw.FilingCases
open Filing Acts.Z1300000073
set_option maxRecDepth 4000
set_option maxHeartbeats 3000000

/-- Art. 6(1) enumerates twelve ordinary documents. The special criminal
procedure sentence after that list is outside the domain. -/
inductive Doc where
  | passport | identity | residence | stateless | diplomatic | service
  | refugee | seafarer | foreign | returnPaper | birth | travel
  deriving Repr, DecidableEq

open Doc
def docs : List Doc :=
  [passport,identity,residence,stateless,diplomatic,service,refugee,seafarer,foreign,returnPaper,birth,travel]

def number : Doc → Nat
  | passport => 1 | identity => 2 | residence => 3 | stateless => 4
  | diplomatic => 5 | service => 6 | refugee => 7 | seafarer => 8
  | foreign => 9 | returnPaper => 10 | birth => 11 | travel => 12

theorem addressed (d : Doc) : docs[number d - 1]? = some d ∧
    (Loc.mk a6 ("1/" ++ toString (number d)) (some (number d))).inForce = true := by
  cases d <;> decide +kernel

inductive Field where
  | name | born | sex | ethnicity | citizenship | photo | issuer | issued | signature | iin | prints
  deriving Repr, DecidableEq

def fields : List Field :=
  [.name,.born,.sex,.ethnicity,.citizenship,.photo,.issuer,.issued,.signature,.iin,.prints]

inductive Need where
  | required | excepted | onRequest | conditional | unlisted
  deriving Repr, DecidableEq

/-- The last input concerns the separate registration law. Unknown remains
conditional. Absence from a positive list never supplies a prohibition. -/
def need (d : Doc) (requested : Bool) (special : Option Bool) : Field → Need
  | .name | .born | .issuer => .required
  | .sex | .citizenship | .photo | .issued | .signature =>
    if d = birth then .excepted else .required
  | .ethnicity =>
    if d ∈ [passport,identity,diplomatic,service] then
      if requested then .required else .onRequest
    else .unlisted
  | .iin =>
    if d ∈ [passport,identity,residence,stateless,diplomatic,service,birth,travel]
    then .required else .unlisted
  | .prints =>
    if d ∈ [passport,identity,residence,stateless,refugee,seafarer] then
      match special with
      | some true => .required
      | some false => .unlisted
      | none => .conditional
    else .unlisted

inductive Language where
  | kaz | rus | eng
  deriving Repr, DecidableEq

/-- Read the two specific sentences of Art. 7(3) first. "rus" models the
holder's choice when available. Extra languages are not tested. -/
def languages (d : Doc) (rus : Bool) : List Language :=
  let chosen : Language := if rus then .rus else .kaz
  match d with
  | diplomatic | service | seafarer | travel => [.kaz,.eng]
  | passport | stateless => [chosen,.eng]
  | _ => [chosen]

theorem birth_exception (q : Bool) (s : Option Bool) (d : Doc) :
    need d q s .photo = .excepted ↔ d = birth := by
  cases d <;> simp [need]

theorem birth_iin (q : Bool) (s : Option Bool) :
    need birth q s .iin = .required ∧ need birth q s .signature = .excepted := by
  exact ⟨rfl,rfl⟩

theorem separate_gate (q : Bool) (s : Option Bool) (d : Doc) :
    need d q s .prints = .required ↔
      number d ∈ [1,2,3,4,7,8] ∧ s = some true := by
  cases d <;> rcases s with _|(_|_) <;> simp [need,number]

theorem holder_choice (d : Doc) (q : Bool) (s : Option Bool) :
    need d q s .ethnicity = .required ↔ number d ∈ [1,2,5,6] ∧ q = true := by
  cases d <;> cases q <;> simp [need,number]

theorem english_set (d : Doc) (q : Bool) :
    Language.eng ∈ languages d q ↔ number d ∈ [1,4,5,6,8,12] := by
  cases d <;> cases q <;> decide +kernel

theorem language_override (q : Bool) :
    languages diplomatic q = [.kaz,.eng] ∧ languages travel q = [.kaz,.eng] :=
  ⟨rfl,rfl⟩

noncomputable def particulars : Frame := FilingData.F4.data[12]
noncomputable def grounds : Frame := FilingData.F4.data[13]
def labels : List String := ["1","2","3","4","6","7","8","9","10","11"]

theorem sources :
    particulars.parent.art.num = "7" ∧ particulars.parent.art.act = "Z1300000073" ∧
    particulars.mode = .all ∧ particulars.items.map Lists.Item.label =
    ["1","2","3","4","5","6","7","8","9"] ∧
    (["2","2-1","3"].all a7.live = true) ∧
    grounds.parent.art.num = "19" ∧ grounds.parent.art.act = "Z1300000073" ∧
    grounds.mode = .any ∧ grounds.items.map Lists.Item.label = labels ∧
    a19.live "0/5" = false := by decide +kernel

def evidence (present : List String) : List (String × Entry) :=
  labels.map fun s => (s, if s ∈ present then .present else .absent)

theorem missing_item_five :
    grounds.check true (evidence ["5"]) = some .gap ∧
    grounds.check true (evidence ["6"]) = some .met ∧
    grounds.check true (evidence ["1","11"]) = some .met ∧
    grounds.check false (evidence ["2"]) = none ∧
    grounds.check true (("5",.present) :: evidence []) = none := by decide +kernel

end KzLaw.FilingCases
