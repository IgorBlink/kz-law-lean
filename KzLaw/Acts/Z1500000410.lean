import KzLaw.Acts.Z1500000410.S0

/-! О противодействии коррупции (law, 2015-11-18); consolidated text as captured 2026-07-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951784.77/warc/CC-MAIN-20260716035414-20260716065414-00356.warc.gz -/

namespace KzLaw.Acts.Z1500000410
open KzLaw

noncomputable def act : Act := ⟨"Z1500000410", .inForce, [KzLaw.Acts.Z1500000410.«a1», KzLaw.Acts.Z1500000410.«a2», KzLaw.Acts.Z1500000410.«a3», KzLaw.Acts.Z1500000410.«a4», KzLaw.Acts.Z1500000410.«a5», KzLaw.Acts.Z1500000410.«a6», KzLaw.Acts.Z1500000410.«a7», KzLaw.Acts.Z1500000410.«a8», KzLaw.Acts.Z1500000410.«a9», KzLaw.Acts.Z1500000410.«a10», KzLaw.Acts.Z1500000410.«a11», KzLaw.Acts.Z1500000410.«a12», KzLaw.Acts.Z1500000410.«a13», KzLaw.Acts.Z1500000410.«a14», KzLaw.Acts.Z1500000410.«a14-1», KzLaw.Acts.Z1500000410.«a15», KzLaw.Acts.Z1500000410.«a16», KzLaw.Acts.Z1500000410.«a17», KzLaw.Acts.Z1500000410.«a18», KzLaw.Acts.Z1500000410.«a19», KzLaw.Acts.Z1500000410.«a20», KzLaw.Acts.Z1500000410.«a20-1», KzLaw.Acts.Z1500000410.«a21», KzLaw.Acts.Z1500000410.«a21-1», KzLaw.Acts.Z1500000410.«a22», KzLaw.Acts.Z1500000410.«a23», KzLaw.Acts.Z1500000410.«a24», KzLaw.Acts.Z1500000410.«a24-1», KzLaw.Acts.Z1500000410.«a24-2», KzLaw.Acts.Z1500000410.«a24-3», KzLaw.Acts.Z1500000410.«a24-4», KzLaw.Acts.Z1500000410.«a25», KzLaw.Acts.Z1500000410.«a26», KzLaw.Acts.Z1500000410.«a26-1», KzLaw.Acts.Z1500000410.«a27»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000410
