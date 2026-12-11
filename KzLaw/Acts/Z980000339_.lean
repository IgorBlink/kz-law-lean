import KzLaw.Acts.Z980000339_.S0

/-! О государственном контроле за оборотом отдельных видов оружия (law, 1998-12-30); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699814.51/warc/CC-MAIN-20260908144316-20260908174316-00193.warc.gz -/

namespace KzLaw.Acts.Z980000339_
open KzLaw

noncomputable def act : Act := ⟨"Z980000339_", .inForce, [KzLaw.Acts.Z980000339_.«a1», KzLaw.Acts.Z980000339_.«a2», KzLaw.Acts.Z980000339_.«a2-1», KzLaw.Acts.Z980000339_.«a3», KzLaw.Acts.Z980000339_.«a4», KzLaw.Acts.Z980000339_.«a5», KzLaw.Acts.Z980000339_.«a6», KzLaw.Acts.Z980000339_.«a7», KzLaw.Acts.Z980000339_.«a7-1», KzLaw.Acts.Z980000339_.«a7-2», KzLaw.Acts.Z980000339_.«a7-3», KzLaw.Acts.Z980000339_.«a7-4», KzLaw.Acts.Z980000339_.«a8», KzLaw.Acts.Z980000339_.«a9», KzLaw.Acts.Z980000339_.«a10», KzLaw.Acts.Z980000339_.«a11», KzLaw.Acts.Z980000339_.«a12», KzLaw.Acts.Z980000339_.«a13», KzLaw.Acts.Z980000339_.«a14», KzLaw.Acts.Z980000339_.«a15», KzLaw.Acts.Z980000339_.«a16», KzLaw.Acts.Z980000339_.«a17», KzLaw.Acts.Z980000339_.«a18», KzLaw.Acts.Z980000339_.«a19», KzLaw.Acts.Z980000339_.«a20», KzLaw.Acts.Z980000339_.«a21», KzLaw.Acts.Z980000339_.«a22», KzLaw.Acts.Z980000339_.«a23», KzLaw.Acts.Z980000339_.«a24», KzLaw.Acts.Z980000339_.«a25», KzLaw.Acts.Z980000339_.«a26», KzLaw.Acts.Z980000339_.«a27», KzLaw.Acts.Z980000339_.«a28», KzLaw.Acts.Z980000339_.«a29», KzLaw.Acts.Z980000339_.«a30», KzLaw.Acts.Z980000339_.«a30-1», KzLaw.Acts.Z980000339_.«a31», KzLaw.Acts.Z980000339_.«a32», KzLaw.Acts.Z980000339_.«a33»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000339_
