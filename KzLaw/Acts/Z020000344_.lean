import KzLaw.Acts.Z020000344_.S0

/-! О политических партиях (law, 2002-07-15); consolidated text as captured 2026-03-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-12/segments/1772687277767.33/warc/CC-MAIN-20260309171837-20260309201837-00819.warc.gz -/

namespace KzLaw.Acts.Z020000344_
open KzLaw

noncomputable def act : Act := ⟨"Z020000344_", .inForce, [KzLaw.Acts.Z020000344_.«a1», KzLaw.Acts.Z020000344_.«a2», KzLaw.Acts.Z020000344_.«a3», KzLaw.Acts.Z020000344_.«a4», KzLaw.Acts.Z020000344_.«a5», KzLaw.Acts.Z020000344_.«a6», KzLaw.Acts.Z020000344_.«a7», KzLaw.Acts.Z020000344_.«a8», KzLaw.Acts.Z020000344_.«a9», KzLaw.Acts.Z020000344_.«a10», KzLaw.Acts.Z020000344_.«a11», KzLaw.Acts.Z020000344_.«a12», KzLaw.Acts.Z020000344_.«a13», KzLaw.Acts.Z020000344_.«a14», KzLaw.Acts.Z020000344_.«a15», KzLaw.Acts.Z020000344_.«a15-1», KzLaw.Acts.Z020000344_.«a16», KzLaw.Acts.Z020000344_.«a17», KzLaw.Acts.Z020000344_.«a18», KzLaw.Acts.Z020000344_.«a18-1», KzLaw.Acts.Z020000344_.«a19», KzLaw.Acts.Z020000344_.«a20», KzLaw.Acts.Z020000344_.«a21», KzLaw.Acts.Z020000344_.«a22»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000344_
