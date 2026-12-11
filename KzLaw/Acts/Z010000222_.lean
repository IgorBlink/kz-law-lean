import KzLaw.Acts.Z010000222_.S0

/-! О Государственной премии мира и прогресса Первого Президента Республики Казахстан – Елбасы (law, 2001-07-05); consolidated text as captured 2025-08-04:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-33/segments/1754151279789.28/warc/CC-MAIN-20250804114251-20250804144251-00859.warc.gz -/

namespace KzLaw.Acts.Z010000222_
open KzLaw

noncomputable def act : Act := ⟨"Z010000222_", .inForce, [KzLaw.Acts.Z010000222_.«a1», KzLaw.Acts.Z010000222_.«a2», KzLaw.Acts.Z010000222_.«a3», KzLaw.Acts.Z010000222_.«a4», KzLaw.Acts.Z010000222_.«a5»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000222_
