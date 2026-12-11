import KzLaw.Acts.Z1100000394.S0

/-! О статусе \"Назарбаев Университет\", \"Назарбаев Интеллектуальные школы\" и \"Назарбаев Фонд\ (law, 2011-01-19); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699897.38/warc/CC-MAIN-20260909211506-20260910001506-00907.warc.gz -/

namespace KzLaw.Acts.Z1100000394
open KzLaw

noncomputable def act : Act := ⟨"Z1100000394", .inForce, [KzLaw.Acts.Z1100000394.«a1», KzLaw.Acts.Z1100000394.«a2», KzLaw.Acts.Z1100000394.«a3», KzLaw.Acts.Z1100000394.«a4», KzLaw.Acts.Z1100000394.«a5», KzLaw.Acts.Z1100000394.«a6», KzLaw.Acts.Z1100000394.«a7», KzLaw.Acts.Z1100000394.«a8», KzLaw.Acts.Z1100000394.«a9», KzLaw.Acts.Z1100000394.«a10», KzLaw.Acts.Z1100000394.«a11», KzLaw.Acts.Z1100000394.«a12», KzLaw.Acts.Z1100000394.«a12-1», KzLaw.Acts.Z1100000394.«a12-2», KzLaw.Acts.Z1100000394.«a13»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1100000394
