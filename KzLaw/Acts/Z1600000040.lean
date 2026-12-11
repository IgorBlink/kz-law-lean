import KzLaw.Acts.Z1600000040.S0

/-! О дактилоскопической и геномной регистрации (law, 2016-12-30); consolidated text as captured 2025-11-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439343187.20/warc/CC-MAIN-20251112070231-20251112100231-00142.warc.gz -/

namespace KzLaw.Acts.Z1600000040
open KzLaw

noncomputable def act : Act := ⟨"Z1600000040", .inForce, [KzLaw.Acts.Z1600000040.«a1», KzLaw.Acts.Z1600000040.«a2», KzLaw.Acts.Z1600000040.«a3», KzLaw.Acts.Z1600000040.«a4», KzLaw.Acts.Z1600000040.«a5», KzLaw.Acts.Z1600000040.«a5-1», KzLaw.Acts.Z1600000040.«a6», KzLaw.Acts.Z1600000040.«a7», KzLaw.Acts.Z1600000040.«a8», KzLaw.Acts.Z1600000040.«a9», KzLaw.Acts.Z1600000040.«a9-1», KzLaw.Acts.Z1600000040.«a10», KzLaw.Acts.Z1600000040.«a10-1», KzLaw.Acts.Z1600000040.«a11», KzLaw.Acts.Z1600000040.«a12», KzLaw.Acts.Z1600000040.«a13», KzLaw.Acts.Z1600000040.«a14», KzLaw.Acts.Z1600000040.«a15», KzLaw.Acts.Z1600000040.«a16», KzLaw.Acts.Z1600000040.«a17», KzLaw.Acts.Z1600000040.«a18», KzLaw.Acts.Z1600000040.«a19», KzLaw.Acts.Z1600000040.«a20», KzLaw.Acts.Z1600000040.«a21», KzLaw.Acts.Z1600000040.«a22», KzLaw.Acts.Z1600000040.«a23», KzLaw.Acts.Z1600000040.«a24», KzLaw.Acts.Z1600000040.«a25», KzLaw.Acts.Z1600000040.«a26», KzLaw.Acts.Z1600000040.«a27», KzLaw.Acts.Z1600000040.«a28», KzLaw.Acts.Z1600000040.«a29», KzLaw.Acts.Z1600000040.«a30», KzLaw.Acts.Z1600000040.«a31», KzLaw.Acts.Z1600000040.«a32», KzLaw.Acts.Z1600000040.«a33», KzLaw.Acts.Z1600000040.«a34», KzLaw.Acts.Z1600000040.«a35», KzLaw.Acts.Z1600000040.«a36», KzLaw.Acts.Z1600000040.«a37», KzLaw.Acts.Z1600000040.«a38», KzLaw.Acts.Z1600000040.«a39»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000040
