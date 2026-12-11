import KzLaw.Acts.Z2500000238.S0

/-! Об объемах трансфертов общего характера между республиканским и областными бюджетами, бюджетами городов республиканского значения, столицы на 2026 – 2028 годы (law, 2025-12-08); consolidated text as captured 2026-01-08:
https://web.archive.org/web/20260108155052/https://adilet.zan.kz/rus/docs/Z2500000238 -/

namespace KzLaw.Acts.Z2500000238
open KzLaw

noncomputable def act : Act := ⟨"Z2500000238", .inForce, [KzLaw.Acts.Z2500000238.«a1», KzLaw.Acts.Z2500000238.«a2», KzLaw.Acts.Z2500000238.«a3», KzLaw.Acts.Z2500000238.«a4», KzLaw.Acts.Z2500000238.«aannex1», KzLaw.Acts.Z2500000238.«aannex2», KzLaw.Acts.Z2500000238.«aannex3», KzLaw.Acts.Z2500000238.«aannex4», KzLaw.Acts.Z2500000238.«aannex5»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2500000238
