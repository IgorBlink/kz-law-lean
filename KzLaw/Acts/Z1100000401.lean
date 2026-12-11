import KzLaw.Acts.Z1100000401.S0

/-! О медиации (law, 2011-01-28); consolidated text as captured 2026-07-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951950.16/warc/CC-MAIN-20260717225202-20260718015202-00586.warc.gz -/

namespace KzLaw.Acts.Z1100000401
open KzLaw

noncomputable def act : Act := ⟨"Z1100000401", .inForce, [KzLaw.Acts.Z1100000401.«a1», KzLaw.Acts.Z1100000401.«a2», KzLaw.Acts.Z1100000401.«a3», KzLaw.Acts.Z1100000401.«a4», KzLaw.Acts.Z1100000401.«a5», KzLaw.Acts.Z1100000401.«a6», KzLaw.Acts.Z1100000401.«a7», KzLaw.Acts.Z1100000401.«a8», KzLaw.Acts.Z1100000401.«a8-1», KzLaw.Acts.Z1100000401.«a9», KzLaw.Acts.Z1100000401.«a10», KzLaw.Acts.Z1100000401.«a11», KzLaw.Acts.Z1100000401.«a12», KzLaw.Acts.Z1100000401.«a13», KzLaw.Acts.Z1100000401.«a14», KzLaw.Acts.Z1100000401.«a15», KzLaw.Acts.Z1100000401.«a16», KzLaw.Acts.Z1100000401.«a17», KzLaw.Acts.Z1100000401.«a18», KzLaw.Acts.Z1100000401.«a19», KzLaw.Acts.Z1100000401.«a20», KzLaw.Acts.Z1100000401.«a21», KzLaw.Acts.Z1100000401.«a22», KzLaw.Acts.Z1100000401.«a23», KzLaw.Acts.Z1100000401.«a24», KzLaw.Acts.Z1100000401.«a25», KzLaw.Acts.Z1100000401.«a25-1», KzLaw.Acts.Z1100000401.«a26», KzLaw.Acts.Z1100000401.«a27», KzLaw.Acts.Z1100000401.«a27-1», KzLaw.Acts.Z1100000401.«a28»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1100000401
