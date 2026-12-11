import KzLaw.Acts.Z050000093_.S0

/-! Об обязательном экологическом страховании (law, 2005-12-13); consolidated text as captured 2026-07-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951784.77/warc/CC-MAIN-20260716035414-20260716065414-00742.warc.gz -/

namespace KzLaw.Acts.Z050000093_
open KzLaw

noncomputable def act : Act := ⟨"Z050000093_", .inForce, [KzLaw.Acts.Z050000093_.«a1», KzLaw.Acts.Z050000093_.«a2», KzLaw.Acts.Z050000093_.«a3», KzLaw.Acts.Z050000093_.«a4», KzLaw.Acts.Z050000093_.«a4-1», KzLaw.Acts.Z050000093_.«a5», KzLaw.Acts.Z050000093_.«a6», KzLaw.Acts.Z050000093_.«a6-1», KzLaw.Acts.Z050000093_.«a7», KzLaw.Acts.Z050000093_.«a7-1», KzLaw.Acts.Z050000093_.«a8», KzLaw.Acts.Z050000093_.«a9», KzLaw.Acts.Z050000093_.«a10», KzLaw.Acts.Z050000093_.«a11», KzLaw.Acts.Z050000093_.«a12», KzLaw.Acts.Z050000093_.«a13», KzLaw.Acts.Z050000093_.«a14», KzLaw.Acts.Z050000093_.«a15», KzLaw.Acts.Z050000093_.«a16», KzLaw.Acts.Z050000093_.«a17», KzLaw.Acts.Z050000093_.«a18», KzLaw.Acts.Z050000093_.«a19», KzLaw.Acts.Z050000093_.«a20», KzLaw.Acts.Z050000093_.«a21», KzLaw.Acts.Z050000093_.«a22», KzLaw.Acts.Z050000093_.«a22-1», KzLaw.Acts.Z050000093_.«a23», KzLaw.Acts.Z050000093_.«a24», KzLaw.Acts.Z050000093_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z050000093_
