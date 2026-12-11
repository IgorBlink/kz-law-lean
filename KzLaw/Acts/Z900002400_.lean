import KzLaw.Acts.Z900002400_.S0

/-! О защите чести и достоинства Президента Казахской ССР (law, 1990-05-23); consolidated text as captured 2019-12-30:
https://web.archive.org/web/20191230094333/https://adilet.zan.kz/rus/docs/Z900002400_ -/

namespace KzLaw.Acts.Z900002400_
open KzLaw

noncomputable def act : Act := ⟨"Z900002400_", .inForce, [KzLaw.Acts.Z900002400_.«abody»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z900002400_
