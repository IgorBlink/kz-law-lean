import KzLaw.Acts.Z1500000372.S0

/-! О сельскохозяйственных кооперативах (law, 2015-10-29); consolidated text as captured 2025-12-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-51/segments/1764871307514.38/warc/CC-MAIN-20251210133206-20251210163206-00583.warc.gz -/

namespace KzLaw.Acts.Z1500000372
open KzLaw

noncomputable def act : Act := ⟨"Z1500000372", .inForce, [KzLaw.Acts.Z1500000372.«a1», KzLaw.Acts.Z1500000372.«a2», KzLaw.Acts.Z1500000372.«a3», KzLaw.Acts.Z1500000372.«a4», KzLaw.Acts.Z1500000372.«a5», KzLaw.Acts.Z1500000372.«a6», KzLaw.Acts.Z1500000372.«a7», KzLaw.Acts.Z1500000372.«a8», KzLaw.Acts.Z1500000372.«a9», KzLaw.Acts.Z1500000372.«a10», KzLaw.Acts.Z1500000372.«a11», KzLaw.Acts.Z1500000372.«a12», KzLaw.Acts.Z1500000372.«a13», KzLaw.Acts.Z1500000372.«a14», KzLaw.Acts.Z1500000372.«a15», KzLaw.Acts.Z1500000372.«a16», KzLaw.Acts.Z1500000372.«a17», KzLaw.Acts.Z1500000372.«a18», KzLaw.Acts.Z1500000372.«a19», KzLaw.Acts.Z1500000372.«a20», KzLaw.Acts.Z1500000372.«a21», KzLaw.Acts.Z1500000372.«a22», KzLaw.Acts.Z1500000372.«a23», KzLaw.Acts.Z1500000372.«a24», KzLaw.Acts.Z1500000372.«a25», KzLaw.Acts.Z1500000372.«a26», KzLaw.Acts.Z1500000372.«a27», KzLaw.Acts.Z1500000372.«a28», KzLaw.Acts.Z1500000372.«a29», KzLaw.Acts.Z1500000372.«a30», KzLaw.Acts.Z1500000372.«a31», KzLaw.Acts.Z1500000372.«a32», KzLaw.Acts.Z1500000372.«a33», KzLaw.Acts.Z1500000372.«a34», KzLaw.Acts.Z1500000372.«a35», KzLaw.Acts.Z1500000372.«a36», KzLaw.Acts.Z1500000372.«a37», KzLaw.Acts.Z1500000372.«a38», KzLaw.Acts.Z1500000372.«a39», KzLaw.Acts.Z1500000372.«a40», KzLaw.Acts.Z1500000372.«a41», KzLaw.Acts.Z1500000372.«a42»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000372
