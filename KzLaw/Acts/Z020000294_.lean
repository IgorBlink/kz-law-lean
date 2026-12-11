import KzLaw.Kernel.Basic

/-! Об амнистии в связи с десятилетием независимости Республики Казахстан (law, 2002-02-19); consolidated text as captured 2019-10-29:
https://web.archive.org/web/20191029001633/https://adilet.zan.kz/rus/docs/Z020000294_ -/

namespace KzLaw.Acts.Z020000294_
open KzLaw

noncomputable def act : Act := ⟨"Z020000294_", .inForce, []⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000294_
