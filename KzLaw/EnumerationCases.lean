import KzLaw.Enumerations
import KzLaw.Acts.Z1800000167.S0

/-! Act 167-VI, article 6(1). The exception list is read against the
selected text only. Each unexpanded predicate includes all its qualifications.
The two editions here differ in one switch, with other assumptions held fixed. -/
namespace KzLaw.EnumerationCases
open KzLaw.Enumeration KzLaw.Exceptions KzLaw.Acts.Z1800000167

theorem positions :
    (Loc.mk «a6» "1" (some 0)).inForce = true ∧
    ((List.range 18).all fun i =>
      (Loc.mk «a6» ("1/" ++ toString (i+1)) (some (i+1))).inForce) = true := by decide +kernel

structure Oil where
  betweenShippers : Bool
  mutualSettlement : Bool
  trunkOilPipeline : Bool
  statutoryQualityBank : Bool
  deriving Repr

def qualifies (o : Oil) : Bool :=
  o.betweenShippers && o.mutualSettlement && o.trunkOilPipeline && o.statutoryQualityBank

structure Transaction where
  currencyTransaction : Bool
  bothResidents : Bool
  domestic : Bool
  firstSeventeen : Fin 17 → Bool
  oil : Oil

def scope (t : Transaction) := t.currencyTransaction && t.bothResidents && t.domestic
def prior (t : Transaction) := (List.finRange 17).any t.firstSeventeen

/-- Positive means only that the prohibition survives THIS list. -/
def applies (added : Bool) (t : Transaction) :=
  scope t && !prior t && !(added && qualifies t.oil)

theorem difference (t : Transaction) :
    applies false t ≠ applies true t ↔
      scope t = true ∧ prior t = false ∧ qualifies t.oil = true := by
  unfold applies
  cases scope t <;> cases prior t <;> cases qualifies t.oil <;> decide

theorem monotone (t : Transaction) (h : applies true t = true) :
    applies false t = true := by
  simp [applies] at *
  exact ⟨h.1.1,h.1.2⟩

theorem other_exception (t : Transaction) (i : Fin 17) (h : t.firstSeventeen i = true)
    (b : Bool) : applies b t = false := by
  have hx : prior t = true := by
    simp only [prior,List.any_eq_true]
    exact ⟨i,by simp,h⟩
  simp [applies,hx]

def sample (s r d b m p q : Bool) (which : Nat) : Transaction :=
  ⟨s,r,d,fun i => i.val + 1 == which,⟨b,m,p,q⟩⟩

theorem witness :
    let t := sample true true true true true true true 0
    applies false t = true ∧ applies true t = false := by decide +kernel

/-- An unchecked review or an incomplete list cannot certify survival
on partial evidence. -/
theorem incomplete (s : Evidence) (xs : List Evidence) :
    (surviving s false xs).pos = false := by
  have h := exception_limit s false xs
  simp at h
  exact h

end KzLaw.EnumerationCases
