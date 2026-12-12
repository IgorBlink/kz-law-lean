import KzLaw.CaseSites
import KzLaw.Exceptions
import KzLaw.Acts.K940001000_.S1
import KzLaw.Acts.K2600000000.S0

/-! Article 5(3) of the constitution refers to laws. Here we model the
selected statutory wording, not automatic priority over the constitution.
A transfer by agreement, effects of an already completed transfer, and a
debtor substitution are three independent questions. -/
namespace KzLaw.GateCases
open KzLaw.Exceptions KzLaw.Acts
set_option maxHeartbeats 2000000

def link (entry : Option Occurrence) (act art path : String) (line : Nat) (kind : Kind) : Bool :=
  match entry with
  | some x => x.site.art.act == act && x.site.art.num == art && x.site.path == path &&
       x.line == line && x.kind == kind && x.valid
  | none => false

theorem treaties :
    K2600000000.a5.live "3" = true ∧
    link CaseSites.legalActs "Z1600000480" "6" "2" 205 .both = true ∧
    link CaseSites.agreements "Z050000054_" "20-1" "" 442 .both = true ∧
    link CaseSites.priority "K1500000414" "2" "3" 253 .differ = true ∧
    link CaseSites.direct "K1500000414" "2" "3" 255 .direct = true ∧
    link CaseSites.combined "K1400000235" "1" "4" 73 .combined = true ∧
    link CaseSites.exception "Z020000345_" "3" "2" 118 .selectExcept = true := by decide +kernel

/-- The two sentences are both attached to article 2(3) of the Labour Code.
Selecting the treaty rule and applying it directly need different evidence. -/
theorem labour (scope ratified valid diff law : Evidence) :
    (treaty .selectDirect scope ratified valid diff law).selection =
      (treaty .differ scope ratified valid diff law).selection ∧
    (treaty .selectDirect scope ratified valid diff law).immediate =
      (treaty .direct scope ratified valid diff law).immediate := by
  exact ⟨rfl,rfl⟩

/-- The branch in the children's rights statute expressly qualifies the
choice itself. The comparison holds only for the same assumed inputs. -/
theorem same_input (s r e d n : Evidence) :
    (treaty .selectExcept s r e d n).selection = some established ↔
      (treaty .differ s r e d n).selection = some established ∧ n = rejected := by
  have h : n.flip = established ↔ n = rejected := by
    cases n
    simp [Evidence.flip,established,rejected,and_comm]
  simp [treaty,meet_clear,h]

theorem civil :
    ["1","2","3","4"].all K940001000_.a339.live = true ∧
    K940001000_.a340.status = .inForce ∧ K940001000_.a342.live "1" = true ∧
    ["1","2"].all K940001000_.a345.live = true ∧ K940001000_.a348.live "1" = true ∧
    link CaseSites.transfer "K940001000_" "339" "2" 4445 .either = true ∧
    link CaseSites.notification "K940001000_" "339" "3" 4447 .given = true := by decide +kernel

/-- Scope excludes recourse and requires checking special rules (339.1, 4).
A personal claim (340) is distinct from the importance of the identity of
the creditor (345.2). A statutory or contractual requirement of consent
is supplied only after separate verification, as is any independent bar. -/
def demand (identity statute agreement : Evidence) : Evidence :=
  (identity.either statute).either agreement

def assignment (scope personal bar identity statute agreement consent : Evidence) : Evidence :=
  ((scope.meet personal.flip).meet bar.flip).meet
    ((demand identity statute agreement).flip.either consent)

theorem without_consent (s p b i l c : Evidence) :
    assignment s p b i l c rejected = established ↔
      s = established ∧ p = rejected ∧ b = rejected ∧
      i = rejected ∧ l = rejected ∧ c = rejected := by
  have flip (x : Evidence) : x.flip = established ↔ x = rejected := by
    cases x
    simp [Evidence.flip,established,rejected,and_comm]
  have pair (x y : Evidence) : x.either y = rejected ↔ x = rejected ∧ y = rejected := by
    cases x; cases y
    simp [Evidence.either,rejected,and_assoc,and_left_comm]
  have empty (x : Evidence) : x.either rejected = x := by
    cases x
    simp [Evidence.either,rejected]
  simp only [assignment,meet_clear,empty,flip,demand,pair,and_assoc]

theorem consent_alone (s b i l c : Evidence) :
    assignment s established b i l c established ≠ established := by
  simp only [assignment,ne_eq,meet_clear]
  simp [established,Evidence.flip]

theorem identity_matters :
    assignment established rejected rejected rejected rejected rejected rejected = established ∧
    assignment established rejected rejected established rejected rejected rejected = rejected ∧
    assignment established rejected rejected established rejected rejected established = established ∧
    assignment established rejected rejected unknown rejected rejected rejected = unknown ∧
    assignment established rejected rejected disputed rejected rejected rejected = disputed := by decide

structure After where
  noticeRisk : Evidence
  oldPaymentRecognized : Evidence
  mayWithhold : Evidence
  deriving DecidableEq, BEq

/-- Already completed transfer, evaluated at the time of performance.
Absence of evidence here is a fact about non-presentation of proof, not
mere ignorance of whether there was proof. -/
def afterTransfer (completed notified paidOriginal proof : Evidence) : After :=
  let risk := completed.meet notified.flip
  ⟨risk,risk.meet paidOriginal,completed.meet proof.flip⟩

theorem old_payment (c n p d : Evidence) :
    (afterTransfer c n p d).oldPaymentRecognized = established ↔
      c = established ∧ n = rejected ∧ p = established := by
  have h : n.flip = established ↔ n = rejected := by
    cases n
    simp [Evidence.flip,established,rejected,and_comm]
  simp [afterTransfer,meet_clear,and_assoc,h]

theorem notice_not_proof (c n n' p p' d : Evidence) :
    (afterTransfer c n p d).mayWithhold = (afterTransfer c n' p' d).mayWithhold := rfl

theorem proof_not_notice (c n p d d' : Evidence) :
    (afterTransfer c n p d).noticeRisk = (afterTransfer c n p d').noticeRisk := rfl

theorem independent :
    afterTransfer established established established rejected =
       ⟨rejected,rejected,established⟩ ∧
    afterTransfer established rejected established established =
       ⟨established,established,rejected⟩ := by decide

/-- Only the necessary consent test for a transfer by a debtor (348.1). -/
def substitution (scope creditorConsent : Evidence) := scope.meet creditorConsent

theorem debt (s c : Evidence) : substitution s c = established ↔
    s = established ∧ c = established := meet_clear _ _

end KzLaw.GateCases
