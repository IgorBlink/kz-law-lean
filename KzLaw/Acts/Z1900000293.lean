import KzLaw.Acts.Z1900000293.S0

/-! О статусе педагога (law, 2019-12-27); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951950.16/warc/CC-MAIN-20260717225202-20260718015202-00777.warc.gz -/

namespace KzLaw.Acts.Z1900000293
open KzLaw

noncomputable def act : Act := ⟨"Z1900000293", .inForce, [KzLaw.Acts.Z1900000293.«a1», KzLaw.Acts.Z1900000293.«a2», KzLaw.Acts.Z1900000293.«a3», KzLaw.Acts.Z1900000293.«a3-1», KzLaw.Acts.Z1900000293.«a4», KzLaw.Acts.Z1900000293.«a5», KzLaw.Acts.Z1900000293.«a6», KzLaw.Acts.Z1900000293.«a7», KzLaw.Acts.Z1900000293.«a8», KzLaw.Acts.Z1900000293.«a9», KzLaw.Acts.Z1900000293.«a10», KzLaw.Acts.Z1900000293.«a11», KzLaw.Acts.Z1900000293.«a12», KzLaw.Acts.Z1900000293.«a13», KzLaw.Acts.Z1900000293.«a14», KzLaw.Acts.Z1900000293.«a15», KzLaw.Acts.Z1900000293.«a16», KzLaw.Acts.Z1900000293.«a17», KzLaw.Acts.Z1900000293.«a18», KzLaw.Acts.Z1900000293.«a19», KzLaw.Acts.Z1900000293.«a20», KzLaw.Acts.Z1900000293.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1900000293
