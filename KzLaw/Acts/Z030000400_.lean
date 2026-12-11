import KzLaw.Acts.Z030000400_.S0

/-! О кредитных товариществах (law, 2003-03-28); consolidated text as captured 2025-10-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-43/segments/1759648358734.56/warc/CC-MAIN-20251012004438-20251012034438-00442.warc.gz -/

namespace KzLaw.Acts.Z030000400_
open KzLaw

noncomputable def act : Act := ⟨"Z030000400_", .inForce, [KzLaw.Acts.Z030000400_.«a1», KzLaw.Acts.Z030000400_.«a2», KzLaw.Acts.Z030000400_.«a2-1», KzLaw.Acts.Z030000400_.«a3», KzLaw.Acts.Z030000400_.«a4», KzLaw.Acts.Z030000400_.«a5», KzLaw.Acts.Z030000400_.«a6», KzLaw.Acts.Z030000400_.«a7», KzLaw.Acts.Z030000400_.«a8», KzLaw.Acts.Z030000400_.«a9», KzLaw.Acts.Z030000400_.«a10», KzLaw.Acts.Z030000400_.«a11», KzLaw.Acts.Z030000400_.«a12», KzLaw.Acts.Z030000400_.«a13», KzLaw.Acts.Z030000400_.«a14», KzLaw.Acts.Z030000400_.«a15», KzLaw.Acts.Z030000400_.«a16», KzLaw.Acts.Z030000400_.«a17», KzLaw.Acts.Z030000400_.«a18», KzLaw.Acts.Z030000400_.«a19», KzLaw.Acts.Z030000400_.«a20», KzLaw.Acts.Z030000400_.«a20-1», KzLaw.Acts.Z030000400_.«a21», KzLaw.Acts.Z030000400_.«a22», KzLaw.Acts.Z030000400_.«a28», KzLaw.Acts.Z030000400_.«a29»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000400_
