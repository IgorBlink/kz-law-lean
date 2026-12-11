import KzLaw.Acts.Z010000197_.S0

/-! О потребительском кооперативе (law, 2001-05-08); consolidated text as captured 2025-10-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-43/segments/1759648359004.73/warc/CC-MAIN-20251013203450-20251013233450-00950.warc.gz -/

namespace KzLaw.Acts.Z010000197_
open KzLaw

noncomputable def act : Act := ⟨"Z010000197_", .inForce, [KzLaw.Acts.Z010000197_.«a1», KzLaw.Acts.Z010000197_.«a2», KzLaw.Acts.Z010000197_.«a2-1», KzLaw.Acts.Z010000197_.«a3», KzLaw.Acts.Z010000197_.«a4», KzLaw.Acts.Z010000197_.«a5», KzLaw.Acts.Z010000197_.«a6», KzLaw.Acts.Z010000197_.«a7», KzLaw.Acts.Z010000197_.«a8», KzLaw.Acts.Z010000197_.«a9», KzLaw.Acts.Z010000197_.«a10», KzLaw.Acts.Z010000197_.«a11», KzLaw.Acts.Z010000197_.«a12», KzLaw.Acts.Z010000197_.«a13», KzLaw.Acts.Z010000197_.«a14», KzLaw.Acts.Z010000197_.«a15», KzLaw.Acts.Z010000197_.«a16», KzLaw.Acts.Z010000197_.«a17», KzLaw.Acts.Z010000197_.«a18», KzLaw.Acts.Z010000197_.«a19», KzLaw.Acts.Z010000197_.«a20», KzLaw.Acts.Z010000197_.«a21», KzLaw.Acts.Z010000197_.«a22», KzLaw.Acts.Z010000197_.«a23», KzLaw.Acts.Z010000197_.«a24», KzLaw.Acts.Z010000197_.«a25», KzLaw.Acts.Z010000197_.«a26», KzLaw.Acts.Z010000197_.«a27», KzLaw.Acts.Z010000197_.«a28», KzLaw.Acts.Z010000197_.«a29», KzLaw.Acts.Z010000197_.«a30», KzLaw.Acts.Z010000197_.«a31», KzLaw.Acts.Z010000197_.«a32», KzLaw.Acts.Z010000197_.«a33», KzLaw.Acts.Z010000197_.«a34», KzLaw.Acts.Z010000197_.«a35», KzLaw.Acts.Z010000197_.«a36», KzLaw.Acts.Z010000197_.«a37», KzLaw.Acts.Z010000197_.«a38», KzLaw.Acts.Z010000197_.«a39», KzLaw.Acts.Z010000197_.«a40»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000197_
