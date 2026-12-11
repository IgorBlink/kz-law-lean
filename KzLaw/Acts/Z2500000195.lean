import KzLaw.Acts.Z2500000195.S0

/-! Об амнистии в связи с тридцатилетием Конституции Республики Казахстан (law, 2025-06-23); consolidated text as captured 2025-12-30:
https://web.archive.org/web/20251230204737/https://adilet.zan.kz/rus/docs/Z2500000195 -/

namespace KzLaw.Acts.Z2500000195
open KzLaw

noncomputable def act : Act := ⟨"Z2500000195", .inForce, [KzLaw.Acts.Z2500000195.«a1», KzLaw.Acts.Z2500000195.«a2», KzLaw.Acts.Z2500000195.«a3», KzLaw.Acts.Z2500000195.«a4», KzLaw.Acts.Z2500000195.«a5», KzLaw.Acts.Z2500000195.«a6», KzLaw.Acts.Z2500000195.«a7», KzLaw.Acts.Z2500000195.«a8»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2500000195
