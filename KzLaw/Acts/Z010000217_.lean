import KzLaw.Acts.Z010000217_.S0

/-! О правовой охране топологий интегральных микросхем (law, 2001-06-29); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699814.51/warc/CC-MAIN-20260908144316-20260908174316-00053.warc.gz -/

namespace KzLaw.Acts.Z010000217_
open KzLaw

noncomputable def act : Act := ⟨"Z010000217_", .inForce, [KzLaw.Acts.Z010000217_.«a1», KzLaw.Acts.Z010000217_.«a2», KzLaw.Acts.Z010000217_.«a3», KzLaw.Acts.Z010000217_.«a4», KzLaw.Acts.Z010000217_.«a4-1», KzLaw.Acts.Z010000217_.«a5», KzLaw.Acts.Z010000217_.«a6», KzLaw.Acts.Z010000217_.«a7», KzLaw.Acts.Z010000217_.«a8», KzLaw.Acts.Z010000217_.«a9», KzLaw.Acts.Z010000217_.«a10», KzLaw.Acts.Z010000217_.«a11», KzLaw.Acts.Z010000217_.«a12», KzLaw.Acts.Z010000217_.«a13», KzLaw.Acts.Z010000217_.«a14», KzLaw.Acts.Z010000217_.«a15», KzLaw.Acts.Z010000217_.«a15-1», KzLaw.Acts.Z010000217_.«a15-2», KzLaw.Acts.Z010000217_.«a16»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000217_
