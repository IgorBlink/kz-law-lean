import KzLaw.Acts.Z010000268_.S0

/-! Об эмблеме и отличительном знаке медицинской службы Вооруженных Сил Республики Казахстан (law, 2001-12-14); consolidated text as captured 2019-04-15:
https://web.archive.org/web/20190415224452/https://adilet.zan.kz/rus/docs/Z010000268_ -/

namespace KzLaw.Acts.Z010000268_
open KzLaw

noncomputable def act : Act := ⟨"Z010000268_", .inForce, [KzLaw.Acts.Z010000268_.«a1», KzLaw.Acts.Z010000268_.«a2»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000268_
