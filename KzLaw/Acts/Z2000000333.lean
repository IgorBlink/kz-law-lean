import KzLaw.Acts.Z2000000333.S0

/-! О порядке организации и проведения мирных собраний в Республике Казахстан (law, 2020-05-25); consolidated text as captured 2026-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385205.8/warc/CC-MAIN-20260809063011-20260809093011-00030.warc.gz -/

namespace KzLaw.Acts.Z2000000333
open KzLaw

noncomputable def act : Act := ⟨"Z2000000333", .inForce, [KzLaw.Acts.Z2000000333.«a1», KzLaw.Acts.Z2000000333.«a2», KzLaw.Acts.Z2000000333.«a3», KzLaw.Acts.Z2000000333.«a4», KzLaw.Acts.Z2000000333.«a5», KzLaw.Acts.Z2000000333.«a6», KzLaw.Acts.Z2000000333.«a7», KzLaw.Acts.Z2000000333.«a8», KzLaw.Acts.Z2000000333.«a9», KzLaw.Acts.Z2000000333.«a10», KzLaw.Acts.Z2000000333.«a11», KzLaw.Acts.Z2000000333.«a12», KzLaw.Acts.Z2000000333.«a13», KzLaw.Acts.Z2000000333.«a14», KzLaw.Acts.Z2000000333.«a15», KzLaw.Acts.Z2000000333.«a16», KzLaw.Acts.Z2000000333.«a17», KzLaw.Acts.Z2000000333.«a18», KzLaw.Acts.Z2000000333.«a19», KzLaw.Acts.Z2000000333.«a20», KzLaw.Acts.Z2000000333.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2000000333
