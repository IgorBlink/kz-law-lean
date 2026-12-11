import KzLaw.Acts.Z1600000027.S0

/-! Об амнистии в связи с двадцатипятилетием Независимости Республики Казахстан (law, 2016-12-13); consolidated text as captured 2020-02-19:
https://web.archive.org/web/20200219145736/https://adilet.zan.kz/rus/docs/Z1600000027 -/

namespace KzLaw.Acts.Z1600000027
open KzLaw

noncomputable def act : Act := ⟨"Z1600000027", .inForce, [KzLaw.Acts.Z1600000027.«a1», KzLaw.Acts.Z1600000027.«a2», KzLaw.Acts.Z1600000027.«a3», KzLaw.Acts.Z1600000027.«a4», KzLaw.Acts.Z1600000027.«a5», KzLaw.Acts.Z1600000027.«a6», KzLaw.Acts.Z1600000027.«a7», KzLaw.Acts.Z1600000027.«a8», KzLaw.Acts.Z1600000027.«a9», KzLaw.Acts.Z1600000027.«a10», KzLaw.Acts.Z1600000027.«a11», KzLaw.Acts.Z1600000027.«a12»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000027
