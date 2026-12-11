import KzLaw.Kernel.Basic

/-! Об амнистии в связи с Международным годом семьи (law, ); consolidated text as captured 2022-01-27:
https://web.archive.org/web/20220127071133/https://adilet.zan.kz/rus/docs/Z940005000_ -/

namespace KzLaw.Acts.Z940005000_
open KzLaw

noncomputable def act : Act := ⟨"Z940005000_", .inForce, []⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z940005000_
