import KzLaw.Acts.Z970000151_.S0

/-! О языках в Республике Казахстан (law, 1997-07-11); consolidated text as captured 2026-08-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385515.44/warc/CC-MAIN-20260812135259-20260812165259-00485.warc.gz -/

namespace KzLaw.Acts.Z970000151_
open KzLaw

noncomputable def act : Act := ⟨"Z970000151_", .inForce, [KzLaw.Acts.Z970000151_.«a1», KzLaw.Acts.Z970000151_.«a2», KzLaw.Acts.Z970000151_.«a3», KzLaw.Acts.Z970000151_.«a3-1», KzLaw.Acts.Z970000151_.«a3-2», KzLaw.Acts.Z970000151_.«a3-3», KzLaw.Acts.Z970000151_.«a4», KzLaw.Acts.Z970000151_.«a5», KzLaw.Acts.Z970000151_.«a6», KzLaw.Acts.Z970000151_.«a7», KzLaw.Acts.Z970000151_.«a8», KzLaw.Acts.Z970000151_.«a9», KzLaw.Acts.Z970000151_.«a10», KzLaw.Acts.Z970000151_.«a11», KzLaw.Acts.Z970000151_.«a12», KzLaw.Acts.Z970000151_.«a13», KzLaw.Acts.Z970000151_.«a14», KzLaw.Acts.Z970000151_.«a15», KzLaw.Acts.Z970000151_.«a16», KzLaw.Acts.Z970000151_.«a17», KzLaw.Acts.Z970000151_.«a18», KzLaw.Acts.Z970000151_.«a19», KzLaw.Acts.Z970000151_.«a20», KzLaw.Acts.Z970000151_.«a21», KzLaw.Acts.Z970000151_.«a22», KzLaw.Acts.Z970000151_.«a23», KzLaw.Acts.Z970000151_.«a24», KzLaw.Acts.Z970000151_.«a24-1», KzLaw.Acts.Z970000151_.«a24-2», KzLaw.Acts.Z970000151_.«a25», KzLaw.Acts.Z970000151_.«a25-1», KzLaw.Acts.Z970000151_.«a25-2», KzLaw.Acts.Z970000151_.«a25-3», KzLaw.Acts.Z970000151_.«a25-4», KzLaw.Acts.Z970000151_.«a25-5», KzLaw.Acts.Z970000151_.«a25-6», KzLaw.Acts.Z970000151_.«a26», KzLaw.Acts.Z970000151_.«a27»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z970000151_
