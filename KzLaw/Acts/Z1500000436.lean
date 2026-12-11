import KzLaw.Acts.Z1500000436.S0

/-! О Высшем Судебном Совете Республики Казахстан (law, 2015-12-04); consolidated text as captured 2026-08-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091674763.85/warc/CC-MAIN-20260817221418-20260818011418-00391.warc.gz -/

namespace KzLaw.Acts.Z1500000436
open KzLaw

noncomputable def act : Act := ⟨"Z1500000436", .inForce, [KzLaw.Acts.Z1500000436.«a1», KzLaw.Acts.Z1500000436.«a2», KzLaw.Acts.Z1500000436.«a3», KzLaw.Acts.Z1500000436.«a4», KzLaw.Acts.Z1500000436.«a5», KzLaw.Acts.Z1500000436.«a6», KzLaw.Acts.Z1500000436.«a7», KzLaw.Acts.Z1500000436.«a8», KzLaw.Acts.Z1500000436.«a9», KzLaw.Acts.Z1500000436.«a10», KzLaw.Acts.Z1500000436.«a11», KzLaw.Acts.Z1500000436.«a12», KzLaw.Acts.Z1500000436.«a13», KzLaw.Acts.Z1500000436.«a14», KzLaw.Acts.Z1500000436.«a15», KzLaw.Acts.Z1500000436.«a16», KzLaw.Acts.Z1500000436.«a17», KzLaw.Acts.Z1500000436.«a18», KzLaw.Acts.Z1500000436.«a19», KzLaw.Acts.Z1500000436.«a20», KzLaw.Acts.Z1500000436.«a21», KzLaw.Acts.Z1500000436.«a22», KzLaw.Acts.Z1500000436.«a23», KzLaw.Acts.Z1500000436.«a24», KzLaw.Acts.Z1500000436.«a25», KzLaw.Acts.Z1500000436.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000436
