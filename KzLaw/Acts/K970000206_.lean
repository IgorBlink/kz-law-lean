import KzLaw.Kernel.Basic

/-! Уголовно-процессуальный кодекс Республики Казахстан (code, 1997-12-13); consolidated text as captured 2021-12-05:
https://web.archive.org/web/20211205101225/https://adilet.zan.kz/rus/docs/K970000206_ -/

namespace KzLaw.Acts.K970000206_
open KzLaw

noncomputable def act : Act := ⟨"K970000206_", .repealed, []⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.K970000206_
