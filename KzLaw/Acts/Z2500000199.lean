import KzLaw.Acts.Z2500000199.S0

/-! О фондах целевого капитала и эндаумент-фондах (целевых капиталах) (law, 2025-06-30); consolidated text as captured 2025-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-33/segments/1754151280114.71/warc/CC-MAIN-20250809172211-20250809202211-00225.warc.gz -/

namespace KzLaw.Acts.Z2500000199
open KzLaw

noncomputable def act : Act := ⟨"Z2500000199", .inForce, [KzLaw.Acts.Z2500000199.«a1», KzLaw.Acts.Z2500000199.«a2», KzLaw.Acts.Z2500000199.«a3», KzLaw.Acts.Z2500000199.«a4», KzLaw.Acts.Z2500000199.«a5», KzLaw.Acts.Z2500000199.«a6», KzLaw.Acts.Z2500000199.«a7», KzLaw.Acts.Z2500000199.«a8», KzLaw.Acts.Z2500000199.«a9», KzLaw.Acts.Z2500000199.«a10», KzLaw.Acts.Z2500000199.«a11», KzLaw.Acts.Z2500000199.«a12», KzLaw.Acts.Z2500000199.«a13», KzLaw.Acts.Z2500000199.«a14», KzLaw.Acts.Z2500000199.«a15», KzLaw.Acts.Z2500000199.«a16», KzLaw.Acts.Z2500000199.«a17», KzLaw.Acts.Z2500000199.«a18», KzLaw.Acts.Z2500000199.«a19», KzLaw.Acts.Z2500000199.«a20», KzLaw.Acts.Z2500000199.«a21», KzLaw.Acts.Z2500000199.«a22», KzLaw.Acts.Z2500000199.«a23», KzLaw.Acts.Z2500000199.«a24», KzLaw.Acts.Z2500000199.«a25», KzLaw.Acts.Z2500000199.«a26», KzLaw.Acts.Z2500000199.«a27», KzLaw.Acts.Z2500000199.«a28», KzLaw.Acts.Z2500000199.«a29», KzLaw.Acts.Z2500000199.«a30», KzLaw.Acts.Z2500000199.«a31», KzLaw.Acts.Z2500000199.«a32», KzLaw.Acts.Z2500000199.«a33», KzLaw.Acts.Z2500000199.«a34», KzLaw.Acts.Z2500000199.«a35», KzLaw.Acts.Z2500000199.«a36»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2500000199
