import KzLaw.Acts.Z2300000016.S0

/-! О Семипалатинской зоне ядерной безопасности (law, 2023-07-05); consolidated text as captured 2026-05-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213679103.88/warc/CC-MAIN-20260518022707-20260518052707-00643.warc.gz -/

namespace KzLaw.Acts.Z2300000016
open KzLaw

noncomputable def act : Act := ⟨"Z2300000016", .inForce, [KzLaw.Acts.Z2300000016.«a1», KzLaw.Acts.Z2300000016.«a2», KzLaw.Acts.Z2300000016.«a3», KzLaw.Acts.Z2300000016.«a4», KzLaw.Acts.Z2300000016.«a5», KzLaw.Acts.Z2300000016.«a6», KzLaw.Acts.Z2300000016.«a7», KzLaw.Acts.Z2300000016.«a8», KzLaw.Acts.Z2300000016.«a9», KzLaw.Acts.Z2300000016.«a10», KzLaw.Acts.Z2300000016.«a11», KzLaw.Acts.Z2300000016.«a12», KzLaw.Acts.Z2300000016.«a13», KzLaw.Acts.Z2300000016.«a14»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2300000016
