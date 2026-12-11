import KzLaw.Acts.Z000000110_.S0

/-! О жилищных строительных сбережениях в Республике Казахстан (law, 2000-12-07); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951895.57/warc/CC-MAIN-20260717072942-20260717102942-00475.warc.gz -/

namespace KzLaw.Acts.Z000000110_
open KzLaw

noncomputable def act : Act := ⟨"Z000000110_", .inForce, [KzLaw.Acts.Z000000110_.«a1», KzLaw.Acts.Z000000110_.«a2», KzLaw.Acts.Z000000110_.«a3», KzLaw.Acts.Z000000110_.«a4», KzLaw.Acts.Z000000110_.«a5», KzLaw.Acts.Z000000110_.«a6», KzLaw.Acts.Z000000110_.«a7», KzLaw.Acts.Z000000110_.«a8», KzLaw.Acts.Z000000110_.«a9», KzLaw.Acts.Z000000110_.«a10», KzLaw.Acts.Z000000110_.«a11», KzLaw.Acts.Z000000110_.«a12», KzLaw.Acts.Z000000110_.«a12-1», KzLaw.Acts.Z000000110_.«a13»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z000000110_
