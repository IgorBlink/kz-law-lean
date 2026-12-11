import KzLaw.Acts.Z1300000149.S0

/-! Об объемах трансфертов общего характера между республиканским и областными бюджетами, бюджетами города республиканского значения, столицы на 2014-2016 годы (law, 2013-12-03); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699802.46/warc/CC-MAIN-20260908114048-20260908144048-00205.warc.gz -/

namespace KzLaw.Acts.Z1300000149
open KzLaw

noncomputable def act : Act := ⟨"Z1300000149", .inForce, [KzLaw.Acts.Z1300000149.«a1», KzLaw.Acts.Z1300000149.«a2», KzLaw.Acts.Z1300000149.«a3», KzLaw.Acts.Z1300000149.«a4»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1300000149
