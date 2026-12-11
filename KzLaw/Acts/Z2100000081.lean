import KzLaw.Acts.Z2100000081.S0

/-! Об амнистии в связи с тридцатилетием Независимости Республики Казахстан (law, 2021-12-07); consolidated text as captured 2024-05-07:
https://web.archive.org/web/20240507014233/https://adilet.zan.kz/rus/docs/Z2100000081 -/

namespace KzLaw.Acts.Z2100000081
open KzLaw

noncomputable def act : Act := ⟨"Z2100000081", .inForce, [KzLaw.Acts.Z2100000081.«a1», KzLaw.Acts.Z2100000081.«a2», KzLaw.Acts.Z2100000081.«a3», KzLaw.Acts.Z2100000081.«a4», KzLaw.Acts.Z2100000081.«a5», KzLaw.Acts.Z2100000081.«a6», KzLaw.Acts.Z2100000081.«a7», KzLaw.Acts.Z2100000081.«a8»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2100000081
