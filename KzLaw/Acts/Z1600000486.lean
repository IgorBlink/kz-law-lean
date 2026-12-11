import KzLaw.Acts.Z1600000486.S0

/-! О долевом участии в жилищном строительстве (law, 2016-04-07); consolidated text as captured 2026-04-21:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775806209489.81/warc/CC-MAIN-20260421185032-20260421215032-00116.warc.gz -/

namespace KzLaw.Acts.Z1600000486
open KzLaw

noncomputable def act : Act := ⟨"Z1600000486", .inForce, [KzLaw.Acts.Z1600000486.«a1», KzLaw.Acts.Z1600000486.«a2», KzLaw.Acts.Z1600000486.«a3», KzLaw.Acts.Z1600000486.«a4», KzLaw.Acts.Z1600000486.«a5», KzLaw.Acts.Z1600000486.«a6», KzLaw.Acts.Z1600000486.«a8-1», KzLaw.Acts.Z1600000486.«a7», KzLaw.Acts.Z1600000486.«a8», KzLaw.Acts.Z1600000486.«a9», KzLaw.Acts.Z1600000486.«a10», KzLaw.Acts.Z1600000486.«a11», KzLaw.Acts.Z1600000486.«a11-1», KzLaw.Acts.Z1600000486.«a12», KzLaw.Acts.Z1600000486.«a13», KzLaw.Acts.Z1600000486.«a14», KzLaw.Acts.Z1600000486.«a15», KzLaw.Acts.Z1600000486.«a16», KzLaw.Acts.Z1600000486.«a17», KzLaw.Acts.Z1600000486.«a18», KzLaw.Acts.Z1600000486.«a19», KzLaw.Acts.Z1600000486.«a20», KzLaw.Acts.Z1600000486.«a21», KzLaw.Acts.Z1600000486.«a22», KzLaw.Acts.Z1600000486.«a23», KzLaw.Acts.Z1600000486.«a24», KzLaw.Acts.Z1600000486.«a25», KzLaw.Acts.Z1600000486.«a26», KzLaw.Acts.Z1600000486.«a27», KzLaw.Acts.Z1600000486.«a28», KzLaw.Acts.Z1600000486.«a29», KzLaw.Acts.Z1600000486.«a30», KzLaw.Acts.Z1600000486.«a31», KzLaw.Acts.Z1600000486.«a32», KzLaw.Acts.Z1600000486.«a33», KzLaw.Acts.Z1600000486.«a34», KzLaw.Acts.Z1600000486.«a35», KzLaw.Acts.Z1600000486.«a36», KzLaw.Acts.Z1600000486.«a37», KzLaw.Acts.Z1600000486.«a38», KzLaw.Acts.Z1600000486.«a39», KzLaw.Acts.Z1600000486.«a40», KzLaw.Acts.Z1600000486.«a41», KzLaw.Acts.Z1600000486.«a42»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000486
