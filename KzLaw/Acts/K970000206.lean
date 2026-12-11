import KzLaw.Kernel.Basic

/-! Уголовно-процессуальный кодекс Республики Казахстан (code, 1997-12-13); consolidated text as captured 2023-10-20:
https://web.archive.org/web/20231020175902/https://adilet.zan.kz/rus/docs/K970000206 -/

namespace KzLaw.Acts.K970000206
open KzLaw

noncomputable def act : Act := ⟨"K970000206", .repealed, []⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.K970000206
