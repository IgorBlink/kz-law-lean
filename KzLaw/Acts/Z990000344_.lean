import KzLaw.Acts.Z990000344_.S0

/-! О карантине растений (law, 1999-02-11); consolidated text as captured 2026-09-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699737.33/warc/CC-MAIN-20260907142525-20260907172525-00569.warc.gz -/

namespace KzLaw.Acts.Z990000344_
open KzLaw

noncomputable def act : Act := ⟨"Z990000344_", .inForce, [KzLaw.Acts.Z990000344_.«a1», KzLaw.Acts.Z990000344_.«a2», KzLaw.Acts.Z990000344_.«a3», KzLaw.Acts.Z990000344_.«a4», KzLaw.Acts.Z990000344_.«a5», KzLaw.Acts.Z990000344_.«a6», KzLaw.Acts.Z990000344_.«a6-1», KzLaw.Acts.Z990000344_.«a7», KzLaw.Acts.Z990000344_.«a7-1», KzLaw.Acts.Z990000344_.«a7-2», KzLaw.Acts.Z990000344_.«a7-3», KzLaw.Acts.Z990000344_.«a7-4», KzLaw.Acts.Z990000344_.«a8», KzLaw.Acts.Z990000344_.«a8-1», KzLaw.Acts.Z990000344_.«a9», KzLaw.Acts.Z990000344_.«a9-1», KzLaw.Acts.Z990000344_.«a9-2», KzLaw.Acts.Z990000344_.«a10», KzLaw.Acts.Z990000344_.«a10-1», KzLaw.Acts.Z990000344_.«a11», KzLaw.Acts.Z990000344_.«a12», KzLaw.Acts.Z990000344_.«a12-1», KzLaw.Acts.Z990000344_.«a13», KzLaw.Acts.Z990000344_.«a13-1», KzLaw.Acts.Z990000344_.«a14», KzLaw.Acts.Z990000344_.«a15», KzLaw.Acts.Z990000344_.«a16», KzLaw.Acts.Z990000344_.«a17», KzLaw.Acts.Z990000344_.«a18», KzLaw.Acts.Z990000344_.«a19», KzLaw.Acts.Z990000344_.«a20», KzLaw.Acts.Z990000344_.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z990000344_
