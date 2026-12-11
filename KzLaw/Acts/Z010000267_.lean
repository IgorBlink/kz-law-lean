import KzLaw.Acts.Z010000267_.S0

/-! О праздниках в Республике Казахстан (law, 2001-12-13); consolidated text as captured 2026-07-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951123.52/warc/CC-MAIN-20260710070534-20260710100534-00858.warc.gz -/

namespace KzLaw.Acts.Z010000267_
open KzLaw

noncomputable def act : Act := ⟨"Z010000267_", .inForce, [KzLaw.Acts.Z010000267_.«a1», KzLaw.Acts.Z010000267_.«a2», KzLaw.Acts.Z010000267_.«a3», KzLaw.Acts.Z010000267_.«a4», KzLaw.Acts.Z010000267_.«a5», KzLaw.Acts.Z010000267_.«a6»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000267_
