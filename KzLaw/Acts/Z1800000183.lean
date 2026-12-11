import KzLaw.Acts.Z1800000183.S0

/-! О стандартизации (law, 2018-10-05); consolidated text as captured 2026-06-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687864556.88/warc/CC-MAIN-20260617214645-20260618004645-00215.warc.gz -/

namespace KzLaw.Acts.Z1800000183
open KzLaw

noncomputable def act : Act := ⟨"Z1800000183", .inForce, [KzLaw.Acts.Z1800000183.«a1», KzLaw.Acts.Z1800000183.«a2», KzLaw.Acts.Z1800000183.«a3», KzLaw.Acts.Z1800000183.«a4», KzLaw.Acts.Z1800000183.«a5», KzLaw.Acts.Z1800000183.«a6», KzLaw.Acts.Z1800000183.«a7», KzLaw.Acts.Z1800000183.«a8», KzLaw.Acts.Z1800000183.«a9», KzLaw.Acts.Z1800000183.«a10», KzLaw.Acts.Z1800000183.«a11», KzLaw.Acts.Z1800000183.«a12», KzLaw.Acts.Z1800000183.«a13», KzLaw.Acts.Z1800000183.«a14», KzLaw.Acts.Z1800000183.«a15», KzLaw.Acts.Z1800000183.«a16», KzLaw.Acts.Z1800000183.«a17», KzLaw.Acts.Z1800000183.«a18», KzLaw.Acts.Z1800000183.«a18-1», KzLaw.Acts.Z1800000183.«a19», KzLaw.Acts.Z1800000183.«a20», KzLaw.Acts.Z1800000183.«a21», KzLaw.Acts.Z1800000183.«a22», KzLaw.Acts.Z1800000183.«a23», KzLaw.Acts.Z1800000183.«a24», KzLaw.Acts.Z1800000183.«a25», KzLaw.Acts.Z1800000183.«a26», KzLaw.Acts.Z1800000183.«a27», KzLaw.Acts.Z1800000183.«a28», KzLaw.Acts.Z1800000183.«a29», KzLaw.Acts.Z1800000183.«a30», KzLaw.Acts.Z1800000183.«a30-1», KzLaw.Acts.Z1800000183.«a31», KzLaw.Acts.Z1800000183.«a32», KzLaw.Acts.Z1800000183.«a33», KzLaw.Acts.Z1800000183.«a34», KzLaw.Acts.Z1800000183.«a35», KzLaw.Acts.Z1800000183.«a36», KzLaw.Acts.Z1800000183.«a37», KzLaw.Acts.Z1800000183.«a38»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1800000183
