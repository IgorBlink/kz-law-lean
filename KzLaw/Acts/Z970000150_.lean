import KzLaw.Acts.Z970000150_.S0

/-! О судебных приставах (law, 1997-07-07); consolidated text as captured 2026-06-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687573381.9/warc/CC-MAIN-20260615163408-20260615193408-00069.warc.gz -/

namespace KzLaw.Acts.Z970000150_
open KzLaw

noncomputable def act : Act := ⟨"Z970000150_", .inForce, [KzLaw.Acts.Z970000150_.«a1», KzLaw.Acts.Z970000150_.«a2», KzLaw.Acts.Z970000150_.«a3», KzLaw.Acts.Z970000150_.«a4», KzLaw.Acts.Z970000150_.«a5», KzLaw.Acts.Z970000150_.«a6», KzLaw.Acts.Z970000150_.«a7», KzLaw.Acts.Z970000150_.«a8», KzLaw.Acts.Z970000150_.«a9», KzLaw.Acts.Z970000150_.«a9-1», KzLaw.Acts.Z970000150_.«a10», KzLaw.Acts.Z970000150_.«a11», KzLaw.Acts.Z970000150_.«a12»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z970000150_
