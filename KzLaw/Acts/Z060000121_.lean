import KzLaw.Acts.Z060000121_.S0

/-! О присяжных заседателях (law, 2006-01-16); consolidated text as captured 2025-11-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439343187.20/warc/CC-MAIN-20251112070231-20251112100231-00314.warc.gz -/

namespace KzLaw.Acts.Z060000121_
open KzLaw

noncomputable def act : Act := ⟨"Z060000121_", .inForce, [KzLaw.Acts.Z060000121_.«a1», KzLaw.Acts.Z060000121_.«a2», KzLaw.Acts.Z060000121_.«a3», KzLaw.Acts.Z060000121_.«a4», KzLaw.Acts.Z060000121_.«a5», KzLaw.Acts.Z060000121_.«a6», KzLaw.Acts.Z060000121_.«a7», KzLaw.Acts.Z060000121_.«a8», KzLaw.Acts.Z060000121_.«a9», KzLaw.Acts.Z060000121_.«a10», KzLaw.Acts.Z060000121_.«a11», KzLaw.Acts.Z060000121_.«a12», KzLaw.Acts.Z060000121_.«a13», KzLaw.Acts.Z060000121_.«a14», KzLaw.Acts.Z060000121_.«a15», KzLaw.Acts.Z060000121_.«a16», KzLaw.Acts.Z060000121_.«a17», KzLaw.Acts.Z060000121_.«a18», KzLaw.Acts.Z060000121_.«a19»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z060000121_
