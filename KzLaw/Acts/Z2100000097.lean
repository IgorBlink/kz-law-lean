import KzLaw.Acts.Z2100000097.S0

/-! Об ответственном обращении с животными (law, 2021-12-30); consolidated text as captured 2026-06-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687573381.9/warc/CC-MAIN-20260615163408-20260615193408-00522.warc.gz -/

namespace KzLaw.Acts.Z2100000097
open KzLaw

noncomputable def act : Act := ⟨"Z2100000097", .inForce, [KzLaw.Acts.Z2100000097.«a1», KzLaw.Acts.Z2100000097.«a2», KzLaw.Acts.Z2100000097.«a3», KzLaw.Acts.Z2100000097.«a4», KzLaw.Acts.Z2100000097.«a5», KzLaw.Acts.Z2100000097.«a6», KzLaw.Acts.Z2100000097.«a7», KzLaw.Acts.Z2100000097.«a8», KzLaw.Acts.Z2100000097.«a9», KzLaw.Acts.Z2100000097.«a10», KzLaw.Acts.Z2100000097.«a11», KzLaw.Acts.Z2100000097.«a12», KzLaw.Acts.Z2100000097.«a13», KzLaw.Acts.Z2100000097.«a14», KzLaw.Acts.Z2100000097.«a15», KzLaw.Acts.Z2100000097.«a16», KzLaw.Acts.Z2100000097.«a17», KzLaw.Acts.Z2100000097.«a18», KzLaw.Acts.Z2100000097.«a19», KzLaw.Acts.Z2100000097.«a20», KzLaw.Acts.Z2100000097.«a21», KzLaw.Acts.Z2100000097.«a22», KzLaw.Acts.Z2100000097.«a23», KzLaw.Acts.Z2100000097.«a24», KzLaw.Acts.Z2100000097.«a25», KzLaw.Acts.Z2100000097.«a26», KzLaw.Acts.Z2100000097.«a27», KzLaw.Acts.Z2100000097.«a28», KzLaw.Acts.Z2100000097.«a29», KzLaw.Acts.Z2100000097.«a30», KzLaw.Acts.Z2100000097.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2100000097
