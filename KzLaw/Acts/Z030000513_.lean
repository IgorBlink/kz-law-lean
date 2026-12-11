import KzLaw.Acts.Z030000513_.S0

/-! Об обязательном страховании туриста (law, 2003-12-31); consolidated text as captured 2026-07-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951777.60/warc/CC-MAIN-20260716005118-20260716035118-00672.warc.gz -/

namespace KzLaw.Acts.Z030000513_
open KzLaw

noncomputable def act : Act := ⟨"Z030000513_", .inForce, [KzLaw.Acts.Z030000513_.«a1», KzLaw.Acts.Z030000513_.«a2», KzLaw.Acts.Z030000513_.«a3», KzLaw.Acts.Z030000513_.«a4», KzLaw.Acts.Z030000513_.«a5», KzLaw.Acts.Z030000513_.«a6», KzLaw.Acts.Z030000513_.«a7», KzLaw.Acts.Z030000513_.«a7-1», KzLaw.Acts.Z030000513_.«a7-2», KzLaw.Acts.Z030000513_.«a8», KzLaw.Acts.Z030000513_.«a8-1», KzLaw.Acts.Z030000513_.«a9», KzLaw.Acts.Z030000513_.«a10», KzLaw.Acts.Z030000513_.«a11», KzLaw.Acts.Z030000513_.«a12», KzLaw.Acts.Z030000513_.«a13», KzLaw.Acts.Z030000513_.«a14», KzLaw.Acts.Z030000513_.«a15», KzLaw.Acts.Z030000513_.«a16», KzLaw.Acts.Z030000513_.«a17», KzLaw.Acts.Z030000513_.«a18», KzLaw.Acts.Z030000513_.«a19», KzLaw.Acts.Z030000513_.«a20», KzLaw.Acts.Z030000513_.«a20-1», KzLaw.Acts.Z030000513_.«a21», KzLaw.Acts.Z030000513_.«a22», KzLaw.Acts.Z030000513_.«aannex0»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000513_
