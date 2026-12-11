import KzLaw.Acts.Z1800000178.S0

/-! О Совете Безопасности Республики Казахстан (law, 2018-07-05); consolidated text as captured 2025-12-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-51/segments/1764871307388.16/warc/CC-MAIN-20251209095415-20251209125415-00574.warc.gz -/

namespace KzLaw.Acts.Z1800000178
open KzLaw

noncomputable def act : Act := ⟨"Z1800000178", .inForce, [KzLaw.Acts.Z1800000178.«a1», KzLaw.Acts.Z1800000178.«a2», KzLaw.Acts.Z1800000178.«a3», KzLaw.Acts.Z1800000178.«a4», KzLaw.Acts.Z1800000178.«a5», KzLaw.Acts.Z1800000178.«a6», KzLaw.Acts.Z1800000178.«a7», KzLaw.Acts.Z1800000178.«a8», KzLaw.Acts.Z1800000178.«a9»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1800000178
