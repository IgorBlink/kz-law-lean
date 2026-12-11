import KzLaw.Acts.Z910003900_.S0

/-! Об изменении наименования Казахской Советской Социалистической Республики (law, ); consolidated text as captured 2024-09-11:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2024-38/segments/1725700651383.5/warc/CC-MAIN-20240911084051-20240911114051-00478.warc.gz -/

namespace KzLaw.Acts.Z910003900_
open KzLaw

noncomputable def act : Act := ⟨"Z910003900_", .inForce, [KzLaw.Acts.Z910003900_.«abody»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z910003900_
