import KzLaw.Acts.Z1300000067.S0

/-! О Государственной образовательной накопительной системе (law, 2013-01-14); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699814.51/warc/CC-MAIN-20260908144316-20260908174316-00919.warc.gz -/

namespace KzLaw.Acts.Z1300000067
open KzLaw

noncomputable def act : Act := ⟨"Z1300000067", .inForce, [KzLaw.Acts.Z1300000067.«a1», KzLaw.Acts.Z1300000067.«a2», KzLaw.Acts.Z1300000067.«a3», KzLaw.Acts.Z1300000067.«a4», KzLaw.Acts.Z1300000067.«a5», KzLaw.Acts.Z1300000067.«a6», KzLaw.Acts.Z1300000067.«a7», KzLaw.Acts.Z1300000067.«a8», KzLaw.Acts.Z1300000067.«a9», KzLaw.Acts.Z1300000067.«a10», KzLaw.Acts.Z1300000067.«a11», KzLaw.Acts.Z1300000067.«a11-1», KzLaw.Acts.Z1300000067.«a12», KzLaw.Acts.Z1300000067.«a13», KzLaw.Acts.Z1300000067.«a14», KzLaw.Acts.Z1300000067.«a14-1», KzLaw.Acts.Z1300000067.«a14-2», KzLaw.Acts.Z1300000067.«a14-3», KzLaw.Acts.Z1300000067.«a15», KzLaw.Acts.Z1300000067.«a16», KzLaw.Acts.Z1300000067.«a17», KzLaw.Acts.Z1300000067.«a18», KzLaw.Acts.Z1300000067.«a18-1», KzLaw.Acts.Z1300000067.«a19», KzLaw.Acts.Z1300000067.«a20»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1300000067
