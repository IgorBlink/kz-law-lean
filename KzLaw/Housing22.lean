import KzLaw.Acts.Z970000094_.S0

/-!
Article 22, law Z970000094_. A local, conditional reading for research.
Use lake env lean --run tools/CheckHousing.lean [LawCodex/kz lexifina/kazakhstan-law]
LawCodex/kz 9f09e0847651bbee25e5ffb88db2cc112ab3c5d4 (RU 2026-08-09, KK 2026-03-12).
lexifina/kazakhstan-law 2c50249bf73b75efd94902e7e641f8d0b2831c7b, RU.
A spelling comparison cannot identify how a copying problem arose.
-/
namespace KzLaw.Housing22
set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

theorem sites :
    ["1","2","3"].all KzLaw.Acts.Z970000094_.a22.live = true := by decide +kernel

/-- For arbitrary text the transposition preserves all characters, including spaces. -/
theorem permutation (p x y q : List Char) :
    List.Perm (p ++ (x ++ y) ++ q) (p ++ (y ++ x) ++ q) :=
  (List.Perm.append_left p List.perm_append_comm).append_right q

/-- Applying the inverse permutation recovers the original. -/
def exchange (a b c : Nat) (s : String) : String :=
  let t := s.toList
  String.ofList (t.take a ++ ((t.drop b).take (c-b) ++ (t.drop a).take (b-a)) ++ t.drop c)

-- Source strings projected directly from the pinned Russian Markdown lines.
-- BEGIN INPUTS
def original := "1. Вселенные собственником в принадлежащее ему жилище члены его семьи вправе наравне с ним пользоваться жилищем, если при их вселении не было оговорено иное. Они вправе вселять в предоставленное им собственником жилище своих несовершеннолетних детей. Вселение других членов семьи допускается только с согласия собственника."
def second := "1. Вселенные собственником в принадлежащее ему жилище члены его семьи вправе наравне с ним илищем, если при их вселении не было оговорено иное. Они вправе вселять в предоставленное им собственником жилище своих несовершеннолетних детей. Вселение других членов семьи допользоваться жпускается только с согласия собственника."
def remaining := ["В случае прекращения семейных отношений с собственником бывшие члены семьи могут пользоваться жилищем на правах нанимателя без указания срока найма, если иное не предусмотрено письменным соглашением с собственником жилища. При этом бывшие члены семьи обязаны принимать участие в расходах по содержанию жилища и оплату коммунальных услуг.", "2. Члены семьи собственника жилища могут требовать устранения нарушения их прав на пользование жилищем от любых лиц, включая собственника, со стороны которых исходят указанные нарушения.", "3. Совершеннолетние члены (бывшие члены) семьи собственника несут солидарную имущественную ответственность по обязательствам, вытекающим из пользования ими жилым помещением."]
-- END INPUTS

def displaced : String := "пользоваться ж"

theorem geometry : 91 + 14 = 105 ∧ 105 + 177 = 282 ∧ 282 + 41 = 323 ∧
    91 + 177 = 268 ∧ 268 + 14 = 282 := by decide

def evidenceCheck : Bool :=
  original.length == 323 && second.length == 323 && original != second &&
  String.ofList ((original.toList.drop 91).take 14) == displaced &&
  String.ofList ((second.toList.drop 268).take 14) == displaced &&
  exchange 91 105 282 original == second && exchange 91 268 282 second == original

