import KzLaw.Acts.Z030000387_.S0

/-! О чрезвычайном положении (law, 2003-02-08); consolidated text as captured 2026-09-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699937.39/warc/CC-MAIN-20260910153055-20260910183055-00941.warc.gz -/

namespace KzLaw.Acts.Z030000387_
open KzLaw

noncomputable def act : Act := ⟨"Z030000387_", .inForce, [KzLaw.Acts.Z030000387_.«a1», KzLaw.Acts.Z030000387_.«a2», KzLaw.Acts.Z030000387_.«a2-1», KzLaw.Acts.Z030000387_.«a3», KzLaw.Acts.Z030000387_.«a3-1», KzLaw.Acts.Z030000387_.«a3-2», KzLaw.Acts.Z030000387_.«a3-3», KzLaw.Acts.Z030000387_.«a3-4», KzLaw.Acts.Z030000387_.«a3-5», KzLaw.Acts.Z030000387_.«a4», KzLaw.Acts.Z030000387_.«a5», KzLaw.Acts.Z030000387_.«a6», KzLaw.Acts.Z030000387_.«a7», KzLaw.Acts.Z030000387_.«a8», KzLaw.Acts.Z030000387_.«a9», KzLaw.Acts.Z030000387_.«a10», KzLaw.Acts.Z030000387_.«a11», KzLaw.Acts.Z030000387_.«a12», KzLaw.Acts.Z030000387_.«a12-1», KzLaw.Acts.Z030000387_.«a13», KzLaw.Acts.Z030000387_.«a14», KzLaw.Acts.Z030000387_.«a14-1», KzLaw.Acts.Z030000387_.«a14-2», KzLaw.Acts.Z030000387_.«a15», KzLaw.Acts.Z030000387_.«a16», KzLaw.Acts.Z030000387_.«a17», KzLaw.Acts.Z030000387_.«a18», KzLaw.Acts.Z030000387_.«a18-1», KzLaw.Acts.Z030000387_.«a19», KzLaw.Acts.Z030000387_.«a20», KzLaw.Acts.Z030000387_.«a21», KzLaw.Acts.Z030000387_.«a22», KzLaw.Acts.Z030000387_.«a23», KzLaw.Acts.Z030000387_.«a24», KzLaw.Acts.Z030000387_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000387_
