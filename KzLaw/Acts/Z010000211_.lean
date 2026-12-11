import KzLaw.Acts.Z010000211_.S0

/-! О туристской деятельности в Республике Казахстан (law, 2001-06-13); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951895.57/warc/CC-MAIN-20260717072942-20260717102942-00867.warc.gz -/

namespace KzLaw.Acts.Z010000211_
open KzLaw

noncomputable def act : Act := ⟨"Z010000211_", .inForce, [KzLaw.Acts.Z010000211_.«a1», KzLaw.Acts.Z010000211_.«a2», KzLaw.Acts.Z010000211_.«a3», KzLaw.Acts.Z010000211_.«a4», KzLaw.Acts.Z010000211_.«a4-1», KzLaw.Acts.Z010000211_.«a5», KzLaw.Acts.Z010000211_.«a6», KzLaw.Acts.Z010000211_.«a7», KzLaw.Acts.Z010000211_.«a7-1», KzLaw.Acts.Z010000211_.«a8», KzLaw.Acts.Z010000211_.«a9», KzLaw.Acts.Z010000211_.«a10», KzLaw.Acts.Z010000211_.«a11», KzLaw.Acts.Z010000211_.«a12», KzLaw.Acts.Z010000211_.«a13», KzLaw.Acts.Z010000211_.«a14», KzLaw.Acts.Z010000211_.«a14-1», KzLaw.Acts.Z010000211_.«a14-2», KzLaw.Acts.Z010000211_.«a14-3», KzLaw.Acts.Z010000211_.«a15», KzLaw.Acts.Z010000211_.«a15-1», KzLaw.Acts.Z010000211_.«a15-2», KzLaw.Acts.Z010000211_.«a15-3», KzLaw.Acts.Z010000211_.«a16», KzLaw.Acts.Z010000211_.«a17», KzLaw.Acts.Z010000211_.«a18», KzLaw.Acts.Z010000211_.«a19», KzLaw.Acts.Z010000211_.«a20», KzLaw.Acts.Z010000211_.«a21», KzLaw.Acts.Z010000211_.«a22», KzLaw.Acts.Z010000211_.«a23», KzLaw.Acts.Z010000211_.«a24», KzLaw.Acts.Z010000211_.«a25», KzLaw.Acts.Z010000211_.«a26», KzLaw.Acts.Z010000211_.«a27», KzLaw.Acts.Z010000211_.«a27-1», KzLaw.Acts.Z010000211_.«a27-2», KzLaw.Acts.Z010000211_.«a27-3», KzLaw.Acts.Z010000211_.«a27-4», KzLaw.Acts.Z010000211_.«a28», KzLaw.Acts.Z010000211_.«a28-1», KzLaw.Acts.Z010000211_.«a29»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000211_
