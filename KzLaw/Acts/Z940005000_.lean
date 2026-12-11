import KzLaw.Acts.Z940005000_.S0

/-! Об амнистии в связи с Международным годом семьи (law, ); consolidated text as captured 2022-01-27:
https://web.archive.org/web/20220127071133/https://adilet.zan.kz/rus/docs/Z940005000_ -/

namespace KzLaw.Acts.Z940005000_
open KzLaw

noncomputable def act : Act := ⟨"Z940005000_", .inForce, [KzLaw.Acts.Z940005000_.«a1», KzLaw.Acts.Z940005000_.«a2», KzLaw.Acts.Z940005000_.«a3», KzLaw.Acts.Z940005000_.«a4», KzLaw.Acts.Z940005000_.«a5», KzLaw.Acts.Z940005000_.«a6», KzLaw.Acts.Z940005000_.«a7», KzLaw.Acts.Z940005000_.«a8», KzLaw.Acts.Z940005000_.«a9», KzLaw.Acts.Z940005000_.«a10», KzLaw.Acts.Z940005000_.«a11», KzLaw.Acts.Z940005000_.«a12», KzLaw.Acts.Z940005000_.«a13», KzLaw.Acts.Z940005000_.«a14», KzLaw.Acts.Z940005000_.«a15»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z940005000_
