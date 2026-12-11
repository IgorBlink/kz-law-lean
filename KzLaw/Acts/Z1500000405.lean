import KzLaw.Acts.Z1500000405.S0

/-! Об обязательном социальном медицинском страховании (law, 2015-11-16); consolidated text as captured 2026-05-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213677977.72/warc/CC-MAIN-20260517045556-20260517075556-00330.warc.gz -/

namespace KzLaw.Acts.Z1500000405
open KzLaw

noncomputable def act : Act := ⟨"Z1500000405", .inForce, [KzLaw.Acts.Z1500000405.«a1», KzLaw.Acts.Z1500000405.«a2», KzLaw.Acts.Z1500000405.«a3», KzLaw.Acts.Z1500000405.«a4», KzLaw.Acts.Z1500000405.«a5», KzLaw.Acts.Z1500000405.«a6», KzLaw.Acts.Z1500000405.«a7», KzLaw.Acts.Z1500000405.«a8», KzLaw.Acts.Z1500000405.«a9», KzLaw.Acts.Z1500000405.«a10», KzLaw.Acts.Z1500000405.«a11», KzLaw.Acts.Z1500000405.«a12», KzLaw.Acts.Z1500000405.«a13», KzLaw.Acts.Z1500000405.«a14», KzLaw.Acts.Z1500000405.«a15», KzLaw.Acts.Z1500000405.«a16», KzLaw.Acts.Z1500000405.«a17», KzLaw.Acts.Z1500000405.«a18», KzLaw.Acts.Z1500000405.«a19», KzLaw.Acts.Z1500000405.«a20», KzLaw.Acts.Z1500000405.«a21», KzLaw.Acts.Z1500000405.«a22», KzLaw.Acts.Z1500000405.«a23», KzLaw.Acts.Z1500000405.«a24», KzLaw.Acts.Z1500000405.«a25», KzLaw.Acts.Z1500000405.«a26», KzLaw.Acts.Z1500000405.«a26-1», KzLaw.Acts.Z1500000405.«a27», KzLaw.Acts.Z1500000405.«a28», KzLaw.Acts.Z1500000405.«a29», KzLaw.Acts.Z1500000405.«a30», KzLaw.Acts.Z1500000405.«a31», KzLaw.Acts.Z1500000405.«a32», KzLaw.Acts.Z1500000405.«a33», KzLaw.Acts.Z1500000405.«a34», KzLaw.Acts.Z1500000405.«a35», KzLaw.Acts.Z1500000405.«a36», KzLaw.Acts.Z1500000405.«a37», KzLaw.Acts.Z1500000405.«a38», KzLaw.Acts.Z1500000405.«a39», KzLaw.Acts.Z1500000405.«a40», KzLaw.Acts.Z1500000405.«a41»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000405
