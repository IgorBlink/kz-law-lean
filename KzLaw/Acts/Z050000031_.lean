import KzLaw.Acts.Z050000031_.S0

/-! О противодействии экстремизму (law, 2005-02-18); consolidated text as captured 2026-06-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687864556.88/warc/CC-MAIN-20260617214645-20260618004645-00299.warc.gz -/

namespace KzLaw.Acts.Z050000031_
open KzLaw

noncomputable def act : Act := ⟨"Z050000031_", .inForce, [KzLaw.Acts.Z050000031_.«a1», KzLaw.Acts.Z050000031_.«a2», KzLaw.Acts.Z050000031_.«a3», KzLaw.Acts.Z050000031_.«a4», KzLaw.Acts.Z050000031_.«a5», KzLaw.Acts.Z050000031_.«a6», KzLaw.Acts.Z050000031_.«a7», KzLaw.Acts.Z050000031_.«a8», KzLaw.Acts.Z050000031_.«a9», KzLaw.Acts.Z050000031_.«a9-1», KzLaw.Acts.Z050000031_.«a10», KzLaw.Acts.Z050000031_.«a11», KzLaw.Acts.Z050000031_.«a12», KzLaw.Acts.Z050000031_.«a13», KzLaw.Acts.Z050000031_.«a14», KzLaw.Acts.Z050000031_.«a15», KzLaw.Acts.Z050000031_.«a16»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z050000031_
