import KzLaw.Acts.Z1500000438.S0

/-! О Международном финансовом центре \"Астана\ (constitutional-law, 2015-12-07); consolidated text as captured 2026-08-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385953.65/warc/CC-MAIN-20260816062741-20260816092741-00393.warc.gz -/

namespace KzLaw.Acts.Z1500000438
open KzLaw

noncomputable def act : Act := ⟨"Z1500000438", .inForce, [KzLaw.Acts.Z1500000438.«a1», KzLaw.Acts.Z1500000438.«a2», KzLaw.Acts.Z1500000438.«a3», KzLaw.Acts.Z1500000438.«a4», KzLaw.Acts.Z1500000438.«a4-1», KzLaw.Acts.Z1500000438.«a5», KzLaw.Acts.Z1500000438.«a5-1», KzLaw.Acts.Z1500000438.«a6», KzLaw.Acts.Z1500000438.«a7», KzLaw.Acts.Z1500000438.«a8», KzLaw.Acts.Z1500000438.«a9», KzLaw.Acts.Z1500000438.«a10», KzLaw.Acts.Z1500000438.«a10-1», KzLaw.Acts.Z1500000438.«a11», KzLaw.Acts.Z1500000438.«a12», KzLaw.Acts.Z1500000438.«a13», KzLaw.Acts.Z1500000438.«a14», KzLaw.Acts.Z1500000438.«a15», KzLaw.Acts.Z1500000438.«a16», KzLaw.Acts.Z1500000438.«a17», KzLaw.Acts.Z1500000438.«a18», KzLaw.Acts.Z1500000438.«a19», KzLaw.Acts.Z1500000438.«a20», KzLaw.Acts.Z1500000438.«a21», KzLaw.Acts.Z1500000438.«a22»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000438
