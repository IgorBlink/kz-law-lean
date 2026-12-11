import KzLaw.Acts.Z1500000390.S0

/-! О саморегулировании (law, 2015-11-12); consolidated text as captured 2026-01-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-04/segments/1768220469323.54/warc/CC-MAIN-20260117055359-20260117085359-00643.warc.gz -/

namespace KzLaw.Acts.Z1500000390
open KzLaw

noncomputable def act : Act := ⟨"Z1500000390", .inForce, [KzLaw.Acts.Z1500000390.«a1», KzLaw.Acts.Z1500000390.«a2», KzLaw.Acts.Z1500000390.«a3», KzLaw.Acts.Z1500000390.«a4», KzLaw.Acts.Z1500000390.«a5», KzLaw.Acts.Z1500000390.«a6», KzLaw.Acts.Z1500000390.«a7», KzLaw.Acts.Z1500000390.«a8», KzLaw.Acts.Z1500000390.«a9», KzLaw.Acts.Z1500000390.«a10», KzLaw.Acts.Z1500000390.«a11», KzLaw.Acts.Z1500000390.«a12», KzLaw.Acts.Z1500000390.«a13», KzLaw.Acts.Z1500000390.«a14», KzLaw.Acts.Z1500000390.«a15», KzLaw.Acts.Z1500000390.«a16», KzLaw.Acts.Z1500000390.«a17», KzLaw.Acts.Z1500000390.«a18», KzLaw.Acts.Z1500000390.«a19», KzLaw.Acts.Z1500000390.«a20», KzLaw.Acts.Z1500000390.«a20-1», KzLaw.Acts.Z1500000390.«a20-2», KzLaw.Acts.Z1500000390.«a21», KzLaw.Acts.Z1500000390.«a22», KzLaw.Acts.Z1500000390.«a23», KzLaw.Acts.Z1500000390.«a24», KzLaw.Acts.Z1500000390.«a25», KzLaw.Acts.Z1500000390.«a26», KzLaw.Acts.Z1500000390.«a27», KzLaw.Acts.Z1500000390.«a28», KzLaw.Acts.Z1500000390.«a29», KzLaw.Acts.Z1500000390.«a29-1», KzLaw.Acts.Z1500000390.«a29-2», KzLaw.Acts.Z1500000390.«a30», KzLaw.Acts.Z1500000390.«a31», KzLaw.Acts.Z1500000390.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000390
