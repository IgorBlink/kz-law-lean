import KzLaw.Acts.Z060000163_.S0

/-! О взаимном страховании (law, 2006-07-05); consolidated text as captured 2025-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-33/segments/1754151280114.71/warc/CC-MAIN-20250809172211-20250809202211-00220.warc.gz -/

namespace KzLaw.Acts.Z060000163_
open KzLaw

noncomputable def act : Act := ⟨"Z060000163_", .inForce, [KzLaw.Acts.Z060000163_.«a1», KzLaw.Acts.Z060000163_.«a2», KzLaw.Acts.Z060000163_.«a3», KzLaw.Acts.Z060000163_.«a4», KzLaw.Acts.Z060000163_.«a5», KzLaw.Acts.Z060000163_.«a6», KzLaw.Acts.Z060000163_.«a7», KzLaw.Acts.Z060000163_.«a8», KzLaw.Acts.Z060000163_.«a9», KzLaw.Acts.Z060000163_.«a10», KzLaw.Acts.Z060000163_.«a11», KzLaw.Acts.Z060000163_.«a12», KzLaw.Acts.Z060000163_.«a13», KzLaw.Acts.Z060000163_.«a14», KzLaw.Acts.Z060000163_.«a15», KzLaw.Acts.Z060000163_.«a16», KzLaw.Acts.Z060000163_.«a17», KzLaw.Acts.Z060000163_.«a18», KzLaw.Acts.Z060000163_.«a19», KzLaw.Acts.Z060000163_.«a20», KzLaw.Acts.Z060000163_.«a21», KzLaw.Acts.Z060000163_.«a22», KzLaw.Acts.Z060000163_.«a23», KzLaw.Acts.Z060000163_.«a24», KzLaw.Acts.Z060000163_.«a25», KzLaw.Acts.Z060000163_.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z060000163_
