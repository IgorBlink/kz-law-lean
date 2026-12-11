import KzLaw.Acts.Z040000588_.S0

/-! Об электроэнергетике (law, 2004-07-09); consolidated text as captured 2026-08-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385953.65/warc/CC-MAIN-20260816062741-20260816092741-00739.warc.gz -/

namespace KzLaw.Acts.Z040000588_
open KzLaw

noncomputable def act : Act := ⟨"Z040000588_", .inForce, [KzLaw.Acts.Z040000588_.«a1», KzLaw.Acts.Z040000588_.«a2», KzLaw.Acts.Z040000588_.«a3», KzLaw.Acts.Z040000588_.«a3-1», KzLaw.Acts.Z040000588_.«a3-2», KzLaw.Acts.Z040000588_.«a4», KzLaw.Acts.Z040000588_.«a5», KzLaw.Acts.Z040000588_.«a5-1», KzLaw.Acts.Z040000588_.«a5-2», KzLaw.Acts.Z040000588_.«a6», KzLaw.Acts.Z040000588_.«a6-1», KzLaw.Acts.Z040000588_.«a6-2», KzLaw.Acts.Z040000588_.«a6-3», KzLaw.Acts.Z040000588_.«a6-4», KzLaw.Acts.Z040000588_.«a6-5», KzLaw.Acts.Z040000588_.«a6-6», KzLaw.Acts.Z040000588_.«a6-7», KzLaw.Acts.Z040000588_.«a6-8», KzLaw.Acts.Z040000588_.«a6-9», KzLaw.Acts.Z040000588_.«a7», KzLaw.Acts.Z040000588_.«a7-1», KzLaw.Acts.Z040000588_.«a7-2», KzLaw.Acts.Z040000588_.«a7-3», KzLaw.Acts.Z040000588_.«a8», KzLaw.Acts.Z040000588_.«a9», KzLaw.Acts.Z040000588_.«a9-1», KzLaw.Acts.Z040000588_.«a9-2», KzLaw.Acts.Z040000588_.«a9-3», KzLaw.Acts.Z040000588_.«a9-4», KzLaw.Acts.Z040000588_.«a9-5», KzLaw.Acts.Z040000588_.«a10», KzLaw.Acts.Z040000588_.«a10-1», KzLaw.Acts.Z040000588_.«a10-2», KzLaw.Acts.Z040000588_.«a10-3», KzLaw.Acts.Z040000588_.«a10-4», KzLaw.Acts.Z040000588_.«a11», KzLaw.Acts.Z040000588_.«a12», KzLaw.Acts.Z040000588_.«a12-1», KzLaw.Acts.Z040000588_.«a13», KzLaw.Acts.Z040000588_.«a13-1», KzLaw.Acts.Z040000588_.«a14», KzLaw.Acts.Z040000588_.«a15», KzLaw.Acts.Z040000588_.«a15-1», KzLaw.Acts.Z040000588_.«a15-2», KzLaw.Acts.Z040000588_.«a15-3», KzLaw.Acts.Z040000588_.«a15-4», KzLaw.Acts.Z040000588_.«a15-5», KzLaw.Acts.Z040000588_.«a15-6», KzLaw.Acts.Z040000588_.«a15-7», KzLaw.Acts.Z040000588_.«a15-8», KzLaw.Acts.Z040000588_.«a15-9», KzLaw.Acts.Z040000588_.«a15-10», KzLaw.Acts.Z040000588_.«a15-11», KzLaw.Acts.Z040000588_.«a16», KzLaw.Acts.Z040000588_.«a17», KzLaw.Acts.Z040000588_.«a18», KzLaw.Acts.Z040000588_.«a19», KzLaw.Acts.Z040000588_.«a19-1», KzLaw.Acts.Z040000588_.«a20», KzLaw.Acts.Z040000588_.«a21», KzLaw.Acts.Z040000588_.«a22», KzLaw.Acts.Z040000588_.«a23», KzLaw.Acts.Z040000588_.«a24», KzLaw.Acts.Z040000588_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z040000588_
