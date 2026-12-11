import KzLaw.Acts.Z2500000165.S0

/-! Об особом статусе города Туркестана (law, 2025-03-03); consolidated text as captured 2026-03-10:
https://web.archive.org/web/20260310131630/https://adilet.zan.kz/rus/docs/Z2500000165 -/

namespace KzLaw.Acts.Z2500000165
open KzLaw

noncomputable def act : Act := ⟨"Z2500000165", .inForce, [KzLaw.Acts.Z2500000165.«a1», KzLaw.Acts.Z2500000165.«a2», KzLaw.Acts.Z2500000165.«a3», KzLaw.Acts.Z2500000165.«a4», KzLaw.Acts.Z2500000165.«a5», KzLaw.Acts.Z2500000165.«a6», KzLaw.Acts.Z2500000165.«a7», KzLaw.Acts.Z2500000165.«a8», KzLaw.Acts.Z2500000165.«a9», KzLaw.Acts.Z2500000165.«a10», KzLaw.Acts.Z2500000165.«a11», KzLaw.Acts.Z2500000165.«a12», KzLaw.Acts.Z2500000165.«a13»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2500000165
