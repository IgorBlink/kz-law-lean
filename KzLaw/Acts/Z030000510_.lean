import KzLaw.Acts.Z030000510_.S0

/-! О государственной правовой статистике и специальных учетах (law, 2003-12-22); consolidated text as captured 2026-08-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385953.65/warc/CC-MAIN-20260816062741-20260816092741-00194.warc.gz -/

namespace KzLaw.Acts.Z030000510_
open KzLaw

noncomputable def act : Act := ⟨"Z030000510_", .inForce, [KzLaw.Acts.Z030000510_.«a1», KzLaw.Acts.Z030000510_.«a2», KzLaw.Acts.Z030000510_.«a3», KzLaw.Acts.Z030000510_.«a4», KzLaw.Acts.Z030000510_.«a5», KzLaw.Acts.Z030000510_.«a6», KzLaw.Acts.Z030000510_.«a7», KzLaw.Acts.Z030000510_.«a8», KzLaw.Acts.Z030000510_.«a9», KzLaw.Acts.Z030000510_.«a10», KzLaw.Acts.Z030000510_.«a11», KzLaw.Acts.Z030000510_.«a12», KzLaw.Acts.Z030000510_.«a13», KzLaw.Acts.Z030000510_.«a14», KzLaw.Acts.Z030000510_.«a15», KzLaw.Acts.Z030000510_.«a16», KzLaw.Acts.Z030000510_.«a16-1», KzLaw.Acts.Z030000510_.«a16-2», KzLaw.Acts.Z030000510_.«a16-3», KzLaw.Acts.Z030000510_.«a17»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000510_
