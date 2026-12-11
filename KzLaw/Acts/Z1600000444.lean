import KzLaw.Acts.Z1600000444.S0

/-! О драгоценных металлах и драгоценных камнях (law, 2016-01-14); consolidated text as captured 2026-08-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091677317.76/warc/CC-MAIN-20260818072149-20260818102149-00990.warc.gz -/

namespace KzLaw.Acts.Z1600000444
open KzLaw

noncomputable def act : Act := ⟨"Z1600000444", .inForce, [KzLaw.Acts.Z1600000444.«a1», KzLaw.Acts.Z1600000444.«a2», KzLaw.Acts.Z1600000444.«a3», KzLaw.Acts.Z1600000444.«a4», KzLaw.Acts.Z1600000444.«a5», KzLaw.Acts.Z1600000444.«a6», KzLaw.Acts.Z1600000444.«a7», KzLaw.Acts.Z1600000444.«a8», KzLaw.Acts.Z1600000444.«a9», KzLaw.Acts.Z1600000444.«a10», KzLaw.Acts.Z1600000444.«a11», KzLaw.Acts.Z1600000444.«a12», KzLaw.Acts.Z1600000444.«a13», KzLaw.Acts.Z1600000444.«a14», KzLaw.Acts.Z1600000444.«a15»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000444
