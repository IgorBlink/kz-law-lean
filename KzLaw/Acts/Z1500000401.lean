import KzLaw.Acts.Z1500000401.S0

/-! О доступе к информации (law, 2015-11-16); consolidated text as captured 2026-07-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951123.52/warc/CC-MAIN-20260710070534-20260710100534-00326.warc.gz -/

namespace KzLaw.Acts.Z1500000401
open KzLaw

noncomputable def act : Act := ⟨"Z1500000401", .inForce, [KzLaw.Acts.Z1500000401.«a1», KzLaw.Acts.Z1500000401.«a2», KzLaw.Acts.Z1500000401.«a3», KzLaw.Acts.Z1500000401.«a4», KzLaw.Acts.Z1500000401.«a4-1», KzLaw.Acts.Z1500000401.«a5», KzLaw.Acts.Z1500000401.«a6», KzLaw.Acts.Z1500000401.«a6-1», KzLaw.Acts.Z1500000401.«a6-2», KzLaw.Acts.Z1500000401.«a7», KzLaw.Acts.Z1500000401.«a8», KzLaw.Acts.Z1500000401.«a9», KzLaw.Acts.Z1500000401.«a10», KzLaw.Acts.Z1500000401.«a11», KzLaw.Acts.Z1500000401.«a12», KzLaw.Acts.Z1500000401.«a13», KzLaw.Acts.Z1500000401.«a14», KzLaw.Acts.Z1500000401.«a15», KzLaw.Acts.Z1500000401.«a16», KzLaw.Acts.Z1500000401.«a17», KzLaw.Acts.Z1500000401.«a17-1», KzLaw.Acts.Z1500000401.«a17-2», KzLaw.Acts.Z1500000401.«a18», KzLaw.Acts.Z1500000401.«a19», KzLaw.Acts.Z1500000401.«a19-1», KzLaw.Acts.Z1500000401.«a20», KzLaw.Acts.Z1500000401.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000401
