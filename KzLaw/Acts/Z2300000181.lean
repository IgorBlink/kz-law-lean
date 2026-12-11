import KzLaw.Acts.Z2300000181.S0

/-! О развитии агломераций (law, 2023-01-01); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699862.16/warc/CC-MAIN-20260909120442-20260909150442-00816.warc.gz -/

namespace KzLaw.Acts.Z2300000181
open KzLaw

noncomputable def act : Act := ⟨"Z2300000181", .inForce, [KzLaw.Acts.Z2300000181.«a1», KzLaw.Acts.Z2300000181.«a2», KzLaw.Acts.Z2300000181.«a3», KzLaw.Acts.Z2300000181.«a4», KzLaw.Acts.Z2300000181.«a5», KzLaw.Acts.Z2300000181.«a6», KzLaw.Acts.Z2300000181.«a7», KzLaw.Acts.Z2300000181.«a8», KzLaw.Acts.Z2300000181.«a9», KzLaw.Acts.Z2300000181.«a10», KzLaw.Acts.Z2300000181.«a11», KzLaw.Acts.Z2300000181.«a12», KzLaw.Acts.Z2300000181.«a13», KzLaw.Acts.Z2300000181.«a14»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2300000181
