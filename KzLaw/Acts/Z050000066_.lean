import KzLaw.Acts.Z050000066_.S0

/-! О государственном регулировании развития агропромышленного комплекса и сельских территорий (law, 2005-07-08); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699814.51/warc/CC-MAIN-20260908144316-20260908174316-00952.warc.gz -/

namespace KzLaw.Acts.Z050000066_
open KzLaw

noncomputable def act : Act := ⟨"Z050000066_", .inForce, [KzLaw.Acts.Z050000066_.«a1», KzLaw.Acts.Z050000066_.«a2», KzLaw.Acts.Z050000066_.«a3», KzLaw.Acts.Z050000066_.«a4», KzLaw.Acts.Z050000066_.«a5», KzLaw.Acts.Z050000066_.«a6», KzLaw.Acts.Z050000066_.«a7», KzLaw.Acts.Z050000066_.«a8», KzLaw.Acts.Z050000066_.«a9», KzLaw.Acts.Z050000066_.«a10», KzLaw.Acts.Z050000066_.«a10-1», KzLaw.Acts.Z050000066_.«a11», KzLaw.Acts.Z050000066_.«a12», KzLaw.Acts.Z050000066_.«a13», KzLaw.Acts.Z050000066_.«a13-1», KzLaw.Acts.Z050000066_.«a13-2», KzLaw.Acts.Z050000066_.«a14», KzLaw.Acts.Z050000066_.«a14-1», KzLaw.Acts.Z050000066_.«a15», KzLaw.Acts.Z050000066_.«a16», KzLaw.Acts.Z050000066_.«a16-1», KzLaw.Acts.Z050000066_.«a17», KzLaw.Acts.Z050000066_.«a18», KzLaw.Acts.Z050000066_.«a19», KzLaw.Acts.Z050000066_.«a19-1», KzLaw.Acts.Z050000066_.«a19-2», KzLaw.Acts.Z050000066_.«a19-3», KzLaw.Acts.Z050000066_.«a19-4», KzLaw.Acts.Z050000066_.«a20», KzLaw.Acts.Z050000066_.«a20-1», KzLaw.Acts.Z050000066_.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z050000066_
