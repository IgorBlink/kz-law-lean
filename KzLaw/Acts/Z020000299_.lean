import KzLaw.Acts.Z020000299_.S0

/-! О дипломатической службе Республики Казахстан (law, 2002-03-07); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699897.38/warc/CC-MAIN-20260909211506-20260910001506-00603.warc.gz -/

namespace KzLaw.Acts.Z020000299_
open KzLaw

noncomputable def act : Act := ⟨"Z020000299_", .inForce, [KzLaw.Acts.Z020000299_.«a1», KzLaw.Acts.Z020000299_.«a2», KzLaw.Acts.Z020000299_.«a2-1», KzLaw.Acts.Z020000299_.«a2-2», KzLaw.Acts.Z020000299_.«a3», KzLaw.Acts.Z020000299_.«a4», KzLaw.Acts.Z020000299_.«a5», KzLaw.Acts.Z020000299_.«a6», KzLaw.Acts.Z020000299_.«a7», KzLaw.Acts.Z020000299_.«a7-1», KzLaw.Acts.Z020000299_.«a8», KzLaw.Acts.Z020000299_.«a9», KzLaw.Acts.Z020000299_.«a9-1», KzLaw.Acts.Z020000299_.«a10», KzLaw.Acts.Z020000299_.«a11», KzLaw.Acts.Z020000299_.«a12», KzLaw.Acts.Z020000299_.«a13», KzLaw.Acts.Z020000299_.«a14», KzLaw.Acts.Z020000299_.«a15», KzLaw.Acts.Z020000299_.«a15-1», KzLaw.Acts.Z020000299_.«a15-2», KzLaw.Acts.Z020000299_.«a16», KzLaw.Acts.Z020000299_.«a17», KzLaw.Acts.Z020000299_.«a18», KzLaw.Acts.Z020000299_.«a19», KzLaw.Acts.Z020000299_.«a20», KzLaw.Acts.Z020000299_.«a21», KzLaw.Acts.Z020000299_.«a22», KzLaw.Acts.Z020000299_.«a23», KzLaw.Acts.Z020000299_.«a24», KzLaw.Acts.Z020000299_.«a24-1», KzLaw.Acts.Z020000299_.«a25», KzLaw.Acts.Z020000299_.«a26», KzLaw.Acts.Z020000299_.«a27», KzLaw.Acts.Z020000299_.«a28», KzLaw.Acts.Z020000299_.«a29», KzLaw.Acts.Z020000299_.«a29-1», KzLaw.Acts.Z020000299_.«a30», KzLaw.Acts.Z020000299_.«a31», KzLaw.Acts.Z020000299_.«a32», KzLaw.Acts.Z020000299_.«a32-1», KzLaw.Acts.Z020000299_.«a32-2», KzLaw.Acts.Z020000299_.«a33»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000299_
