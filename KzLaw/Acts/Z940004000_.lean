import KzLaw.Acts.Z940004000_.S0

/-! Об оперативно-розыскной деятельности (law, ); consolidated text as captured 2025-10-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-43/segments/1759648358301.15/warc/CC-MAIN-20251007171529-20251007201529-00387.warc.gz -/

namespace KzLaw.Acts.Z940004000_
open KzLaw

noncomputable def act : Act := ⟨"Z940004000_", .inForce, [KzLaw.Acts.Z940004000_.«a1», KzLaw.Acts.Z940004000_.«a2», KzLaw.Acts.Z940004000_.«a3», KzLaw.Acts.Z940004000_.«a4», KzLaw.Acts.Z940004000_.«a5», KzLaw.Acts.Z940004000_.«a6», KzLaw.Acts.Z940004000_.«a7», KzLaw.Acts.Z940004000_.«a8», KzLaw.Acts.Z940004000_.«a9», KzLaw.Acts.Z940004000_.«a10», KzLaw.Acts.Z940004000_.«a11», KzLaw.Acts.Z940004000_.«a12», KzLaw.Acts.Z940004000_.«a13», KzLaw.Acts.Z940004000_.«a14», KzLaw.Acts.Z940004000_.«a14-1», KzLaw.Acts.Z940004000_.«a15», KzLaw.Acts.Z940004000_.«a16», KzLaw.Acts.Z940004000_.«a17», KzLaw.Acts.Z940004000_.«a18», KzLaw.Acts.Z940004000_.«a19», KzLaw.Acts.Z940004000_.«a20», KzLaw.Acts.Z940004000_.«a21», KzLaw.Acts.Z940004000_.«a22», KzLaw.Acts.Z940004000_.«a23», KzLaw.Acts.Z940004000_.«a24», KzLaw.Acts.Z940004000_.«a25», KzLaw.Acts.Z940004000_.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z940004000_
