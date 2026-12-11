import KzLaw.Acts.Z1000000359.S0

/-! Об объемах трансфертов общего характера между республиканским и областными бюджетами, бюджетами города республиканского значения, столицы на 2011 - 2013 годы (law, 2010-11-30); consolidated text as captured 2020-02-25:
https://web.archive.org/web/20200225211605/https://adilet.zan.kz/rus/docs/Z1000000359 -/

namespace KzLaw.Acts.Z1000000359
open KzLaw

noncomputable def act : Act := ⟨"Z1000000359", .inForce, [KzLaw.Acts.Z1000000359.«a1», KzLaw.Acts.Z1000000359.«a2», KzLaw.Acts.Z1000000359.«a3», KzLaw.Acts.Z1000000359.«a4», KzLaw.Acts.Z1000000359.«aannex0»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1000000359
