import KzLaw.Acts.Z020000304_.S0

/-! Об органах юстиции (law, 2002-03-18); consolidated text as captured 2026-09-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699737.33/warc/CC-MAIN-20260907142525-20260907172525-00590.warc.gz -/

namespace KzLaw.Acts.Z020000304_
open KzLaw

noncomputable def act : Act := ⟨"Z020000304_", .inForce, [KzLaw.Acts.Z020000304_.«a1», KzLaw.Acts.Z020000304_.«a2», KzLaw.Acts.Z020000304_.«a3», KzLaw.Acts.Z020000304_.«a4», KzLaw.Acts.Z020000304_.«a5», KzLaw.Acts.Z020000304_.«a6», KzLaw.Acts.Z020000304_.«a7», KzLaw.Acts.Z020000304_.«a8», KzLaw.Acts.Z020000304_.«a9», KzLaw.Acts.Z020000304_.«a10», KzLaw.Acts.Z020000304_.«a11», KzLaw.Acts.Z020000304_.«a11-1», KzLaw.Acts.Z020000304_.«a12», KzLaw.Acts.Z020000304_.«a12-1», KzLaw.Acts.Z020000304_.«a13», KzLaw.Acts.Z020000304_.«a14», KzLaw.Acts.Z020000304_.«a15», KzLaw.Acts.Z020000304_.«a16», KzLaw.Acts.Z020000304_.«a17», KzLaw.Acts.Z020000304_.«a18», KzLaw.Acts.Z020000304_.«a19», KzLaw.Acts.Z020000304_.«a20», KzLaw.Acts.Z020000304_.«a21», KzLaw.Acts.Z020000304_.«a21-1», KzLaw.Acts.Z020000304_.«a22», KzLaw.Acts.Z020000304_.«a22-1», KzLaw.Acts.Z020000304_.«a22-2», KzLaw.Acts.Z020000304_.«a23», KzLaw.Acts.Z020000304_.«a23-1», KzLaw.Acts.Z020000304_.«a24», KzLaw.Acts.Z020000304_.«a24-1», KzLaw.Acts.Z020000304_.«a24-2», KzLaw.Acts.Z020000304_.«a25», KzLaw.Acts.Z020000304_.«a26», KzLaw.Acts.Z020000304_.«a27», KzLaw.Acts.Z020000304_.«a28», KzLaw.Acts.Z020000304_.«a29», KzLaw.Acts.Z020000304_.«a30», KzLaw.Acts.Z020000304_.«a31», KzLaw.Acts.Z020000304_.«a33», KzLaw.Acts.Z020000304_.«a34»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000304_
