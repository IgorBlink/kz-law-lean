import KzLaw.Kernel.Basic

/-! О налогах и других обязательных платежах в бюджет (Налоговый кодекс) (code, 2017-12-25); consolidated text as captured 2026-09-10:
https://web.archive.org/web/20260910193541/https://adilet.zan.kz/rus/docs/K1700000120 -/

namespace KzLaw.Acts.K1700000120
open KzLaw

noncomputable def act : Act := ⟨"K1700000120", .repealed, []⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.K1700000120
