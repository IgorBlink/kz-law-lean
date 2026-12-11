import KzLaw.Acts.Z060000157_.S0

/-! Об амнистии в связи с легализацией имущества (law, 2006-07-05); consolidated text as captured 2025-11-26:
https://web.archive.org/web/20251126234056/https://adilet.zan.kz/rus/docs/Z060000157_ -/

namespace KzLaw.Acts.Z060000157_
open KzLaw

noncomputable def act : Act := ⟨"Z060000157_", .inForce, [KzLaw.Acts.Z060000157_.«a1», KzLaw.Acts.Z060000157_.«a2», KzLaw.Acts.Z060000157_.«a3», KzLaw.Acts.Z060000157_.«a4», KzLaw.Acts.Z060000157_.«a5», KzLaw.Acts.Z060000157_.«a6», KzLaw.Acts.Z060000157_.«a7», KzLaw.Acts.Z060000157_.«a8», KzLaw.Acts.Z060000157_.«a9», KzLaw.Acts.Z060000157_.«a10», KzLaw.Acts.Z060000157_.«a11», KzLaw.Acts.Z060000157_.«a12», KzLaw.Acts.Z060000157_.«a13», KzLaw.Acts.Z060000157_.«a14», KzLaw.Acts.Z060000157_.«a14-1», KzLaw.Acts.Z060000157_.«a15», KzLaw.Acts.Z060000157_.«a16», KzLaw.Acts.Z060000157_.«aannex1», KzLaw.Acts.Z060000157_.«aannex2», KzLaw.Acts.Z060000157_.«aannex3»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z060000157_
