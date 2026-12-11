import KzLaw.Acts.Z1600000038.S0

/-! О пробации (law, 2016-12-30); consolidated text as captured 2026-01-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-04/segments/1768220467618.22/warc/CC-MAIN-20260112161239-20260112191239-00119.warc.gz -/

namespace KzLaw.Acts.Z1600000038
open KzLaw

noncomputable def act : Act := ⟨"Z1600000038", .inForce, [KzLaw.Acts.Z1600000038.«a1», KzLaw.Acts.Z1600000038.«a2», KzLaw.Acts.Z1600000038.«a3», KzLaw.Acts.Z1600000038.«a4», KzLaw.Acts.Z1600000038.«a5», KzLaw.Acts.Z1600000038.«a6», KzLaw.Acts.Z1600000038.«a7», KzLaw.Acts.Z1600000038.«a8», KzLaw.Acts.Z1600000038.«a9», KzLaw.Acts.Z1600000038.«a10», KzLaw.Acts.Z1600000038.«a11», KzLaw.Acts.Z1600000038.«a12», KzLaw.Acts.Z1600000038.«a13», KzLaw.Acts.Z1600000038.«a14», KzLaw.Acts.Z1600000038.«a15», KzLaw.Acts.Z1600000038.«a16», KzLaw.Acts.Z1600000038.«a17», KzLaw.Acts.Z1600000038.«a18», KzLaw.Acts.Z1600000038.«a19», KzLaw.Acts.Z1600000038.«a20», KzLaw.Acts.Z1600000038.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000038
