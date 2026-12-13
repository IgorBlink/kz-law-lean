import KzLaw.Historical
namespace KzLaw.ClemencyCases
open KzLaw.Clemency KzLaw.Historical KzLaw.Exceptions

set_option maxRecDepth 4096
set_option maxHeartbeats 5200000

def clock (y : Nat) : RefList :=
  if y == 1996 then unserved1996 else if y == 1999 then unserved1999 else unserved2000

theorem omissions : diff unserved1996 rules = [15] ∧ diff unserved1999 rules = [] ∧
    diff unserved2000 rules = [] := by decide +kernel

theorem fifteen (s : Situation) : fromStart unserved1996 r1996_15_0 s = none :=
  unlisted _ _ _ (by decide +kernel)

def demo (months served : Nat) (names : List String) : Situation :=
  ⟨established,fun k => if names.contains k then established else rejected,
   fun _ => rejected,some ⟨months,served⟩⟩

theorem two_fractions :
    evaluate r1996_15_0 (demo 60 10 ["negligent"]) = established ∧
    fromStart unserved1999 r1999_14_0 (demo 60 10 ["negligent"]) =
      some ⟨100,50,3⟩ := by decide +kernel

theorem strict_six :
    evaluate r1996_5_0 (demo 60 54 ["custody"]) = rejected ∧
    evaluate r1996_5_0 (demo 60 55 ["custody"]) = established := by decide +kernel

theorem thirds :
    evaluate r1999_2_0 (demo 59 19 ["minor","custody"]) = rejected ∧
    evaluate r1999_2_0 (demo 59 20 ["minor","custody"]) = established ∧
    evaluate r1999_2_0 (demo 61 50 ["minor","custody"]) = rejected := by decide +kernel

/-- A category can apply without satisfying the separate offence condition. -/
def fourth (m : Nat) : Situation :=
  let s := demo 60 m ["minor","custody"]
  inject s (listed rules 2000 s)

theorem distinct_predicates :
    (fourth 30).facts "listed" = established ∧
    evaluate r2000_1_0 (fourth 30) = rejected ∧
    evaluate r2000_4_0 (fourth 29) = rejected ∧
    evaluate r2000_4_0 (fourth 30) = established := by decide +kernel

theorem alternative_reading (s : Situation)
    (h : s.prior 1 = established) : evaluate r2000_4_0 s ≠ established :=
  earlier_applies _ _ 1 (by decide +kernel) (by rw [h]; decide)

theorem no_default :
    evaluate r2000_4_0 {fourth 30 with prior := fun _ => unknown} = unknown ∧
    evaluate r2000_4_0 {fourth 30 with prior := fun _ => disputed} = disputed :=
  by decide +kernel

theorem projection :
    r2000_25_2.key ≠ r2000_25_3.key ∧ r2000_25_3.key ≠ r2000_26_0.key ∧
    r2000_25_2.key ≠ r2000_26_0.key ∧ evaluate r2000_26_0 (demo 0 0 ["published"]) = established :=
  by decide +kernel

end KzLaw.ClemencyCases
