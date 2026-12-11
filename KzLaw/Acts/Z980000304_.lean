import KzLaw.Acts.Z980000304_.S0

/-! Об аудиторской деятельности (law, 1998-11-20); consolidated text as captured 2026-07-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951950.16/warc/CC-MAIN-20260717225202-20260718015202-00155.warc.gz -/

namespace KzLaw.Acts.Z980000304_
open KzLaw

noncomputable def act : Act := ⟨"Z980000304_", .inForce, [KzLaw.Acts.Z980000304_.«a1», KzLaw.Acts.Z980000304_.«a2», KzLaw.Acts.Z980000304_.«a3», KzLaw.Acts.Z980000304_.«a3-1», KzLaw.Acts.Z980000304_.«a4», KzLaw.Acts.Z980000304_.«a5», KzLaw.Acts.Z980000304_.«a6», KzLaw.Acts.Z980000304_.«a7», KzLaw.Acts.Z980000304_.«a7-1», KzLaw.Acts.Z980000304_.«a8», KzLaw.Acts.Z980000304_.«a9», KzLaw.Acts.Z980000304_.«a10», KzLaw.Acts.Z980000304_.«a11», KzLaw.Acts.Z980000304_.«a12», KzLaw.Acts.Z980000304_.«a13», KzLaw.Acts.Z980000304_.«a13-1», KzLaw.Acts.Z980000304_.«a13-2», KzLaw.Acts.Z980000304_.«a14», KzLaw.Acts.Z980000304_.«a15», KzLaw.Acts.Z980000304_.«a16», KzLaw.Acts.Z980000304_.«a17», KzLaw.Acts.Z980000304_.«a18», KzLaw.Acts.Z980000304_.«a18-1», KzLaw.Acts.Z980000304_.«a18-2», KzLaw.Acts.Z980000304_.«a18-3», KzLaw.Acts.Z980000304_.«a19», KzLaw.Acts.Z980000304_.«a20», KzLaw.Acts.Z980000304_.«a21», KzLaw.Acts.Z980000304_.«a22», KzLaw.Acts.Z980000304_.«a23», KzLaw.Acts.Z980000304_.«a24», KzLaw.Acts.Z980000304_.«a25», KzLaw.Acts.Z980000304_.«a26», KzLaw.Acts.Z980000304_.«a27», KzLaw.Acts.Z980000304_.«a28», KzLaw.Acts.Z980000304_.«a29», KzLaw.Acts.Z980000304_.«a30»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000304_
