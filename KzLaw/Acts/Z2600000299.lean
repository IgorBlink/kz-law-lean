import KzLaw.Acts.Z2600000299.S0

/-! О статусе столицы Республики Казахстан (constitutional-law, 2026-06-05); consolidated text as captured 2026-07-31:
https://web.archive.org/web/20260731224406/https://adilet.zan.kz/rus/docs/Z2600000299 -/

namespace KzLaw.Acts.Z2600000299
open KzLaw

noncomputable def act : Act := ⟨"Z2600000299", .inForce, [KzLaw.Acts.Z2600000299.«a1», KzLaw.Acts.Z2600000299.«a2», KzLaw.Acts.Z2600000299.«a3», KzLaw.Acts.Z2600000299.«a4», KzLaw.Acts.Z2600000299.«a5», KzLaw.Acts.Z2600000299.«a6», KzLaw.Acts.Z2600000299.«a7», KzLaw.Acts.Z2600000299.«a8», KzLaw.Acts.Z2600000299.«a9», KzLaw.Acts.Z2600000299.«a10», KzLaw.Acts.Z2600000299.«a11», KzLaw.Acts.Z2600000299.«a12», KzLaw.Acts.Z2600000299.«a13», KzLaw.Acts.Z2600000299.«a14», KzLaw.Acts.Z2600000299.«a15», KzLaw.Acts.Z2600000299.«a16», KzLaw.Acts.Z2600000299.«a17», KzLaw.Acts.Z2600000299.«a18»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2600000299
