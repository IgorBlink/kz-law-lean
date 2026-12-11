import KzLaw.Acts.Z070000223_.S0

/-! О национальных реестрах идентификационных номеров (law, 2007-01-12); consolidated text as captured 2026-06-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687573334.26/warc/CC-MAIN-20260615132716-20260615162716-00352.warc.gz -/

namespace KzLaw.Acts.Z070000223_
open KzLaw

noncomputable def act : Act := ⟨"Z070000223_", .inForce, [KzLaw.Acts.Z070000223_.«a1», KzLaw.Acts.Z070000223_.«a2», KzLaw.Acts.Z070000223_.«a3», KzLaw.Acts.Z070000223_.«a4», KzLaw.Acts.Z070000223_.«a5», KzLaw.Acts.Z070000223_.«a6», KzLaw.Acts.Z070000223_.«a7», KzLaw.Acts.Z070000223_.«a8», KzLaw.Acts.Z070000223_.«a9», KzLaw.Acts.Z070000223_.«a10», KzLaw.Acts.Z070000223_.«a11», KzLaw.Acts.Z070000223_.«a12», KzLaw.Acts.Z070000223_.«a13»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000223_
