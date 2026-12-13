import KzLaw.Triggers
import KzLaw.GroupReview

namespace KzLaw.TriggerCases
open KzLaw.Trigger KzLaw.Exceptions KzLaw.Triggers
open KzLaw.Acts.K1500000414

inductive Route where
  | ordinary | secondment | downtime | workplace | rename
  deriving DecidableEq, Repr

def record : Route → Entry
  | .ordinary => T5.b2[38]
  | .secondment => T5.b2[40]
  | .downtime => T5.b2[42]
  | .workplace => T5.b3[0]
  | .rename => T5.b3[2]

def routes := [Route.ordinary,.secondment,.downtime,.workplace,.rename]

theorem locations :
    (routes.map fun r => let e := record r; (e.act,e.article,e.path,e.line)) =
      [("K1500000414","38","2",1223),("K1500000414","40","4",1255),
       ("K1500000414","42","1",1279),("K1500000414","45","1",1305),("K1500000414","45","2",1307)] ∧
    (routes.map fun r => let e := record r; (e.kind,e.sign,e.form)) =
      [(.consent,.positive,.plain),(.consent,.positive,.written),(.consent,.optional,.plain),
       (.consent,.dispensed,.plain),(.consent,.optional,.plain)] ∧
    (Loc.mk «a38» "3" (some 6)).inForce = true ∧
    (Loc.mk «a42» "2" (some 1)).inForce = true := by decide +kernel

def consentReading : Route → Reading
  | .ordinary | .secondment => .present
  | .downtime | .workplace | .rename => .waived

/-- The reader selects one branch, supplies its scope and all remaining
facts, and confirms its source and legal interpretation. For a transfer,
health means no relevant medical contraindication. For a workplace change,
the separate condition covers preservation of terms and pay. -/
structure Situation where
  scope : Exceptions.Evidence
  consent : Exceptions.Evidence
  written : Exceptions.Evidence
  health : Exceptions.Evidence
  terms : Exceptions.Evidence

def basis (r : Route) (s : Situation) : Exceptions.Evidence :=
  match r with
  | .ordinary | .downtime => s.scope.meet s.health
  | .secondment => s.scope
  | .workplace | .rename => s.scope.meet s.terms

def test (r : Route) (confirmed : Bool) (s : Situation) : Option Exceptions.Evidence :=
  if confirmed then
    some (assess (consentReading r) (basis r s)
      (qualified (record r).form ⟨.consent,s.consent,s.written,unknown⟩))
  else none

theorem from_entry (r : Route) (confirmed : Bool) (s : Situation) :
    test r confirmed s =
    evaluate (record r) (record r).key (if confirmed then some (consentReading r) else none)
      (basis r s) ⟨.consent,s.consent,s.written,unknown⟩ := by
  cases r <;> cases confirmed <;> rfl

theorem ordinary (s : Situation) :
    test .ordinary true s = some established ↔
      s.scope = established ∧ s.health = established ∧ s.consent = established := by
  change some ((s.scope.meet s.health).meet s.consent) = some established ↔ _
  simp [meet_clear,and_assoc]

theorem secondment (s : Situation) :
    test .secondment true s = some established ↔
      s.scope = established ∧ s.consent = established ∧ s.written = established := by
  change some (s.scope.meet (s.consent.meet s.written)) = some established ↔ _
  simp [meet_clear]

theorem downtime (s : Situation) (c : Exceptions.Evidence) :
    test .downtime true {s with consent := c} = some (s.scope.meet s.health) := rfl

theorem change (s : Situation) :
    test .workplace true s = some (s.scope.meet s.terms) ∧
    test .rename true s = some (s.scope.meet s.terms) := ⟨rfl,rfl⟩

theorem no_inference (r : Route) (s : Situation) : test r false s = none := rfl

theorem different_requirements :
    let s : Situation := ⟨established,rejected,unknown,established,unknown⟩
    test .ordinary true s = some rejected ∧ test .downtime true s = some established ∧
    test .workplace true s = some unknown := by decide +kernel

end KzLaw.TriggerCases
