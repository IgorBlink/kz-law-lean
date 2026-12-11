import KzLaw.Acts.Z1600000495.S0

/-! О лотереях и лотерейной деятельности (law, 2016-04-09); consolidated text as captured 2026-07-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951784.77/warc/CC-MAIN-20260716035414-20260716065414-00761.warc.gz -/

namespace KzLaw.Acts.Z1600000495
open KzLaw

noncomputable def act : Act := ⟨"Z1600000495", .inForce, [KzLaw.Acts.Z1600000495.«a1», KzLaw.Acts.Z1600000495.«a1-1», KzLaw.Acts.Z1600000495.«a2», KzLaw.Acts.Z1600000495.«a3», KzLaw.Acts.Z1600000495.«a4», KzLaw.Acts.Z1600000495.«a5», KzLaw.Acts.Z1600000495.«a6», KzLaw.Acts.Z1600000495.«a7», KzLaw.Acts.Z1600000495.«a8», KzLaw.Acts.Z1600000495.«a8-1», KzLaw.Acts.Z1600000495.«a9», KzLaw.Acts.Z1600000495.«a10», KzLaw.Acts.Z1600000495.«a11», KzLaw.Acts.Z1600000495.«a12», KzLaw.Acts.Z1600000495.«a12-1», KzLaw.Acts.Z1600000495.«a13», KzLaw.Acts.Z1600000495.«a14», KzLaw.Acts.Z1600000495.«a15», KzLaw.Acts.Z1600000495.«a16», KzLaw.Acts.Z1600000495.«a17», KzLaw.Acts.Z1600000495.«a18»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000495
