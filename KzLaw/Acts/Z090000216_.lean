import KzLaw.Acts.Z090000216_.S0

/-! О беженцах (law, 2009-12-04); consolidated text as captured 2026-08-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385953.65/warc/CC-MAIN-20260816062741-20260816092741-00854.warc.gz -/

namespace KzLaw.Acts.Z090000216_
open KzLaw

noncomputable def act : Act := ⟨"Z090000216_", .inForce, [KzLaw.Acts.Z090000216_.«a1», KzLaw.Acts.Z090000216_.«a2», KzLaw.Acts.Z090000216_.«a3», KzLaw.Acts.Z090000216_.«a4», KzLaw.Acts.Z090000216_.«a5», KzLaw.Acts.Z090000216_.«a6», KzLaw.Acts.Z090000216_.«a6-1», KzLaw.Acts.Z090000216_.«a7», KzLaw.Acts.Z090000216_.«a8», KzLaw.Acts.Z090000216_.«a9», KzLaw.Acts.Z090000216_.«a10», KzLaw.Acts.Z090000216_.«a11», KzLaw.Acts.Z090000216_.«a12», KzLaw.Acts.Z090000216_.«a13», KzLaw.Acts.Z090000216_.«a14», KzLaw.Acts.Z090000216_.«a15», KzLaw.Acts.Z090000216_.«a16», KzLaw.Acts.Z090000216_.«a17», KzLaw.Acts.Z090000216_.«a18», KzLaw.Acts.Z090000216_.«a19», KzLaw.Acts.Z090000216_.«a20», KzLaw.Acts.Z090000216_.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z090000216_
