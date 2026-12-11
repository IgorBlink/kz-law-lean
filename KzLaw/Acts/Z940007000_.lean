import KzLaw.Acts.Z940007000_.S0

/-! О транспорте в Республике Казахстан (law, ); consolidated text as captured 2026-09-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699937.39/warc/CC-MAIN-20260910153055-20260910183055-00565.warc.gz -/

namespace KzLaw.Acts.Z940007000_
open KzLaw

noncomputable def act : Act := ⟨"Z940007000_", .inForce, [KzLaw.Acts.Z940007000_.«a1», KzLaw.Acts.Z940007000_.«a2», KzLaw.Acts.Z940007000_.«a2-1», KzLaw.Acts.Z940007000_.«a2-2», KzLaw.Acts.Z940007000_.«a3», KzLaw.Acts.Z940007000_.«a4», KzLaw.Acts.Z940007000_.«a5», KzLaw.Acts.Z940007000_.«a6», KzLaw.Acts.Z940007000_.«a6-1», KzLaw.Acts.Z940007000_.«a6-2», KzLaw.Acts.Z940007000_.«a7», KzLaw.Acts.Z940007000_.«a8», KzLaw.Acts.Z940007000_.«a9», KzLaw.Acts.Z940007000_.«a10», KzLaw.Acts.Z940007000_.«a11», KzLaw.Acts.Z940007000_.«a12», KzLaw.Acts.Z940007000_.«a12-1», KzLaw.Acts.Z940007000_.«a12-2», KzLaw.Acts.Z940007000_.«a12-3», KzLaw.Acts.Z940007000_.«a13», KzLaw.Acts.Z940007000_.«a14», KzLaw.Acts.Z940007000_.«a15», KzLaw.Acts.Z940007000_.«a15-1», KzLaw.Acts.Z940007000_.«a15-2», KzLaw.Acts.Z940007000_.«a16», KzLaw.Acts.Z940007000_.«a16-1», KzLaw.Acts.Z940007000_.«a17», KzLaw.Acts.Z940007000_.«a17-1», KzLaw.Acts.Z940007000_.«a18», KzLaw.Acts.Z940007000_.«a19», KzLaw.Acts.Z940007000_.«a20», KzLaw.Acts.Z940007000_.«a21», KzLaw.Acts.Z940007000_.«a22», KzLaw.Acts.Z940007000_.«a22-1», KzLaw.Acts.Z940007000_.«a23», KzLaw.Acts.Z940007000_.«a23-1», KzLaw.Acts.Z940007000_.«a24», KzLaw.Acts.Z940007000_.«a24-1», KzLaw.Acts.Z940007000_.«a24-2», KzLaw.Acts.Z940007000_.«a25», KzLaw.Acts.Z940007000_.«a25-1», KzLaw.Acts.Z940007000_.«a25-2», KzLaw.Acts.Z940007000_.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z940007000_
