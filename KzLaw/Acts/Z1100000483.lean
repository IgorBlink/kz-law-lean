import KzLaw.Acts.Z1100000483.S0

/-! О религиозной деятельности и религиозных объединениях (law, 2011-10-11); consolidated text as captured 2026-09-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699737.33/warc/CC-MAIN-20260907142525-20260907172525-00836.warc.gz -/

namespace KzLaw.Acts.Z1100000483
open KzLaw

noncomputable def act : Act := ⟨"Z1100000483", .inForce, [KzLaw.Acts.Z1100000483.«a1», KzLaw.Acts.Z1100000483.«a1-1», KzLaw.Acts.Z1100000483.«a2», KzLaw.Acts.Z1100000483.«a3», KzLaw.Acts.Z1100000483.«a4», KzLaw.Acts.Z1100000483.«a5», KzLaw.Acts.Z1100000483.«a6», KzLaw.Acts.Z1100000483.«a7», KzLaw.Acts.Z1100000483.«a7-1», KzLaw.Acts.Z1100000483.«a8», KzLaw.Acts.Z1100000483.«a9», KzLaw.Acts.Z1100000483.«a10», KzLaw.Acts.Z1100000483.«a11», KzLaw.Acts.Z1100000483.«a12», KzLaw.Acts.Z1100000483.«a13», KzLaw.Acts.Z1100000483.«a14», KzLaw.Acts.Z1100000483.«a15», KzLaw.Acts.Z1100000483.«a16», KzLaw.Acts.Z1100000483.«a17», KzLaw.Acts.Z1100000483.«a18», KzLaw.Acts.Z1100000483.«a19», KzLaw.Acts.Z1100000483.«a20», KzLaw.Acts.Z1100000483.«a21», KzLaw.Acts.Z1100000483.«a22», KzLaw.Acts.Z1100000483.«a23», KzLaw.Acts.Z1100000483.«a24», KzLaw.Acts.Z1100000483.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1100000483
