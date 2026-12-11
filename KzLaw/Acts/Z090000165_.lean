import KzLaw.Acts.Z090000165_.S0

/-! О поддержке использования возобновляемых источников энергии (law, 2009-07-04); consolidated text as captured 2026-06-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687572356.36/warc/CC-MAIN-20260608042447-20260608072447-00837.warc.gz -/

namespace KzLaw.Acts.Z090000165_
open KzLaw

noncomputable def act : Act := ⟨"Z090000165_", .inForce, [KzLaw.Acts.Z090000165_.«a1», KzLaw.Acts.Z090000165_.«a2», KzLaw.Acts.Z090000165_.«a3», KzLaw.Acts.Z090000165_.«a4», KzLaw.Acts.Z090000165_.«a5», KzLaw.Acts.Z090000165_.«a6», KzLaw.Acts.Z090000165_.«a6-1», KzLaw.Acts.Z090000165_.«a7», KzLaw.Acts.Z090000165_.«a7-1», KzLaw.Acts.Z090000165_.«a8», KzLaw.Acts.Z090000165_.«a8-1», KzLaw.Acts.Z090000165_.«a9», KzLaw.Acts.Z090000165_.«a9-1», KzLaw.Acts.Z090000165_.«a10», KzLaw.Acts.Z090000165_.«a11», KzLaw.Acts.Z090000165_.«a11-1», KzLaw.Acts.Z090000165_.«a12»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z090000165_
