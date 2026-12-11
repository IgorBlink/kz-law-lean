import KzLaw.Acts.Z020000331_.S0

/-! О защите растений (law, 2002-07-03); consolidated text as captured 2026-06-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687572766.4/warc/CC-MAIN-20260612164309-20260612194309-00765.warc.gz -/

namespace KzLaw.Acts.Z020000331_
open KzLaw

noncomputable def act : Act := ⟨"Z020000331_", .inForce, [KzLaw.Acts.Z020000331_.«a1», KzLaw.Acts.Z020000331_.«a2», KzLaw.Acts.Z020000331_.«a3», KzLaw.Acts.Z020000331_.«a4», KzLaw.Acts.Z020000331_.«a5», KzLaw.Acts.Z020000331_.«a6», KzLaw.Acts.Z020000331_.«a7», KzLaw.Acts.Z020000331_.«a8», KzLaw.Acts.Z020000331_.«a9», KzLaw.Acts.Z020000331_.«a10», KzLaw.Acts.Z020000331_.«a11», KzLaw.Acts.Z020000331_.«a12», KzLaw.Acts.Z020000331_.«a13», KzLaw.Acts.Z020000331_.«a14», KzLaw.Acts.Z020000331_.«a14-1», KzLaw.Acts.Z020000331_.«a14-2», KzLaw.Acts.Z020000331_.«a14-3», KzLaw.Acts.Z020000331_.«a14-4», KzLaw.Acts.Z020000331_.«a14-5», KzLaw.Acts.Z020000331_.«a14-6», KzLaw.Acts.Z020000331_.«a15», KzLaw.Acts.Z020000331_.«a15-1», KzLaw.Acts.Z020000331_.«a16», KzLaw.Acts.Z020000331_.«a17», KzLaw.Acts.Z020000331_.«a18», KzLaw.Acts.Z020000331_.«a19», KzLaw.Acts.Z020000331_.«a19-1», KzLaw.Acts.Z020000331_.«a19-2», KzLaw.Acts.Z020000331_.«a19-3», KzLaw.Acts.Z020000331_.«a19-4», KzLaw.Acts.Z020000331_.«a19-5», KzLaw.Acts.Z020000331_.«a19-6», KzLaw.Acts.Z020000331_.«a19-7», KzLaw.Acts.Z020000331_.«a19-8», KzLaw.Acts.Z020000331_.«a19-9», KzLaw.Acts.Z020000331_.«a19-10», KzLaw.Acts.Z020000331_.«a20», KzLaw.Acts.Z020000331_.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000331_
