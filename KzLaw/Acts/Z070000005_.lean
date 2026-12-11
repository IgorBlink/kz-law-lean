import KzLaw.Acts.Z070000005_.S0

/-! Об объемах трансфертов общего характера между республиканским и областными бюджетами, бюджетами города республиканского значения, столицы на 2008-2010 годы (law, 2007-11-27); consolidated text as captured 2025-11-27:
https://web.archive.org/web/20251127193649/https://adilet.zan.kz/rus/docs/Z070000005_ -/

namespace KzLaw.Acts.Z070000005_
open KzLaw

noncomputable def act : Act := ⟨"Z070000005_", .inForce, [KzLaw.Acts.Z070000005_.«a1», KzLaw.Acts.Z070000005_.«a2», KzLaw.Acts.Z070000005_.«a3», KzLaw.Acts.Z070000005_.«a4»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000005_
