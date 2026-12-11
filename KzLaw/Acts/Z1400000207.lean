import KzLaw.Acts.Z1400000207.S0

/-! Об инновационном кластере \"Астана Хаб (law, 2014-06-10); consolidated text as captured 2026-06-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687864556.88/warc/CC-MAIN-20260617214645-20260618004645-00840.warc.gz -/

namespace KzLaw.Acts.Z1400000207
open KzLaw

noncomputable def act : Act := ⟨"Z1400000207", .inForce, [KzLaw.Acts.Z1400000207.«a1», KzLaw.Acts.Z1400000207.«a2», KzLaw.Acts.Z1400000207.«a3», KzLaw.Acts.Z1400000207.«a4», KzLaw.Acts.Z1400000207.«a5», KzLaw.Acts.Z1400000207.«a6», KzLaw.Acts.Z1400000207.«a7», KzLaw.Acts.Z1400000207.«a7-1», KzLaw.Acts.Z1400000207.«a8», KzLaw.Acts.Z1400000207.«a8-1», KzLaw.Acts.Z1400000207.«a9», KzLaw.Acts.Z1400000207.«a10», KzLaw.Acts.Z1400000207.«a11», KzLaw.Acts.Z1400000207.«a12», KzLaw.Acts.Z1400000207.«a13», KzLaw.Acts.Z1400000207.«a14»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1400000207
