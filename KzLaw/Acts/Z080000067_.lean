import KzLaw.Acts.Z080000067_.S0

/-! О трансфертном ценообразовании (law, 2008-07-05); consolidated text as captured 2026-04-23:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775806214018.91/warc/CC-MAIN-20260422225539-20260423015539-00923.warc.gz -/

namespace KzLaw.Acts.Z080000067_
open KzLaw

noncomputable def act : Act := ⟨"Z080000067_", .inForce, [KzLaw.Acts.Z080000067_.«a1», KzLaw.Acts.Z080000067_.«a1-1», KzLaw.Acts.Z080000067_.«a2», KzLaw.Acts.Z080000067_.«a3», KzLaw.Acts.Z080000067_.«a4», KzLaw.Acts.Z080000067_.«a5», KzLaw.Acts.Z080000067_.«a5-1», KzLaw.Acts.Z080000067_.«a6», KzLaw.Acts.Z080000067_.«a7», KzLaw.Acts.Z080000067_.«a7-1», KzLaw.Acts.Z080000067_.«a7-2», KzLaw.Acts.Z080000067_.«a7-3», KzLaw.Acts.Z080000067_.«a7-4», KzLaw.Acts.Z080000067_.«a8», KzLaw.Acts.Z080000067_.«a9», KzLaw.Acts.Z080000067_.«a10», KzLaw.Acts.Z080000067_.«a10-1», KzLaw.Acts.Z080000067_.«a10-2», KzLaw.Acts.Z080000067_.«a11», KzLaw.Acts.Z080000067_.«a12», KzLaw.Acts.Z080000067_.«a13», KzLaw.Acts.Z080000067_.«a14», KzLaw.Acts.Z080000067_.«a15», KzLaw.Acts.Z080000067_.«a16», KzLaw.Acts.Z080000067_.«a17», KzLaw.Acts.Z080000067_.«a17-1», KzLaw.Acts.Z080000067_.«a17-2», KzLaw.Acts.Z080000067_.«a18», KzLaw.Acts.Z080000067_.«a19», KzLaw.Acts.Z080000067_.«a20»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z080000067_
