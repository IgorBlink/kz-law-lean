import KzLaw.Acts.Z1700000047.S0

/-! О пастбищах (law, 2017-02-20); consolidated text as captured 2026-05-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213679103.88/warc/CC-MAIN-20260518022707-20260518052707-00334.warc.gz -/

namespace KzLaw.Acts.Z1700000047
open KzLaw

noncomputable def act : Act := ⟨"Z1700000047", .inForce, [KzLaw.Acts.Z1700000047.«a1», KzLaw.Acts.Z1700000047.«a2», KzLaw.Acts.Z1700000047.«a3», KzLaw.Acts.Z1700000047.«a3-1», KzLaw.Acts.Z1700000047.«a4», KzLaw.Acts.Z1700000047.«a5», KzLaw.Acts.Z1700000047.«a6», KzLaw.Acts.Z1700000047.«a7», KzLaw.Acts.Z1700000047.«a8», KzLaw.Acts.Z1700000047.«a9», KzLaw.Acts.Z1700000047.«a10», KzLaw.Acts.Z1700000047.«a11», KzLaw.Acts.Z1700000047.«a12», KzLaw.Acts.Z1700000047.«a13», KzLaw.Acts.Z1700000047.«a14», KzLaw.Acts.Z1700000047.«a15», KzLaw.Acts.Z1700000047.«a16», KzLaw.Acts.Z1700000047.«a16-1», KzLaw.Acts.Z1700000047.«a17», KzLaw.Acts.Z1700000047.«a17-1», KzLaw.Acts.Z1700000047.«a18»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1700000047
