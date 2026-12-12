import KzLaw.Acts.Z1900000212.S0

/-! О кинематографии (law, 2019-01-03); consolidated text as captured 2026-07-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951123.52/warc/CC-MAIN-20260710070534-20260710100534-00143.warc.gz -/

namespace KzLaw.Acts.Z1900000212
open KzLaw

noncomputable def act : Act := ⟨"Z1900000212", .inForce, [KzLaw.Acts.Z1900000212.«a1», KzLaw.Acts.Z1900000212.«a2», KzLaw.Acts.Z1900000212.«a2-1», KzLaw.Acts.Z1900000212.«a3», KzLaw.Acts.Z1900000212.«a4», KzLaw.Acts.Z1900000212.«a5», KzLaw.Acts.Z1900000212.«a6», KzLaw.Acts.Z1900000212.«a7», KzLaw.Acts.Z1900000212.«a8», KzLaw.Acts.Z1900000212.«a9», KzLaw.Acts.Z1900000212.«a10», KzLaw.Acts.Z1900000212.«a11», KzLaw.Acts.Z1900000212.«a12», KzLaw.Acts.Z1900000212.«a13», KzLaw.Acts.Z1900000212.«a13-1», KzLaw.Acts.Z1900000212.«a14», KzLaw.Acts.Z1900000212.«a14-1», KzLaw.Acts.Z1900000212.«a16», KzLaw.Acts.Z1900000212.«a17», KzLaw.Acts.Z1900000212.«a18», KzLaw.Acts.Z1900000212.«a15»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1900000212
