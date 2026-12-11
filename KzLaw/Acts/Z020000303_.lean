import KzLaw.Acts.Z020000303_.S0

/-! О пчеловодстве (law, 2002-03-12); consolidated text as captured 2025-12-11:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-51/segments/1764871307631.19/warc/CC-MAIN-20251211171050-20251211201050-00944.warc.gz -/

namespace KzLaw.Acts.Z020000303_
open KzLaw

noncomputable def act : Act := ⟨"Z020000303_", .inForce, [KzLaw.Acts.Z020000303_.«a1», KzLaw.Acts.Z020000303_.«a2», KzLaw.Acts.Z020000303_.«a3», KzLaw.Acts.Z020000303_.«a4», KzLaw.Acts.Z020000303_.«a5», KzLaw.Acts.Z020000303_.«a6», KzLaw.Acts.Z020000303_.«a7», KzLaw.Acts.Z020000303_.«a8», KzLaw.Acts.Z020000303_.«a9», KzLaw.Acts.Z020000303_.«a10», KzLaw.Acts.Z020000303_.«a11», KzLaw.Acts.Z020000303_.«a12», KzLaw.Acts.Z020000303_.«a13», KzLaw.Acts.Z020000303_.«a14», KzLaw.Acts.Z020000303_.«a14-1», KzLaw.Acts.Z020000303_.«a15», KzLaw.Acts.Z020000303_.«a16», KzLaw.Acts.Z020000303_.«a17», KzLaw.Acts.Z020000303_.«a18», KzLaw.Acts.Z020000303_.«a19»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000303_
