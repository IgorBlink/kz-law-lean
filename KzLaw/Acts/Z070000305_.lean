import KzLaw.Acts.Z070000305_.S0

/-! О безопасности машин и оборудования (law, 2007-07-21); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699814.51/warc/CC-MAIN-20260908144316-20260908174316-00898.warc.gz -/

namespace KzLaw.Acts.Z070000305_
open KzLaw

noncomputable def act : Act := ⟨"Z070000305_", .inForce, [KzLaw.Acts.Z070000305_.«a1», KzLaw.Acts.Z070000305_.«a2», KzLaw.Acts.Z070000305_.«a3», KzLaw.Acts.Z070000305_.«a4», KzLaw.Acts.Z070000305_.«a5», KzLaw.Acts.Z070000305_.«a6», KzLaw.Acts.Z070000305_.«a7», KzLaw.Acts.Z070000305_.«a8», KzLaw.Acts.Z070000305_.«a9», KzLaw.Acts.Z070000305_.«a10», KzLaw.Acts.Z070000305_.«a11», KzLaw.Acts.Z070000305_.«a12», KzLaw.Acts.Z070000305_.«a13», KzLaw.Acts.Z070000305_.«a14», KzLaw.Acts.Z070000305_.«a15», KzLaw.Acts.Z070000305_.«a16», KzLaw.Acts.Z070000305_.«a17», KzLaw.Acts.Z070000305_.«a18», KzLaw.Acts.Z070000305_.«a19», KzLaw.Acts.Z070000305_.«a20»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000305_
