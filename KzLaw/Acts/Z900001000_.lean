import KzLaw.Acts.Z900001000_.S0

/-! Об учреждении поста Президента Казахской ССР и внесении изменений и дополнений в Конституцию (Основной Закон) Казахской ССР (law, ); consolidated text as captured 2026-08-30:
https://web.archive.org/web/20260830104802/https://adilet.zan.kz/rus/docs/Z900001000_ -/

namespace KzLaw.Acts.Z900001000_
open KzLaw

noncomputable def act : Act := ⟨"Z900001000_", .inForce, [KzLaw.Acts.Z900001000_.«abody»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z900001000_
