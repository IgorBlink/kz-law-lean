import KzLaw.Acts.Z2400000106.S0

/-! О государственных закупках (law, 2024-07-01); consolidated text as captured 2026-07-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663952318.74/warc/CC-MAIN-20260720030358-20260720060358-00373.warc.gz -/

namespace KzLaw.Acts.Z2400000106
open KzLaw

noncomputable def act : Act := ⟨"Z2400000106", .inForce, [KzLaw.Acts.Z2400000106.«a1», KzLaw.Acts.Z2400000106.«a2», KzLaw.Acts.Z2400000106.«a3», KzLaw.Acts.Z2400000106.«a4», KzLaw.Acts.Z2400000106.«a5», KzLaw.Acts.Z2400000106.«a6», KzLaw.Acts.Z2400000106.«a7», KzLaw.Acts.Z2400000106.«a8», KzLaw.Acts.Z2400000106.«a9», KzLaw.Acts.Z2400000106.«a10», KzLaw.Acts.Z2400000106.«a11», KzLaw.Acts.Z2400000106.«a12», KzLaw.Acts.Z2400000106.«a13», KzLaw.Acts.Z2400000106.«a14», KzLaw.Acts.Z2400000106.«a15», KzLaw.Acts.Z2400000106.«a16», KzLaw.Acts.Z2400000106.«a17», KzLaw.Acts.Z2400000106.«a18», KzLaw.Acts.Z2400000106.«a19», KzLaw.Acts.Z2400000106.«a20», KzLaw.Acts.Z2400000106.«a21», KzLaw.Acts.Z2400000106.«a22», KzLaw.Acts.Z2400000106.«a23», KzLaw.Acts.Z2400000106.«a24», KzLaw.Acts.Z2400000106.«a25», KzLaw.Acts.Z2400000106.«a26», KzLaw.Acts.Z2400000106.«a27», KzLaw.Acts.Z2400000106.«a28», KzLaw.Acts.Z2400000106.«a29»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2400000106
