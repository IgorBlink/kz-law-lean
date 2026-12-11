import KzLaw.Kernel.Basic

/-! Уголовно-исполнительный кодекс Республики Казахстан (code, 1997-12-13); consolidated text as captured 2022-05-23:
https://web.archive.org/web/20220523120132/https://adilet.zan.kz/rus/docs/K970000208 -/

namespace KzLaw.Acts.K970000208
open KzLaw

noncomputable def act : Act := ⟨"K970000208", .repealed, []⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.K970000208
