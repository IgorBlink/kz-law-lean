import KzLaw.Acts.Z1200000550.S0

/-! О Фонде национального благосостояния (law, 2012-02-01); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951895.57/warc/CC-MAIN-20260717072942-20260717102942-00886.warc.gz -/

namespace KzLaw.Acts.Z1200000550
open KzLaw

noncomputable def act : Act := ⟨"Z1200000550", .inForce, [KzLaw.Acts.Z1200000550.«a1», KzLaw.Acts.Z1200000550.«a2», KzLaw.Acts.Z1200000550.«a3», KzLaw.Acts.Z1200000550.«a4», KzLaw.Acts.Z1200000550.«a5», KzLaw.Acts.Z1200000550.«a6», KzLaw.Acts.Z1200000550.«a6-1», KzLaw.Acts.Z1200000550.«a7», KzLaw.Acts.Z1200000550.«a8», KzLaw.Acts.Z1200000550.«a9», KzLaw.Acts.Z1200000550.«a10», KzLaw.Acts.Z1200000550.«a11», KzLaw.Acts.Z1200000550.«a11-1», KzLaw.Acts.Z1200000550.«a12», KzLaw.Acts.Z1200000550.«a13», KzLaw.Acts.Z1200000550.«a14», KzLaw.Acts.Z1200000550.«a15», KzLaw.Acts.Z1200000550.«a16», KzLaw.Acts.Z1200000550.«a17», KzLaw.Acts.Z1200000550.«a18», KzLaw.Acts.Z1200000550.«a19», KzLaw.Acts.Z1200000550.«a20», KzLaw.Acts.Z1200000550.«a21», KzLaw.Acts.Z1200000550.«a22», KzLaw.Acts.Z1200000550.«a23», KzLaw.Acts.Z1200000550.«a24», KzLaw.Acts.Z1200000550.«a24-1», KzLaw.Acts.Z1200000550.«a25», KzLaw.Acts.Z1200000550.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1200000550
