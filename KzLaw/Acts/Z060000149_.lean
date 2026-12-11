import KzLaw.Acts.Z060000149_.S0

/-! Об амнистии в связи с легализацией незаконных трудовых иммигрантов (law, 2006-07-04); consolidated text as captured 2025-11-29:
https://web.archive.org/web/20251129092256/https://adilet.zan.kz/rus/docs/Z060000149_ -/

namespace KzLaw.Acts.Z060000149_
open KzLaw

noncomputable def act : Act := ⟨"Z060000149_", .inForce, [KzLaw.Acts.Z060000149_.«a1», KzLaw.Acts.Z060000149_.«a2», KzLaw.Acts.Z060000149_.«a3», KzLaw.Acts.Z060000149_.«a4», KzLaw.Acts.Z060000149_.«a5»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z060000149_