/-- Conclusion only about these two strings. No presumption of legal relevance. -/
def x : List Nat := [49, 46, 32, 1042, 1089, 1077, 1083, 1077, 1085, 1085, 1099, 1077, 32, 1089, 1086, 1073, 1089, 1090, 1074, 1077, 1085, 1085, 1080, 1082, 1086, 1084, 32, 1074, 32, 1087, 1088, 1080, 1085, 1072, 1076, 1083, 1077, 1078, 1072, 1097, 1077, 1077, 32, 1077, 1084, 1091, 32, 1078, 1080, 1083, 1080, 1097, 1077, 32, 1095, 1083, 1077, 1085, 1099, 32, 1077, 1075, 1086, 32, 1089, 1077, 1084, 1100, 1080, 32, 1074, 1087, 1088, 1072, 1074, 1077, 32, 1085, 1072, 1088, 1072, 1074, 1085, 1077, 32, 1089, 32, 1085, 1080, 1084, 32, 1087, 1086, 1083, 1100, 1079, 1086, 1074, 1072, 1090, 1100, 1089, 1103, 32, 1078, 1080, 1083, 1080, 1097, 1077, 1084, 44, 32, 1077, 1089, 1083, 1080, 32, 1087, 1088, 1080, 32, 1080, 1093, 32, 1074, 1089, 1077, 1083, 1077, 1085, 1080, 1080, 32, 1085, 1077, 32, 1073, 1099, 1083, 1086, 32, 1086, 1075, 1086, 1074, 1086, 1088, 1077, 1085, 1086, 32, 1080, 1085, 1086, 1077, 46, 32, 1054, 1085, 1080, 32, 1074, 1087, 1088, 1072, 1074, 1077, 32, 1074, 1089, 1077, 1083, 1103, 1090, 1100, 32, 1074, 32, 1087, 1088, 1077, 1076, 1086, 1089, 1090, 1072, 1074, 1083, 1077, 1085, 1085, 1086, 1077, 32, 1080, 1084, 32, 1089, 1086, 1073, 1089, 1090, 1074, 1077, 1085, 1085, 1080, 1082, 1086, 1084, 32, 1078, 1080, 1083, 1080, 1097, 1077, 32, 1089, 1074, 1086, 1080, 1093, 32, 1085, 1077, 1089, 1086, 1074, 1077, 1088, 1096, 1077, 1085, 1085, 1086, 1083, 1077, 1090, 1085, 1080, 1093, 32, 1076, 1077, 1090, 1077, 1081, 46, 32, 1042, 1089, 1077, 1083, 1077, 1085, 1080, 1077, 32, 1076, 1088, 1091, 1075, 1080, 1093, 32, 1095, 1083, 1077, 1085, 1086, 1074, 32, 1089, 1077, 1084, 1100, 1080, 32, 1076, 1086, 1087, 1091, 1089, 1082, 1072, 1077, 1090, 1089, 1103, 32, 1090, 1086, 1083, 1100, 1082, 1086, 32, 1089, 32, 1089, 1086, 1075, 1083, 1072, 1089, 1080, 1103, 32, 1089, 1086, 1073, 1089, 1090, 1074, 1077, 1085, 1085, 1080, 1082, 1072, 46]
def y : List Nat := [49, 46, 32, 1042, 1089, 1077, 1083, 1077, 1085, 1085, 1099, 1077, 32, 1089, 1086, 1073, 1089, 1090, 1074, 1077, 1085, 1085, 1080, 1082, 1086, 1084, 32, 1074, 32, 1087, 1088, 1080, 1085, 1072, 1076, 1083, 1077, 1078, 1072, 1097, 1077, 1077, 32, 1077, 1084, 1091, 32, 1078, 1080, 1083, 1080, 1097, 1077, 32, 1095, 1083, 1077, 1085, 1099, 32, 1077, 1075, 1086, 32, 1089, 1077, 1084, 1100, 1080, 32, 1074, 1087, 1088, 1072, 1074, 1077, 32, 1085, 1072, 1088, 1072, 1074, 1085, 1077, 32, 1089, 32, 1085, 1080, 1084, 32, 1080, 1083, 1080, 1097, 1077, 1084, 44, 32, 1077, 1089, 1083, 1080, 32, 1087, 1088, 1080, 32, 1080, 1093, 32, 1074, 1089, 1077, 1083, 1077, 1085, 1080, 1080, 32, 1085, 1077, 32, 1073, 1099, 1083, 1086, 32, 1086, 1075, 1086, 1074, 1086, 1088, 1077, 1085, 1086, 32, 1080, 1085, 1086, 1077, 46, 32, 1054, 1085, 1080, 32, 1074, 1087, 1088, 1072, 1074, 1077, 32, 1074, 1089, 1077, 1083, 1103, 1090, 1100, 32, 1074, 32, 1087, 1088, 1077, 1076, 1086, 1089, 1090, 1072, 1074, 1083, 1077, 1085, 1085, 1086, 1077, 32, 1080, 1084, 32, 1089, 1086, 1073, 1089, 1090, 1074, 1077, 1085, 1085, 1080, 1082, 1086, 1084, 32, 1078, 1080, 1083, 1080, 1097, 1077, 32, 1089, 1074, 1086, 1080, 1093, 32, 1085, 1077, 1089, 1086, 1074, 1077, 1088, 1096, 1077, 1085, 1085, 1086, 1083, 1077, 1090, 1085, 1080, 1093, 32, 1076, 1077, 1090, 1077, 1081, 46, 32, 1042, 1089, 1077, 1083, 1077, 1085, 1080, 1077, 32, 1076, 1088, 1091, 1075, 1080, 1093, 32, 1095, 1083, 1077, 1085, 1086, 1074, 32, 1089, 1077, 1084, 1100, 1080, 32, 1076, 1086, 1087, 1086, 1083, 1100, 1079, 1086, 1074, 1072, 1090, 1100, 1089, 1103, 32, 1078, 1087, 1091, 1089, 1082, 1072, 1077, 1090, 1089, 1103, 32, 1090, 1086, 1083, 1100, 1082, 1086, 32, 1089, 32, 1089, 1086, 1075, 1083, 1072, 1089, 1080, 1103, 32, 1089, 1086, 1073, 1089, 1090, 1074, 1077, 1085, 1085, 1080, 1082, 1072, 46]
def moved : List Nat := [1087, 1086, 1083, 1100, 1079, 1086, 1074, 1072, 1090, 1100, 1089, 1103, 32, 1078]

