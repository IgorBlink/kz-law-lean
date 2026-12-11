import KzLaw.Acts.Z2300000030.S0

/-! Об общественном контроле (law, 2023-10-02); consolidated text as captured 2026-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385258.30/warc/CC-MAIN-20260809184318-20260809214318-00699.warc.gz -/

namespace KzLaw.Acts.Z2300000030
open KzLaw

noncomputable def act : Act := ⟨"Z2300000030", .inForce, [KzLaw.Acts.Z2300000030.«a1», KzLaw.Acts.Z2300000030.«a2», KzLaw.Acts.Z2300000030.«a3», KzLaw.Acts.Z2300000030.«a4», KzLaw.Acts.Z2300000030.«a5», KzLaw.Acts.Z2300000030.«a6», KzLaw.Acts.Z2300000030.«a7», KzLaw.Acts.Z2300000030.«a8», KzLaw.Acts.Z2300000030.«a9», KzLaw.Acts.Z2300000030.«a10», KzLaw.Acts.Z2300000030.«a11», KzLaw.Acts.Z2300000030.«a12», KzLaw.Acts.Z2300000030.«a13», KzLaw.Acts.Z2300000030.«a14», KzLaw.Acts.Z2300000030.«a15», KzLaw.Acts.Z2300000030.«a16»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2300000030
