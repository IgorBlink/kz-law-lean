import KzLaw.Acts.Z980000258_.S0

/-! Об особом статусе города Алматы (law, 1998-07-01); consolidated text as captured 2026-04-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775805909603.95/warc/CC-MAIN-20260420052925-20260420082925-00678.warc.gz -/

namespace KzLaw.Acts.Z980000258_
open KzLaw

noncomputable def act : Act := ⟨"Z980000258_", .inForce, [KzLaw.Acts.Z980000258_.«a1», KzLaw.Acts.Z980000258_.«a1-1», KzLaw.Acts.Z980000258_.«a2», KzLaw.Acts.Z980000258_.«a2-1», KzLaw.Acts.Z980000258_.«a3», KzLaw.Acts.Z980000258_.«a4», KzLaw.Acts.Z980000258_.«a4-1», KzLaw.Acts.Z980000258_.«a4-2», KzLaw.Acts.Z980000258_.«a4-3», KzLaw.Acts.Z980000258_.«a5», KzLaw.Acts.Z980000258_.«a6», KzLaw.Acts.Z980000258_.«a7», KzLaw.Acts.Z980000258_.«a8»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000258_
