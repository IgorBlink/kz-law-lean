import KzLaw.Acts.Z980000326_.S0

/-! О Национальном архивном фонде и архивах (law, 1998-12-22); consolidated text as captured 2026-07-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951950.16/warc/CC-MAIN-20260717225202-20260718015202-00524.warc.gz -/

namespace KzLaw.Acts.Z980000326_
open KzLaw

noncomputable def act : Act := ⟨"Z980000326_", .inForce, [KzLaw.Acts.Z980000326_.«a1», KzLaw.Acts.Z980000326_.«a1-1», KzLaw.Acts.Z980000326_.«a2», KzLaw.Acts.Z980000326_.«a3», KzLaw.Acts.Z980000326_.«a4», KzLaw.Acts.Z980000326_.«a5», KzLaw.Acts.Z980000326_.«a6», KzLaw.Acts.Z980000326_.«a7», KzLaw.Acts.Z980000326_.«a8», KzLaw.Acts.Z980000326_.«a9», KzLaw.Acts.Z980000326_.«a10», KzLaw.Acts.Z980000326_.«a11», KzLaw.Acts.Z980000326_.«a12», KzLaw.Acts.Z980000326_.«a13», KzLaw.Acts.Z980000326_.«a13-1», KzLaw.Acts.Z980000326_.«a14», KzLaw.Acts.Z980000326_.«a15», KzLaw.Acts.Z980000326_.«a15-1», KzLaw.Acts.Z980000326_.«a16», KzLaw.Acts.Z980000326_.«a16-1», KzLaw.Acts.Z980000326_.«a17», KzLaw.Acts.Z980000326_.«a18», KzLaw.Acts.Z980000326_.«a18-1», KzLaw.Acts.Z980000326_.«a19», KzLaw.Acts.Z980000326_.«a20», KzLaw.Acts.Z980000326_.«a21», KzLaw.Acts.Z980000326_.«a22», KzLaw.Acts.Z980000326_.«a23», KzLaw.Acts.Z980000326_.«a24», KzLaw.Acts.Z980000326_.«a25», KzLaw.Acts.Z980000326_.«a26», KzLaw.Acts.Z980000326_.«a27»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000326_
