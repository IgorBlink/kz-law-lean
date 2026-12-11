import KzLaw.Acts.Z1500000402.S0

/-! О благотворительности (law, 2015-11-16); consolidated text as captured 2026-06-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687864556.88/warc/CC-MAIN-20260617214645-20260618004645-00327.warc.gz -/

namespace KzLaw.Acts.Z1500000402
open KzLaw

noncomputable def act : Act := ⟨"Z1500000402", .inForce, [KzLaw.Acts.Z1500000402.«a1», KzLaw.Acts.Z1500000402.«a2», KzLaw.Acts.Z1500000402.«a3», KzLaw.Acts.Z1500000402.«a4», KzLaw.Acts.Z1500000402.«a4-1», KzLaw.Acts.Z1500000402.«a4-2», KzLaw.Acts.Z1500000402.«a5», KzLaw.Acts.Z1500000402.«a6», KzLaw.Acts.Z1500000402.«a7», KzLaw.Acts.Z1500000402.«a7-1», KzLaw.Acts.Z1500000402.«a8», KzLaw.Acts.Z1500000402.«a9», KzLaw.Acts.Z1500000402.«a10», KzLaw.Acts.Z1500000402.«a11», KzLaw.Acts.Z1500000402.«a12», KzLaw.Acts.Z1500000402.«a13», KzLaw.Acts.Z1500000402.«a14», KzLaw.Acts.Z1500000402.«a15», KzLaw.Acts.Z1500000402.«a16», KzLaw.Acts.Z1500000402.«a17», KzLaw.Acts.Z1500000402.«a18», KzLaw.Acts.Z1500000402.«a19», KzLaw.Acts.Z1500000402.«a20», KzLaw.Acts.Z1500000402.«a21», KzLaw.Acts.Z1500000402.«a22», KzLaw.Acts.Z1500000402.«a23», KzLaw.Acts.Z1500000402.«a23-1», KzLaw.Acts.Z1500000402.«a24», KzLaw.Acts.Z1500000402.«a25», KzLaw.Acts.Z1500000402.«a26», KzLaw.Acts.Z1500000402.«a27», KzLaw.Acts.Z1500000402.«a28», KzLaw.Acts.Z1500000402.«a29», KzLaw.Acts.Z1500000402.«a30», KzLaw.Acts.Z1500000402.«a30-1», KzLaw.Acts.Z1500000402.«a30-2», KzLaw.Acts.Z1500000402.«a31», KzLaw.Acts.Z1500000402.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000402
