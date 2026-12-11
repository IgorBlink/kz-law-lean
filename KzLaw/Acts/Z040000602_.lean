import KzLaw.Acts.Z040000602_.S0

/-! "Об объемах официальных трансфертов общего характера между республиканским и областными бюджетами, бюджетами города республиканского значения, столицы (law, 2004-11-09); consolidated text as captured 2024-09-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2024-38/segments/1725700651836.76/warc/CC-MAIN-20240918032902-20240918062902-00871.warc.gz -/

namespace KzLaw.Acts.Z040000602_
open KzLaw

noncomputable def act : Act := ⟨"Z040000602_", .inForce, [KzLaw.Acts.Z040000602_.«a1», KzLaw.Acts.Z040000602_.«a2», KzLaw.Acts.Z040000602_.«a3», KzLaw.Acts.Z040000602_.«a4»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z040000602_
