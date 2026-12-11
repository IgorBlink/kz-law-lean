import KzLaw.Acts.Z1800000131.S0

/-! О Фонде компенсации потерпевшим (law, 2018-01-10); consolidated text as captured 2025-10-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-43/segments/1759648665892.58/warc/CC-MAIN-20251018062016-20251018092016-00443.warc.gz -/

namespace KzLaw.Acts.Z1800000131
open KzLaw

noncomputable def act : Act := ⟨"Z1800000131", .inForce, [KzLaw.Acts.Z1800000131.«a1», KzLaw.Acts.Z1800000131.«a2», KzLaw.Acts.Z1800000131.«a2-1», KzLaw.Acts.Z1800000131.«a3», KzLaw.Acts.Z1800000131.«a4», KzLaw.Acts.Z1800000131.«a5», KzLaw.Acts.Z1800000131.«a6», KzLaw.Acts.Z1800000131.«a7», KzLaw.Acts.Z1800000131.«a8», KzLaw.Acts.Z1800000131.«a9», KzLaw.Acts.Z1800000131.«a10», KzLaw.Acts.Z1800000131.«a11», KzLaw.Acts.Z1800000131.«a12», KzLaw.Acts.Z1800000131.«a13»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1800000131
