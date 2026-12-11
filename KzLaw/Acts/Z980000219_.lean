import KzLaw.Acts.Z980000219_.S0

/-! О радиационной безопасности населения (law, 1998-04-23); consolidated text as captured 2025-09-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-38/segments/1757047532829.3/warc/CC-MAIN-20250907005711-20250907035711-00865.warc.gz -/

namespace KzLaw.Acts.Z980000219_
open KzLaw

noncomputable def act : Act := ⟨"Z980000219_", .inForce, [KzLaw.Acts.Z980000219_.«a1», KzLaw.Acts.Z980000219_.«a2», KzLaw.Acts.Z980000219_.«a3», KzLaw.Acts.Z980000219_.«a4», KzLaw.Acts.Z980000219_.«a5», KzLaw.Acts.Z980000219_.«a6», KzLaw.Acts.Z980000219_.«a7», KzLaw.Acts.Z980000219_.«a8», KzLaw.Acts.Z980000219_.«a9», KzLaw.Acts.Z980000219_.«a10», KzLaw.Acts.Z980000219_.«a11», KzLaw.Acts.Z980000219_.«a12», KzLaw.Acts.Z980000219_.«a13», KzLaw.Acts.Z980000219_.«a14», KzLaw.Acts.Z980000219_.«a15», KzLaw.Acts.Z980000219_.«a16», KzLaw.Acts.Z980000219_.«a17», KzLaw.Acts.Z980000219_.«a18», KzLaw.Acts.Z980000219_.«a19», KzLaw.Acts.Z980000219_.«a20», KzLaw.Acts.Z980000219_.«a21», KzLaw.Acts.Z980000219_.«a22», KzLaw.Acts.Z980000219_.«a23», KzLaw.Acts.Z980000219_.«a24»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000219_
