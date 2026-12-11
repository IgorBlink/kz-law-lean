import KzLaw.Acts.Z1100000521.S0

/-! Об амнистии в связи с двадцатилетием государственной независимости Республики Казахстан (law, 2011-12-28); consolidated text as captured 2022-01-23:
https://web.archive.org/web/20220123143136/https://adilet.zan.kz/rus/docs/Z1100000521 -/

namespace KzLaw.Acts.Z1100000521
open KzLaw

noncomputable def act : Act := ⟨"Z1100000521", .inForce, [KzLaw.Acts.Z1100000521.«a1», KzLaw.Acts.Z1100000521.«a2», KzLaw.Acts.Z1100000521.«a3», KzLaw.Acts.Z1100000521.«a4», KzLaw.Acts.Z1100000521.«a5», KzLaw.Acts.Z1100000521.«a6», KzLaw.Acts.Z1100000521.«a7», KzLaw.Acts.Z1100000521.«a8», KzLaw.Acts.Z1100000521.«a9», KzLaw.Acts.Z1100000521.«a10»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1100000521
