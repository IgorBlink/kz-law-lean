import KzLaw.Acts.Z2600000298.S0

/-! О Қазақстан Халық Кеңесі (constitutional-law, 2026-06-05); consolidated text as captured 2026-09-03:
https://web.archive.org/web/20260903074358/https://adilet.zan.kz/rus/docs/Z2600000298 -/

namespace KzLaw.Acts.Z2600000298
open KzLaw

noncomputable def act : Act := ⟨"Z2600000298", .inForce, [KzLaw.Acts.Z2600000298.«a1», KzLaw.Acts.Z2600000298.«a2», KzLaw.Acts.Z2600000298.«a3», KzLaw.Acts.Z2600000298.«a4», KzLaw.Acts.Z2600000298.«a5», KzLaw.Acts.Z2600000298.«a6», KzLaw.Acts.Z2600000298.«a7», KzLaw.Acts.Z2600000298.«a8», KzLaw.Acts.Z2600000298.«a9», KzLaw.Acts.Z2600000298.«a10», KzLaw.Acts.Z2600000298.«a11», KzLaw.Acts.Z2600000298.«a12», KzLaw.Acts.Z2600000298.«a13», KzLaw.Acts.Z2600000298.«a14», KzLaw.Acts.Z2600000298.«a15», KzLaw.Acts.Z2600000298.«a16», KzLaw.Acts.Z2600000298.«a17», KzLaw.Acts.Z2600000298.«a18», KzLaw.Acts.Z2600000298.«a19», KzLaw.Acts.Z2600000298.«a20», KzLaw.Acts.Z2600000298.«a21», KzLaw.Acts.Z2600000298.«a22», KzLaw.Acts.Z2600000298.«a23»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2600000298
