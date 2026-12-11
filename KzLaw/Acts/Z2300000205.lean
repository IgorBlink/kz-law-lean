import KzLaw.Acts.Z2300000205.S0

/-! Об органах военной полиции (law, 2023-03-14); consolidated text as captured 2025-11-26:
https://web.archive.org/web/20251126182813/https://adilet.zan.kz/rus/docs/Z2300000205 -/

namespace KzLaw.Acts.Z2300000205
open KzLaw

noncomputable def act : Act := ⟨"Z2300000205", .inForce, [KzLaw.Acts.Z2300000205.«a1», KzLaw.Acts.Z2300000205.«a2», KzLaw.Acts.Z2300000205.«a3», KzLaw.Acts.Z2300000205.«a4», KzLaw.Acts.Z2300000205.«a5», KzLaw.Acts.Z2300000205.«a6», KzLaw.Acts.Z2300000205.«a7», KzLaw.Acts.Z2300000205.«a8», KzLaw.Acts.Z2300000205.«a9», KzLaw.Acts.Z2300000205.«a10», KzLaw.Acts.Z2300000205.«a11», KzLaw.Acts.Z2300000205.«a12», KzLaw.Acts.Z2300000205.«a13», KzLaw.Acts.Z2300000205.«a14», KzLaw.Acts.Z2300000205.«a15», KzLaw.Acts.Z2300000205.«a16», KzLaw.Acts.Z2300000205.«a17», KzLaw.Acts.Z2300000205.«a18»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2300000205
