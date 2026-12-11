import KzLaw.Acts.Z990000416_.S0

/-! О противодействии терроризму (law, 1999-07-13); consolidated text as captured 2026-07-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663952318.74/warc/CC-MAIN-20260720030358-20260720060358-00154.warc.gz -/

namespace KzLaw.Acts.Z990000416_
open KzLaw

noncomputable def act : Act := ⟨"Z990000416_", .inForce, [KzLaw.Acts.Z990000416_.«a1», KzLaw.Acts.Z990000416_.«a2», KzLaw.Acts.Z990000416_.«a3», KzLaw.Acts.Z990000416_.«a4», KzLaw.Acts.Z990000416_.«a5», KzLaw.Acts.Z990000416_.«a6», KzLaw.Acts.Z990000416_.«a7», KzLaw.Acts.Z990000416_.«a8», KzLaw.Acts.Z990000416_.«a9», KzLaw.Acts.Z990000416_.«a10», KzLaw.Acts.Z990000416_.«a10-1», KzLaw.Acts.Z990000416_.«a10-2», KzLaw.Acts.Z990000416_.«a10-3», KzLaw.Acts.Z990000416_.«a10-4», KzLaw.Acts.Z990000416_.«a11», KzLaw.Acts.Z990000416_.«a12», KzLaw.Acts.Z990000416_.«a12-1», KzLaw.Acts.Z990000416_.«a13», KzLaw.Acts.Z990000416_.«a13-1», KzLaw.Acts.Z990000416_.«a14», KzLaw.Acts.Z990000416_.«a14-1», KzLaw.Acts.Z990000416_.«a14-2», KzLaw.Acts.Z990000416_.«a14-3», KzLaw.Acts.Z990000416_.«a15», KzLaw.Acts.Z990000416_.«a15-1», KzLaw.Acts.Z990000416_.«a16», KzLaw.Acts.Z990000416_.«a17», KzLaw.Acts.Z990000416_.«a17-1», KzLaw.Acts.Z990000416_.«a18», KzLaw.Acts.Z990000416_.«a19», KzLaw.Acts.Z990000416_.«a20», KzLaw.Acts.Z990000416_.«a21», KzLaw.Acts.Z990000416_.«a21-1», KzLaw.Acts.Z990000416_.«a22», KzLaw.Acts.Z990000416_.«a23», KzLaw.Acts.Z990000416_.«a23-1», KzLaw.Acts.Z990000416_.«a23-2», KzLaw.Acts.Z990000416_.«a23-3», KzLaw.Acts.Z990000416_.«a23-4», KzLaw.Acts.Z990000416_.«a23-5», KzLaw.Acts.Z990000416_.«a24»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z990000416_