def rotate (s : List Nat) (k : Nat) :=
  s.take 91 ++ ((s.drop k).take (282-k) ++ (s.drop 91).take (k-91)) ++ s.drop 282

theorem exact_difference :
    x.length = 323 ∧ y.length = 323 ∧
    (x.drop 91).take 14 = moved ∧ (y.drop 268).take 14 = moved ∧
    rotate x 105 = y ∧ rotate y 268 = x := by
  exact ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩


/-!
The other results below concern the formal reading, independent of whether the
strings match. Facts are supplied per person, dwelling, counterpart and date.
Establish status separately under art. 21. An "otherwise" clause applies only
to the specified departure. We assume all remaining scope conditions hold.
No closed-world inference is made from a failure to establish a basis.
-/
inductive Status where | member | former | outside deriving DecidableEq, Repr
open KzLaw.Housing22.Status

structure Facts where
  status : Status
  admittedByOwner : Prop
  termsVaryUseOnEntry : Prop
  writtenDepartureOnTenancy : Prop
  adult : Prop
  obligationsFromUse : Prop
  ownerConsents : Prop
  infringementByRespondent : Prop

/-- Article 22(1), first paragraph. -/
def equalUse (f : Facts) := f.status = member ∧ f.admittedByOwner ∧ ¬ f.termsVaryUseOnEntry
inductive Incoming where | ownMinor | otherFamily | unclassified
def childBasis (f : Facts) (who : Incoming) :=
  f.status = member ∧ f.admittedByOwner ∧ who = .ownMinor
/-- "Only with consent" supplies a necessary condition, not a universal permission. -/
def consentGate (f : Facts) (who : Incoming) (admissible : Prop) :=
  f.status = member → f.admittedByOwner → who = .otherFamily → admissible → f.ownerConsents

/-- Article 22(1), second paragraph. The cost duty is recorded independently
under this reading. The scope of "При этом" may require legal interpretation. -/
def openTermTenancy (f : Facts) := f.status = former ∧ ¬ f.writtenDepartureOnTenancy
def costsByStatus (f : Facts) := f.status = former
def costsByTenancy (f : Facts) := openTermTenancy f

/-- Article 22(2) includes the owner among potential respondents. -/
def removalDemand (f : Facts) := f.status = member ∧ f.infringementByRespondent
/-- Article 22(3) concerns obligations arising from use, not every debt. -/
def jointPropertyLiability (f : Facts) :=
  (f.status = member ∨ f.status = former) ∧ f.adult ∧ f.obligationsFromUse

theorem separate_exceptions (f : Facts) (other : Prop) :
    equalUse { f with writtenDepartureOnTenancy := other } = equalUse f ∧
    openTermTenancy { f with termsVaryUseOnEntry := other } = openTermTenancy f := ⟨rfl,rfl⟩

theorem child_own_basis (f : Facts) (m : f.status = member) (h : f.admittedByOwner) :
    childBasis { f with ownerConsents := False } .ownMinor := ⟨m,h,rfl⟩

theorem other_relative (f : Facts) (m : f.status = member) (h : f.admittedByOwner)
    (p : Prop) (law : consentGate f .otherFamily p) (no : ¬ f.ownerConsents) : ¬ p :=
  fun yes => no (law m h rfl yes)

theorem exclusive_bases (f : Facts) : ¬ (equalUse f ∧ openTermTenancy f) := by
  rintro ⟨⟨m,_⟩,⟨e,_⟩⟩
  simp [m] at e

theorem scope_of_costs (f : Facts) [Decidable f.writtenDepartureOnTenancy] :
    (costsByStatus f ∧ ¬ costsByTenancy f) ↔
      (f.status = former ∧ f.writtenDepartureOnTenancy) := by
  constructor
  · exact fun ⟨h,n⟩ => ⟨h,by by_cases e : f.writtenDepartureOnTenancy; exact e; exact False.elim (n ⟨h,e⟩)⟩
  · exact fun ⟨h,n⟩ => ⟨h,fun x => x.2 n⟩

theorem owner_included (f : Facts) (m : f.status = member) (violation : f.infringementByRespondent) :
    removalDemand f := ⟨m,violation⟩

theorem former_member (f : Facts) (m : f.status = former)
    (adu : f.adult) (use : f.obligationsFromUse) : jointPropertyLiability f :=
  ⟨Or.inr m,adu,use⟩

theorem minor_excluded_here (f : Facts) (young : ¬ f.adult) :
    ¬ jointPropertyLiability f := fun h => young h.2.1

def read (path : String) (ids : List Nat) : IO (List String) := do
  let lines := (((← IO.FS.readFile path).replace "\r" "").splitOn "\n").toArray
  return ids.map fun n => (lines[n-1]?.getD "").replace "\\" ""

end KzLaw.Housing22
