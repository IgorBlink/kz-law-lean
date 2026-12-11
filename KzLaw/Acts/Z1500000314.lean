import KzLaw.Acts.Z1500000314.S0

/-! О минимальных социальных стандартах и их гарантиях (law, 2015-05-19); consolidated text as captured 2026-08-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385953.65/warc/CC-MAIN-20260816062741-20260816092741-00399.warc.gz -/

namespace KzLaw.Acts.Z1500000314
open KzLaw

noncomputable def act : Act := ⟨"Z1500000314", .inForce, [KzLaw.Acts.Z1500000314.«a1», KzLaw.Acts.Z1500000314.«a2», KzLaw.Acts.Z1500000314.«a3», KzLaw.Acts.Z1500000314.«a4», KzLaw.Acts.Z1500000314.«a5», KzLaw.Acts.Z1500000314.«a6», KzLaw.Acts.Z1500000314.«a7», KzLaw.Acts.Z1500000314.«a8», KzLaw.Acts.Z1500000314.«a9», KzLaw.Acts.Z1500000314.«a10», KzLaw.Acts.Z1500000314.«a11», KzLaw.Acts.Z1500000314.«a12», KzLaw.Acts.Z1500000314.«a13», KzLaw.Acts.Z1500000314.«a14», KzLaw.Acts.Z1500000314.«a15», KzLaw.Acts.Z1500000314.«a16», KzLaw.Acts.Z1500000314.«a17», KzLaw.Acts.Z1500000314.«a18», KzLaw.Acts.Z1500000314.«a19», KzLaw.Acts.Z1500000314.«a20», KzLaw.Acts.Z1500000314.«a21», KzLaw.Acts.Z1500000314.«a22», KzLaw.Acts.Z1500000314.«a23», KzLaw.Acts.Z1500000314.«a24», KzLaw.Acts.Z1500000314.«a25», KzLaw.Acts.Z1500000314.«a26», KzLaw.Acts.Z1500000314.«a27», KzLaw.Acts.Z1500000314.«a28», KzLaw.Acts.Z1500000314.«a29», KzLaw.Acts.Z1500000314.«a30», KzLaw.Acts.Z1500000314.«a31», KzLaw.Acts.Z1500000314.«a32», KzLaw.Acts.Z1500000314.«a33», KzLaw.Acts.Z1500000314.«a34», KzLaw.Acts.Z1500000314.«a35», KzLaw.Acts.Z1500000314.«a36», KzLaw.Acts.Z1500000314.«a37», KzLaw.Acts.Z1500000314.«a38», KzLaw.Acts.Z1500000314.«a38-1», KzLaw.Acts.Z1500000314.«a39»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000314
