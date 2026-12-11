import KzLaw.Acts.Z1300000073.S0

/-! О документах, удостоверяющих личность (law, 2013-01-29); consolidated text as captured 2025-10-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-43/segments/1759648664484.95/warc/CC-MAIN-20251016210746-20251017000746-00946.warc.gz -/

namespace KzLaw.Acts.Z1300000073
open KzLaw

noncomputable def act : Act := ⟨"Z1300000073", .inForce, [KzLaw.Acts.Z1300000073.«a1», KzLaw.Acts.Z1300000073.«a2», KzLaw.Acts.Z1300000073.«a3», KzLaw.Acts.Z1300000073.«a4», KzLaw.Acts.Z1300000073.«a5», KzLaw.Acts.Z1300000073.«a6», KzLaw.Acts.Z1300000073.«a7», KzLaw.Acts.Z1300000073.«a8», KzLaw.Acts.Z1300000073.«a9», KzLaw.Acts.Z1300000073.«a10», KzLaw.Acts.Z1300000073.«a11», KzLaw.Acts.Z1300000073.«a12», KzLaw.Acts.Z1300000073.«a13», KzLaw.Acts.Z1300000073.«a14», KzLaw.Acts.Z1300000073.«a15», KzLaw.Acts.Z1300000073.«a16», KzLaw.Acts.Z1300000073.«a17», KzLaw.Acts.Z1300000073.«a18», KzLaw.Acts.Z1300000073.«a18-1», KzLaw.Acts.Z1300000073.«a19», KzLaw.Acts.Z1300000073.«a20», KzLaw.Acts.Z1300000073.«a21», KzLaw.Acts.Z1300000073.«a22», KzLaw.Acts.Z1300000073.«a23», KzLaw.Acts.Z1300000073.«a24», KzLaw.Acts.Z1300000073.«a25», KzLaw.Acts.Z1300000073.«a26», KzLaw.Acts.Z1300000073.«a27», KzLaw.Acts.Z1300000073.«a28», KzLaw.Acts.Z1300000073.«a29», KzLaw.Acts.Z1300000073.«a30», KzLaw.Acts.Z1300000073.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1300000073
