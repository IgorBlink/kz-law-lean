import KzLaw.Acts.Z2000000396.S0

/-! О техническом регулировании (law, 2020-12-30); consolidated text as captured 2026-03-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-12/segments/1772687278259.60/warc/CC-MAIN-20260312124909-20260312154909-00834.warc.gz -/

namespace KzLaw.Acts.Z2000000396
open KzLaw

noncomputable def act : Act := ⟨"Z2000000396", .inForce, [KzLaw.Acts.Z2000000396.«a1», KzLaw.Acts.Z2000000396.«a2», KzLaw.Acts.Z2000000396.«a3», KzLaw.Acts.Z2000000396.«a4», KzLaw.Acts.Z2000000396.«a5», KzLaw.Acts.Z2000000396.«a6», KzLaw.Acts.Z2000000396.«a7», KzLaw.Acts.Z2000000396.«a8», KzLaw.Acts.Z2000000396.«a9», KzLaw.Acts.Z2000000396.«a10», KzLaw.Acts.Z2000000396.«a11», KzLaw.Acts.Z2000000396.«a12», KzLaw.Acts.Z2000000396.«a13», KzLaw.Acts.Z2000000396.«a14», KzLaw.Acts.Z2000000396.«a15», KzLaw.Acts.Z2000000396.«a16», KzLaw.Acts.Z2000000396.«a17», KzLaw.Acts.Z2000000396.«a18», KzLaw.Acts.Z2000000396.«a19», KzLaw.Acts.Z2000000396.«a20», KzLaw.Acts.Z2000000396.«a21», KzLaw.Acts.Z2000000396.«a22», KzLaw.Acts.Z2000000396.«a23», KzLaw.Acts.Z2000000396.«a24», KzLaw.Acts.Z2000000396.«a25», KzLaw.Acts.Z2000000396.«a26», KzLaw.Acts.Z2000000396.«a27», KzLaw.Acts.Z2000000396.«a28», KzLaw.Acts.Z2000000396.«a29», KzLaw.Acts.Z2000000396.«a30», KzLaw.Acts.Z2000000396.«a31», KzLaw.Acts.Z2000000396.«a32», KzLaw.Acts.Z2000000396.«a33», KzLaw.Acts.Z2000000396.«a34», KzLaw.Acts.Z2000000396.«a35», KzLaw.Acts.Z2000000396.«a36», KzLaw.Acts.Z2000000396.«a37», KzLaw.Acts.Z2000000396.«a38», KzLaw.Acts.Z2000000396.«a39», KzLaw.Acts.Z2000000396.«a40», KzLaw.Acts.Z2000000396.«a41», KzLaw.Acts.Z2000000396.«a42», KzLaw.Acts.Z2000000396.«a43», KzLaw.Acts.Z2000000396.«a44», KzLaw.Acts.Z2000000396.«a45», KzLaw.Acts.Z2000000396.«a46», KzLaw.Acts.Z2000000396.«a47», KzLaw.Acts.Z2000000396.«a48»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2000000396
