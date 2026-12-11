import KzLaw.Acts.Z920002600_.S0

/-! О социальной защите гpаждан, постpадавших вследствие экологического бедствия в Пpиаpалье (law, 1992-06-30); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951904.31/warc/CC-MAIN-20260717103357-20260717133357-00369.warc.gz -/

namespace KzLaw.Acts.Z920002600_
open KzLaw

noncomputable def act : Act := ⟨"Z920002600_", .inForce, [KzLaw.Acts.Z920002600_.«a1», KzLaw.Acts.Z920002600_.«a2», KzLaw.Acts.Z920002600_.«a3», KzLaw.Acts.Z920002600_.«a4», KzLaw.Acts.Z920002600_.«a5», KzLaw.Acts.Z920002600_.«a6», KzLaw.Acts.Z920002600_.«a7», KzLaw.Acts.Z920002600_.«a8», KzLaw.Acts.Z920002600_.«a9», KzLaw.Acts.Z920002600_.«a10», KzLaw.Acts.Z920002600_.«a10-1», KzLaw.Acts.Z920002600_.«a11», KzLaw.Acts.Z920002600_.«a12», KzLaw.Acts.Z920002600_.«a13», KzLaw.Acts.Z920002600_.«a14», KzLaw.Acts.Z920002600_.«a15», KzLaw.Acts.Z920002600_.«a16», KzLaw.Acts.Z920002600_.«a17», KzLaw.Acts.Z920002600_.«a18», KzLaw.Acts.Z920002600_.«a19», KzLaw.Acts.Z920002600_.«a20», KzLaw.Acts.Z920002600_.«a21», KzLaw.Acts.Z920002600_.«a22», KzLaw.Acts.Z920002600_.«a23», KzLaw.Acts.Z920002600_.«a24»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z920002600_
