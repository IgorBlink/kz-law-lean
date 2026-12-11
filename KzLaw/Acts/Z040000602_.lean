import KzLaw.Acts.Z040000602_.S0

/-! "Об объемах официальных трансфертов общего характера между республиканским и областными бюджетами, бюджетами города республиканского значения, столицы (law, 2004-11-09); consolidated text as captured 2024-09-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2024-38/segments/1725700651836.76/warc/CC-MAIN-20240918032902-20240918062902-00871.warc.gz -/

namespace KzLaw.Acts.Z040000602_
open KzLaw

noncomputable def act : Act := ⟨"Z040000602_", .inForce, [KzLaw.Acts.Z040000602_.«a1», KzLaw.Acts.Z040000602_.«a2», KzLaw.Acts.Z040000602_.«a3», KzLaw.Acts.Z040000602_.«a4», KzLaw.Acts.Z040000602_.«aannex1», KzLaw.Acts.Z040000602_.«aannex2», KzLaw.Acts.Z040000602_.«aannex3», KzLaw.Acts.Z040000602_.«aannex4», KzLaw.Acts.Z040000602_.«aannex5», KzLaw.Acts.Z040000602_.«aannex6», KzLaw.Acts.Z040000602_.«aannex7», KzLaw.Acts.Z040000602_.«aannex8», KzLaw.Acts.Z040000602_.«aannex9», KzLaw.Acts.Z040000602_.«aannex10», KzLaw.Acts.Z040000602_.«aannex11», KzLaw.Acts.Z040000602_.«aannex12», KzLaw.Acts.Z040000602_.«aannex13», KzLaw.Acts.Z040000602_.«aannex14», KzLaw.Acts.Z040000602_.«aannex15», KzLaw.Acts.Z040000602_.«aannex16», KzLaw.Acts.Z040000602_.«aannex17», KzLaw.Acts.Z040000602_.«aannex18», KzLaw.Acts.Z040000602_.«aannex19», KzLaw.Acts.Z040000602_.«aannex20», KzLaw.Acts.Z040000602_.«aannex21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z040000602_
