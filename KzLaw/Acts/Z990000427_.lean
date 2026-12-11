import KzLaw.Acts.Z990000427_.S0

/-! Патентный закон Республики Казахстан (law, 1999-07-16); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699814.51/warc/CC-MAIN-20260908144316-20260908174316-00146.warc.gz -/

namespace KzLaw.Acts.Z990000427_
open KzLaw

noncomputable def act : Act := ⟨"Z990000427_", .inForce, [KzLaw.Acts.Z990000427_.«a1», KzLaw.Acts.Z990000427_.«a2», KzLaw.Acts.Z990000427_.«a3», KzLaw.Acts.Z990000427_.«a4», KzLaw.Acts.Z990000427_.«a4-1», KzLaw.Acts.Z990000427_.«a5», KzLaw.Acts.Z990000427_.«a6», KzLaw.Acts.Z990000427_.«a7», KzLaw.Acts.Z990000427_.«a8», KzLaw.Acts.Z990000427_.«a9», KzLaw.Acts.Z990000427_.«a10», KzLaw.Acts.Z990000427_.«a11», KzLaw.Acts.Z990000427_.«a11-1», KzLaw.Acts.Z990000427_.«a12», KzLaw.Acts.Z990000427_.«a13», KzLaw.Acts.Z990000427_.«a14», KzLaw.Acts.Z990000427_.«a14-1», KzLaw.Acts.Z990000427_.«a14-2», KzLaw.Acts.Z990000427_.«a15», KzLaw.Acts.Z990000427_.«a16», KzLaw.Acts.Z990000427_.«a17», KzLaw.Acts.Z990000427_.«a18», KzLaw.Acts.Z990000427_.«a19», KzLaw.Acts.Z990000427_.«a20», KzLaw.Acts.Z990000427_.«a21», KzLaw.Acts.Z990000427_.«a22», KzLaw.Acts.Z990000427_.«a22-1», KzLaw.Acts.Z990000427_.«a23», KzLaw.Acts.Z990000427_.«a24», KzLaw.Acts.Z990000427_.«a25», KzLaw.Acts.Z990000427_.«a26», KzLaw.Acts.Z990000427_.«a27», KzLaw.Acts.Z990000427_.«a28», KzLaw.Acts.Z990000427_.«a29», KzLaw.Acts.Z990000427_.«a30», KzLaw.Acts.Z990000427_.«a31», KzLaw.Acts.Z990000427_.«a32», KzLaw.Acts.Z990000427_.«a32-1», KzLaw.Acts.Z990000427_.«a32-2», KzLaw.Acts.Z990000427_.«a32-3», KzLaw.Acts.Z990000427_.«a32-4», KzLaw.Acts.Z990000427_.«a33», KzLaw.Acts.Z990000427_.«a34», KzLaw.Acts.Z990000427_.«a34-1», KzLaw.Acts.Z990000427_.«a35», KzLaw.Acts.Z990000427_.«a36», KzLaw.Acts.Z990000427_.«a36-1», KzLaw.Acts.Z990000427_.«a36-2», KzLaw.Acts.Z990000427_.«a37», KzLaw.Acts.Z990000427_.«a38»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z990000427_
