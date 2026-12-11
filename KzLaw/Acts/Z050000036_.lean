import KzLaw.Acts.Z050000036_.S0

/-! О государственном социальном заказе, государственном заказе на реализацию стратегического партнерства, грантах и премиях для неправительственных организаций в Республике Казахстан (law, 2005-04-12); consolidated text as captured 2026-08-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091677317.76/warc/CC-MAIN-20260818072149-20260818102149-00454.warc.gz -/

namespace KzLaw.Acts.Z050000036_
open KzLaw

noncomputable def act : Act := ⟨"Z050000036_", .inForce, [KzLaw.Acts.Z050000036_.«a1», KzLaw.Acts.Z050000036_.«a2», KzLaw.Acts.Z050000036_.«a3», KzLaw.Acts.Z050000036_.«a4», KzLaw.Acts.Z050000036_.«a4-1», KzLaw.Acts.Z050000036_.«a4-2», KzLaw.Acts.Z050000036_.«a4-3», KzLaw.Acts.Z050000036_.«a5», KzLaw.Acts.Z050000036_.«a5-1», KzLaw.Acts.Z050000036_.«a6», KzLaw.Acts.Z050000036_.«a6-1», KzLaw.Acts.Z050000036_.«a6-2», KzLaw.Acts.Z050000036_.«a6-3», KzLaw.Acts.Z050000036_.«a6-4», KzLaw.Acts.Z050000036_.«a6-5», KzLaw.Acts.Z050000036_.«a7», KzLaw.Acts.Z050000036_.«a8», KzLaw.Acts.Z050000036_.«a9», KzLaw.Acts.Z050000036_.«a10»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z050000036_
