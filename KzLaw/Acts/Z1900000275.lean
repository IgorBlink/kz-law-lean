import KzLaw.Acts.Z1900000275.S0

/-! Об объемах трансфертов общего характера между республиканским и областными бюджетами, бюджетами городов республиканского значения, столицы на 2020 – 2022 годы (law, 2019-12-04); consolidated text as captured 2025-06-21:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-26/segments/1749709481673.38/warc/CC-MAIN-20250621100227-20250621130227-00717.warc.gz -/

namespace KzLaw.Acts.Z1900000275
open KzLaw

noncomputable def act : Act := ⟨"Z1900000275", .inForce, [KzLaw.Acts.Z1900000275.«a1», KzLaw.Acts.Z1900000275.«a2», KzLaw.Acts.Z1900000275.«a3», KzLaw.Acts.Z1900000275.«a4», KzLaw.Acts.Z1900000275.«aannex1», KzLaw.Acts.Z1900000275.«aannex2», KzLaw.Acts.Z1900000275.«aannex3»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1900000275
