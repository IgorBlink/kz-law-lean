import KzLaw.Acts.Z090000223_.S0

/-! О государственных гарантиях равных прав и равных возможностей мужчин и женщин (law, 2009-12-08); consolidated text as captured 2025-10-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-43/segments/1759648663100.57/warc/CC-MAIN-20251016052200-20251016082200-00722.warc.gz -/

namespace KzLaw.Acts.Z090000223_
open KzLaw

noncomputable def act : Act := ⟨"Z090000223_", .inForce, [KzLaw.Acts.Z090000223_.«a1», KzLaw.Acts.Z090000223_.«a2», KzLaw.Acts.Z090000223_.«a3», KzLaw.Acts.Z090000223_.«a4», KzLaw.Acts.Z090000223_.«a5», KzLaw.Acts.Z090000223_.«a6», KzLaw.Acts.Z090000223_.«a7», KzLaw.Acts.Z090000223_.«a8», KzLaw.Acts.Z090000223_.«a9», KzLaw.Acts.Z090000223_.«a10», KzLaw.Acts.Z090000223_.«a11», KzLaw.Acts.Z090000223_.«a12», KzLaw.Acts.Z090000223_.«a13», KzLaw.Acts.Z090000223_.«a14», KzLaw.Acts.Z090000223_.«a15»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z090000223_
