import KzLaw.Acts.Z1600000042.S0

/-! О волонтерской деятельности (law, 2016-12-30); consolidated text as captured 2026-07-11:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951512.38/warc/CC-MAIN-20260711164730-20260711194730-00144.warc.gz -/

namespace KzLaw.Acts.Z1600000042
open KzLaw

noncomputable def act : Act := ⟨"Z1600000042", .inForce, [KzLaw.Acts.Z1600000042.«a1», KzLaw.Acts.Z1600000042.«a2», KzLaw.Acts.Z1600000042.«a3», KzLaw.Acts.Z1600000042.«a4», KzLaw.Acts.Z1600000042.«a5», KzLaw.Acts.Z1600000042.«a6», KzLaw.Acts.Z1600000042.«a6-1», KzLaw.Acts.Z1600000042.«a7», KzLaw.Acts.Z1600000042.«a8», KzLaw.Acts.Z1600000042.«a9», KzLaw.Acts.Z1600000042.«a10», KzLaw.Acts.Z1600000042.«a11», KzLaw.Acts.Z1600000042.«a12», KzLaw.Acts.Z1600000042.«a13», KzLaw.Acts.Z1600000042.«a14», KzLaw.Acts.Z1600000042.«a15», KzLaw.Acts.Z1600000042.«a16», KzLaw.Acts.Z1600000042.«a17», KzLaw.Acts.Z1600000042.«a18», KzLaw.Acts.Z1600000042.«a19»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000042
