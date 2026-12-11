import KzLaw.Acts.Z2000000322.S0

/-! О ветеранах (law, 2020-05-06); consolidated text as captured 2025-12-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-51/segments/1764871307514.38/warc/CC-MAIN-20251210133206-20251210163206-00998.warc.gz -/

namespace KzLaw.Acts.Z2000000322
open KzLaw

noncomputable def act : Act := ⟨"Z2000000322", .inForce, [KzLaw.Acts.Z2000000322.«a1», KzLaw.Acts.Z2000000322.«a2», KzLaw.Acts.Z2000000322.«a3», KzLaw.Acts.Z2000000322.«a4», KzLaw.Acts.Z2000000322.«a5», KzLaw.Acts.Z2000000322.«a6», KzLaw.Acts.Z2000000322.«a7», KzLaw.Acts.Z2000000322.«a8», KzLaw.Acts.Z2000000322.«a9», KzLaw.Acts.Z2000000322.«a10», KzLaw.Acts.Z2000000322.«a11», KzLaw.Acts.Z2000000322.«a12», KzLaw.Acts.Z2000000322.«a13», KzLaw.Acts.Z2000000322.«a14», KzLaw.Acts.Z2000000322.«a15», KzLaw.Acts.Z2000000322.«a16», KzLaw.Acts.Z2000000322.«a17», KzLaw.Acts.Z2000000322.«a18»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2000000322
