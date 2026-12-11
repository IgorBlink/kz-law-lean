import KzLaw.Acts.Z030000391_.S0

/-! О военном положении (law, 2003-03-05); consolidated text as captured 2026-08-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091674763.85/warc/CC-MAIN-20260817221418-20260818011418-00716.warc.gz -/

namespace KzLaw.Acts.Z030000391_
open KzLaw

noncomputable def act : Act := ⟨"Z030000391_", .inForce, [KzLaw.Acts.Z030000391_.«a1», KzLaw.Acts.Z030000391_.«a2», KzLaw.Acts.Z030000391_.«a3», KzLaw.Acts.Z030000391_.«a4», KzLaw.Acts.Z030000391_.«a5», KzLaw.Acts.Z030000391_.«a6», KzLaw.Acts.Z030000391_.«a7», KzLaw.Acts.Z030000391_.«a8», KzLaw.Acts.Z030000391_.«a9», KzLaw.Acts.Z030000391_.«a10», KzLaw.Acts.Z030000391_.«a10-1», KzLaw.Acts.Z030000391_.«a11», KzLaw.Acts.Z030000391_.«a12», KzLaw.Acts.Z030000391_.«a13», KzLaw.Acts.Z030000391_.«a14», KzLaw.Acts.Z030000391_.«a15», KzLaw.Acts.Z030000391_.«a16», KzLaw.Acts.Z030000391_.«a17»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000391_
