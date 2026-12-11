import KzLaw.Acts.Z000000072_.S0

/-! О государственной защите лиц, участвующих в уголовном процессе (law, 2000-07-05); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699814.51/warc/CC-MAIN-20260908144316-20260908174316-00512.warc.gz -/

namespace KzLaw.Acts.Z000000072_
open KzLaw

noncomputable def act : Act := ⟨"Z000000072_", .inForce, [KzLaw.Acts.Z000000072_.«a1», KzLaw.Acts.Z000000072_.«a1-1», KzLaw.Acts.Z000000072_.«a1-2», KzLaw.Acts.Z000000072_.«a2», KzLaw.Acts.Z000000072_.«a3», KzLaw.Acts.Z000000072_.«a4», KzLaw.Acts.Z000000072_.«a5», KzLaw.Acts.Z000000072_.«a6», KzLaw.Acts.Z000000072_.«a7», KzLaw.Acts.Z000000072_.«a8», KzLaw.Acts.Z000000072_.«a9», KzLaw.Acts.Z000000072_.«a10», KzLaw.Acts.Z000000072_.«a11», KzLaw.Acts.Z000000072_.«a12», KzLaw.Acts.Z000000072_.«a13», KzLaw.Acts.Z000000072_.«a13-1», KzLaw.Acts.Z000000072_.«a14», KzLaw.Acts.Z000000072_.«a15», KzLaw.Acts.Z000000072_.«a16», KzLaw.Acts.Z000000072_.«a17», KzLaw.Acts.Z000000072_.«a18», KzLaw.Acts.Z000000072_.«a19», KzLaw.Acts.Z000000072_.«a20», KzLaw.Acts.Z000000072_.«a21», KzLaw.Acts.Z000000072_.«a21-1», KzLaw.Acts.Z000000072_.«a21-2», KzLaw.Acts.Z000000072_.«a22», KzLaw.Acts.Z000000072_.«a23», KzLaw.Acts.Z000000072_.«a24», KzLaw.Acts.Z000000072_.«a25», KzLaw.Acts.Z000000072_.«a26», KzLaw.Acts.Z000000072_.«a26-1», KzLaw.Acts.Z000000072_.«a27», KzLaw.Acts.Z000000072_.«a28», KzLaw.Acts.Z000000072_.«a29», KzLaw.Acts.Z000000072_.«a30», KzLaw.Acts.Z000000072_.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z000000072_
