import KzLaw.Acts.Z000000085_.S0

/-! Об охранной деятельности (law, 2000-10-19); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699862.16/warc/CC-MAIN-20260909120442-20260909150442-00951.warc.gz -/

namespace KzLaw.Acts.Z000000085_
open KzLaw

noncomputable def act : Act := ⟨"Z000000085_", .inForce, [KzLaw.Acts.Z000000085_.«a1», KzLaw.Acts.Z000000085_.«a1-1», KzLaw.Acts.Z000000085_.«a2», KzLaw.Acts.Z000000085_.«a3», KzLaw.Acts.Z000000085_.«a4», KzLaw.Acts.Z000000085_.«a5», KzLaw.Acts.Z000000085_.«a6», KzLaw.Acts.Z000000085_.«a7», KzLaw.Acts.Z000000085_.«a8», KzLaw.Acts.Z000000085_.«a9», KzLaw.Acts.Z000000085_.«a10», KzLaw.Acts.Z000000085_.«a10-1», KzLaw.Acts.Z000000085_.«a11», KzLaw.Acts.Z000000085_.«a12», KzLaw.Acts.Z000000085_.«a13», KzLaw.Acts.Z000000085_.«a13-1», KzLaw.Acts.Z000000085_.«a14», KzLaw.Acts.Z000000085_.«a15», KzLaw.Acts.Z000000085_.«a15-1», KzLaw.Acts.Z000000085_.«a15-2», KzLaw.Acts.Z000000085_.«a16», KzLaw.Acts.Z000000085_.«a17», KzLaw.Acts.Z000000085_.«a17-1», KzLaw.Acts.Z000000085_.«a18», KzLaw.Acts.Z000000085_.«a19», KzLaw.Acts.Z000000085_.«a20», KzLaw.Acts.Z000000085_.«a21», KzLaw.Acts.Z000000085_.«a22», KzLaw.Acts.Z000000085_.«a23»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z000000085_
