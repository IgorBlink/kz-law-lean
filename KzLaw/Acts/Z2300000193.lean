import KzLaw.Acts.Z2300000193.S0

/-! О цифровых активах в Республике Казахстан (law, 2023-02-06); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699862.16/warc/CC-MAIN-20260909120442-20260909150442-00849.warc.gz -/

namespace KzLaw.Acts.Z2300000193
open KzLaw

noncomputable def act : Act := ⟨"Z2300000193", .inForce, [KzLaw.Acts.Z2300000193.«a1», KzLaw.Acts.Z2300000193.«a2», KzLaw.Acts.Z2300000193.«a3», KzLaw.Acts.Z2300000193.«a4», KzLaw.Acts.Z2300000193.«a5», KzLaw.Acts.Z2300000193.«a6», KzLaw.Acts.Z2300000193.«a7», KzLaw.Acts.Z2300000193.«a8», KzLaw.Acts.Z2300000193.«a9», KzLaw.Acts.Z2300000193.«a10», KzLaw.Acts.Z2300000193.«a11», KzLaw.Acts.Z2300000193.«a11-1», KzLaw.Acts.Z2300000193.«a12», KzLaw.Acts.Z2300000193.«a12-1», KzLaw.Acts.Z2300000193.«a12-2», KzLaw.Acts.Z2300000193.«a12-3», KzLaw.Acts.Z2300000193.«a12-4», KzLaw.Acts.Z2300000193.«a12-5», KzLaw.Acts.Z2300000193.«a12-6», KzLaw.Acts.Z2300000193.«a13», KzLaw.Acts.Z2300000193.«a14»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2300000193
