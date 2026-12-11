import KzLaw.Acts.Z2100000047.S0

/-! О закупках отдельных субъектов квазигосударственного сектора (law, 2021-06-08); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699862.16/warc/CC-MAIN-20260909120442-20260909150442-00982.warc.gz -/

namespace KzLaw.Acts.Z2100000047
open KzLaw

noncomputable def act : Act := ⟨"Z2100000047", .inForce, [KzLaw.Acts.Z2100000047.«a1», KzLaw.Acts.Z2100000047.«a1-1», KzLaw.Acts.Z2100000047.«a2», KzLaw.Acts.Z2100000047.«a3», KzLaw.Acts.Z2100000047.«a4», KzLaw.Acts.Z2100000047.«a5», KzLaw.Acts.Z2100000047.«a6», KzLaw.Acts.Z2100000047.«a7», KzLaw.Acts.Z2100000047.«a8», KzLaw.Acts.Z2100000047.«a9», KzLaw.Acts.Z2100000047.«a10», KzLaw.Acts.Z2100000047.«a11», KzLaw.Acts.Z2100000047.«a12», KzLaw.Acts.Z2100000047.«a13», KzLaw.Acts.Z2100000047.«a14», KzLaw.Acts.Z2100000047.«a15», KzLaw.Acts.Z2100000047.«a16», KzLaw.Acts.Z2100000047.«a17», KzLaw.Acts.Z2100000047.«a18», KzLaw.Acts.Z2100000047.«a19»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2100000047
