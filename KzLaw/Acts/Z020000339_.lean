import KzLaw.Acts.Z020000339_.S0

/-! О ветеринарии (law, 2002-07-10); consolidated text as captured 2026-08-11:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385431.4/warc/CC-MAIN-20260811163319-20260811193319-00628.warc.gz -/

namespace KzLaw.Acts.Z020000339_
open KzLaw

noncomputable def act : Act := ⟨"Z020000339_", .inForce, [KzLaw.Acts.Z020000339_.«a1», KzLaw.Acts.Z020000339_.«a2», KzLaw.Acts.Z020000339_.«a3», KzLaw.Acts.Z020000339_.«a4», KzLaw.Acts.Z020000339_.«a5», KzLaw.Acts.Z020000339_.«a6», KzLaw.Acts.Z020000339_.«a7», KzLaw.Acts.Z020000339_.«a8», KzLaw.Acts.Z020000339_.«a9», KzLaw.Acts.Z020000339_.«a10», KzLaw.Acts.Z020000339_.«a10-1», KzLaw.Acts.Z020000339_.«a11», KzLaw.Acts.Z020000339_.«a12», KzLaw.Acts.Z020000339_.«a12-1», KzLaw.Acts.Z020000339_.«a12-2», KzLaw.Acts.Z020000339_.«a12-3», KzLaw.Acts.Z020000339_.«a13», KzLaw.Acts.Z020000339_.«a13-1», KzLaw.Acts.Z020000339_.«a13-2», KzLaw.Acts.Z020000339_.«a14», KzLaw.Acts.Z020000339_.«a14-1», KzLaw.Acts.Z020000339_.«a14-2», KzLaw.Acts.Z020000339_.«a15», KzLaw.Acts.Z020000339_.«a16», KzLaw.Acts.Z020000339_.«a17», KzLaw.Acts.Z020000339_.«a18», KzLaw.Acts.Z020000339_.«a19», KzLaw.Acts.Z020000339_.«a20», KzLaw.Acts.Z020000339_.«a21», KzLaw.Acts.Z020000339_.«a22», KzLaw.Acts.Z020000339_.«a23», KzLaw.Acts.Z020000339_.«a24», KzLaw.Acts.Z020000339_.«a24-1», KzLaw.Acts.Z020000339_.«a24-2», KzLaw.Acts.Z020000339_.«a24-3», KzLaw.Acts.Z020000339_.«a24-4», KzLaw.Acts.Z020000339_.«a24-5», KzLaw.Acts.Z020000339_.«a24-6», KzLaw.Acts.Z020000339_.«a25», KzLaw.Acts.Z020000339_.«a26», KzLaw.Acts.Z020000339_.«a26-1», KzLaw.Acts.Z020000339_.«a26-2», KzLaw.Acts.Z020000339_.«a27», KzLaw.Acts.Z020000339_.«a28», KzLaw.Acts.Z020000339_.«a29», KzLaw.Acts.Z020000339_.«a30», KzLaw.Acts.Z020000339_.«a31», KzLaw.Acts.Z020000339_.«a32», KzLaw.Acts.Z020000339_.«a33», KzLaw.Acts.Z020000339_.«a34», KzLaw.Acts.Z020000339_.«a34-1», KzLaw.Acts.Z020000339_.«a35», KzLaw.Acts.Z020000339_.«a36», KzLaw.Acts.Z020000339_.«a37»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000339_
