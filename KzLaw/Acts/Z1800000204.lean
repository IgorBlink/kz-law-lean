import KzLaw.Acts.Z1800000204.S0

/-! О естественных монополиях (law, 2018-12-27); consolidated text as captured 2026-08-19:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091681394.92/warc/CC-MAIN-20260819164830-20260819194830-00929.warc.gz -/

namespace KzLaw.Acts.Z1800000204
open KzLaw

noncomputable def act : Act := ⟨"Z1800000204", .inForce, [KzLaw.Acts.Z1800000204.«a1», KzLaw.Acts.Z1800000204.«a2», KzLaw.Acts.Z1800000204.«a3», KzLaw.Acts.Z1800000204.«a4», KzLaw.Acts.Z1800000204.«a5», KzLaw.Acts.Z1800000204.«a6», KzLaw.Acts.Z1800000204.«a7», KzLaw.Acts.Z1800000204.«a8», KzLaw.Acts.Z1800000204.«a9», KzLaw.Acts.Z1800000204.«a10», KzLaw.Acts.Z1800000204.«a11», KzLaw.Acts.Z1800000204.«a12», KzLaw.Acts.Z1800000204.«a13», KzLaw.Acts.Z1800000204.«a14», KzLaw.Acts.Z1800000204.«a15», KzLaw.Acts.Z1800000204.«a16», KzLaw.Acts.Z1800000204.«a17», KzLaw.Acts.Z1800000204.«a18», KzLaw.Acts.Z1800000204.«a19», KzLaw.Acts.Z1800000204.«a20», KzLaw.Acts.Z1800000204.«a21», KzLaw.Acts.Z1800000204.«a22», KzLaw.Acts.Z1800000204.«a23», KzLaw.Acts.Z1800000204.«a24», KzLaw.Acts.Z1800000204.«a24-1», KzLaw.Acts.Z1800000204.«a25», KzLaw.Acts.Z1800000204.«a26», KzLaw.Acts.Z1800000204.«a27», KzLaw.Acts.Z1800000204.«a28», KzLaw.Acts.Z1800000204.«a29», KzLaw.Acts.Z1800000204.«a30», KzLaw.Acts.Z1800000204.«a30-1», KzLaw.Acts.Z1800000204.«a31», KzLaw.Acts.Z1800000204.«a32», KzLaw.Acts.Z1800000204.«a33», KzLaw.Acts.Z1800000204.«a34», KzLaw.Acts.Z1800000204.«a35», KzLaw.Acts.Z1800000204.«a36»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1800000204
