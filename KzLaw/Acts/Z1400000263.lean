import KzLaw.Acts.Z1400000263.S0

/-! Об официальной помощи развитию (law, 2014-12-10); consolidated text as captured 2026-06-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687573381.9/warc/CC-MAIN-20260615163408-20260615193408-00407.warc.gz -/

namespace KzLaw.Acts.Z1400000263
open KzLaw

noncomputable def act : Act := ⟨"Z1400000263", .inForce, [KzLaw.Acts.Z1400000263.«a1», KzLaw.Acts.Z1400000263.«a2», KzLaw.Acts.Z1400000263.«a3», KzLaw.Acts.Z1400000263.«a4», KzLaw.Acts.Z1400000263.«a5», KzLaw.Acts.Z1400000263.«a6», KzLaw.Acts.Z1400000263.«a7», KzLaw.Acts.Z1400000263.«a8», KzLaw.Acts.Z1400000263.«a9», KzLaw.Acts.Z1400000263.«a10», KzLaw.Acts.Z1400000263.«a11», KzLaw.Acts.Z1400000263.«a12», KzLaw.Acts.Z1400000263.«a13», KzLaw.Acts.Z1400000263.«a14», KzLaw.Acts.Z1400000263.«a15», KzLaw.Acts.Z1400000263.«a16»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1400000263
