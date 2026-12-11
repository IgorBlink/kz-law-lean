import KzLaw.Acts.Z970000130_.S0

/-! О системе местных представительных органов в условиях изменений в административно-территориальном устройстве Республики Казахстан (law, 1997-06-19); consolidated text as captured 2025-05-23:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-21/segments/1746990722722.54/warc/CC-MAIN-20250523194917-20250523224917-00147.warc.gz -/

namespace KzLaw.Acts.Z970000130_
open KzLaw

noncomputable def act : Act := ⟨"Z970000130_", .inForce, [KzLaw.Acts.Z970000130_.«a1», KzLaw.Acts.Z970000130_.«a2», KzLaw.Acts.Z970000130_.«a3»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z970000130_
