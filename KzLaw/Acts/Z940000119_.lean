import KzLaw.Acts.Z940000119_.S0

/-! О действии статей некоторых законодательных актов Республики Казахстан (law, 1994-07-12); consolidated text as captured 2025-10-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-43/segments/1759648359311.64/warc/CC-MAIN-20251015005817-20251015035817-00334.warc.gz -/

namespace KzLaw.Acts.Z940000119_
open KzLaw

noncomputable def act : Act := ⟨"Z940000119_", .inForce, [KzLaw.Acts.Z940000119_.«abody»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z940000119_
