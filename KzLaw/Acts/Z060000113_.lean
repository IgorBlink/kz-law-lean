import KzLaw.Acts.Z060000113_.S0

/-! Об амнистии в связи с празднованием Дня независимости Республики Казахстан (law, 2006-01-09); consolidated text as captured 2025-11-26:
https://web.archive.org/web/20251126150414/https://adilet.zan.kz/rus/docs/Z060000113_ -/

namespace KzLaw.Acts.Z060000113_
open KzLaw

noncomputable def act : Act := ⟨"Z060000113_", .inForce, [KzLaw.Acts.Z060000113_.«a1», KzLaw.Acts.Z060000113_.«a2», KzLaw.Acts.Z060000113_.«a3», KzLaw.Acts.Z060000113_.«a4», KzLaw.Acts.Z060000113_.«a5», KzLaw.Acts.Z060000113_.«a6», KzLaw.Acts.Z060000113_.«a7», KzLaw.Acts.Z060000113_.«a8», KzLaw.Acts.Z060000113_.«a9», KzLaw.Acts.Z060000113_.«a10», KzLaw.Acts.Z060000113_.«a11», KzLaw.Acts.Z060000113_.«a12», KzLaw.Acts.Z060000113_.«a13», KzLaw.Acts.Z060000113_.«a14», KzLaw.Acts.Z060000113_.«a15», KzLaw.Acts.Z060000113_.«a16», KzLaw.Acts.Z060000113_.«a17», KzLaw.Acts.Z060000113_.«a18», KzLaw.Acts.Z060000113_.«a19», KzLaw.Acts.Z060000113_.«a20», KzLaw.Acts.Z060000113_.«a21», KzLaw.Acts.Z060000113_.«a22»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z060000113_
