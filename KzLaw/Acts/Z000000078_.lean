import KzLaw.Acts.Z000000078_.S0

/-! О финансовом лизинге (law, 2000-07-05); consolidated text as captured 2026-09-04:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699475.64/warc/CC-MAIN-20260904131603-20260904161603-00083.warc.gz -/

namespace KzLaw.Acts.Z000000078_
open KzLaw

noncomputable def act : Act := ⟨"Z000000078_", .inForce, [KzLaw.Acts.Z000000078_.«a1», KzLaw.Acts.Z000000078_.«a1-1», KzLaw.Acts.Z000000078_.«a2», KzLaw.Acts.Z000000078_.«a3», KzLaw.Acts.Z000000078_.«a4», KzLaw.Acts.Z000000078_.«a5», KzLaw.Acts.Z000000078_.«a6», KzLaw.Acts.Z000000078_.«a7», KzLaw.Acts.Z000000078_.«a8», KzLaw.Acts.Z000000078_.«a9», KzLaw.Acts.Z000000078_.«a10», KzLaw.Acts.Z000000078_.«a11», KzLaw.Acts.Z000000078_.«a12», KzLaw.Acts.Z000000078_.«a13», KzLaw.Acts.Z000000078_.«a14», KzLaw.Acts.Z000000078_.«a15», KzLaw.Acts.Z000000078_.«a16», KzLaw.Acts.Z000000078_.«a17», KzLaw.Acts.Z000000078_.«a18», KzLaw.Acts.Z000000078_.«a19», KzLaw.Acts.Z000000078_.«a20», KzLaw.Acts.Z000000078_.«a21», KzLaw.Acts.Z000000078_.«a22», KzLaw.Acts.Z000000078_.«a23», KzLaw.Acts.Z000000078_.«a24», KzLaw.Acts.Z000000078_.«a24-1», KzLaw.Acts.Z000000078_.«a24-2», KzLaw.Acts.Z000000078_.«a24-3», KzLaw.Acts.Z000000078_.«a24-4», KzLaw.Acts.Z000000078_.«a24-5», KzLaw.Acts.Z000000078_.«a24-6», KzLaw.Acts.Z000000078_.«a25», KzLaw.Acts.Z000000078_.«a25-1», KzLaw.Acts.Z000000078_.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z000000078_
