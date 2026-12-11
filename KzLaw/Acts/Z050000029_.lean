import KzLaw.Acts.Z050000029_.S0

/-! Об обороне и Вооруженных Силах Республики Казахстан (law, 2005-01-07); consolidated text as captured 2026-08-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385515.44/warc/CC-MAIN-20260812135259-20260812165259-00201.warc.gz -/

namespace KzLaw.Acts.Z050000029_
open KzLaw

noncomputable def act : Act := ⟨"Z050000029_", .inForce, [KzLaw.Acts.Z050000029_.«a1», KzLaw.Acts.Z050000029_.«a2», KzLaw.Acts.Z050000029_.«a3», KzLaw.Acts.Z050000029_.«a4», KzLaw.Acts.Z050000029_.«a5», KzLaw.Acts.Z050000029_.«a6», KzLaw.Acts.Z050000029_.«a7», KzLaw.Acts.Z050000029_.«a8», KzLaw.Acts.Z050000029_.«a9», KzLaw.Acts.Z050000029_.«a10», KzLaw.Acts.Z050000029_.«a11», KzLaw.Acts.Z050000029_.«a12», KzLaw.Acts.Z050000029_.«a13», KzLaw.Acts.Z050000029_.«a14», KzLaw.Acts.Z050000029_.«a14-1», KzLaw.Acts.Z050000029_.«a15», KzLaw.Acts.Z050000029_.«a15-1», KzLaw.Acts.Z050000029_.«a16», KzLaw.Acts.Z050000029_.«a17», KzLaw.Acts.Z050000029_.«a17-1», KzLaw.Acts.Z050000029_.«a18», KzLaw.Acts.Z050000029_.«a19», KzLaw.Acts.Z050000029_.«a20», KzLaw.Acts.Z050000029_.«a21», KzLaw.Acts.Z050000029_.«a22», KzLaw.Acts.Z050000029_.«a23», KzLaw.Acts.Z050000029_.«a23-1», KzLaw.Acts.Z050000029_.«a23-2», KzLaw.Acts.Z050000029_.«a24», KzLaw.Acts.Z050000029_.«a25», KzLaw.Acts.Z050000029_.«a26», KzLaw.Acts.Z050000029_.«a27», KzLaw.Acts.Z050000029_.«a28», KzLaw.Acts.Z050000029_.«a29», KzLaw.Acts.Z050000029_.«a30», KzLaw.Acts.Z050000029_.«a31», KzLaw.Acts.Z050000029_.«a31-1», KzLaw.Acts.Z050000029_.«a32», KzLaw.Acts.Z050000029_.«a33», KzLaw.Acts.Z050000029_.«a34»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z050000029_
