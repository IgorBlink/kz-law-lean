import KzLaw.Acts.Z1300000129.S0

/-! О Национальной палате предпринимателей Республики Казахстан (law, 2013-07-04); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699897.38/warc/CC-MAIN-20260909211506-20260910001506-00758.warc.gz -/

namespace KzLaw.Acts.Z1300000129
open KzLaw

noncomputable def act : Act := ⟨"Z1300000129", .inForce, [KzLaw.Acts.Z1300000129.«a1», KzLaw.Acts.Z1300000129.«a2», KzLaw.Acts.Z1300000129.«a3», KzLaw.Acts.Z1300000129.«a4», KzLaw.Acts.Z1300000129.«a5», KzLaw.Acts.Z1300000129.«a6», KzLaw.Acts.Z1300000129.«a7», KzLaw.Acts.Z1300000129.«a8», KzLaw.Acts.Z1300000129.«a9», KzLaw.Acts.Z1300000129.«a10», KzLaw.Acts.Z1300000129.«a11», KzLaw.Acts.Z1300000129.«a12», KzLaw.Acts.Z1300000129.«a13», KzLaw.Acts.Z1300000129.«a14», KzLaw.Acts.Z1300000129.«a14-1», KzLaw.Acts.Z1300000129.«a14-2», KzLaw.Acts.Z1300000129.«a15», KzLaw.Acts.Z1300000129.«a16», KzLaw.Acts.Z1300000129.«a17», KzLaw.Acts.Z1300000129.«a18», KzLaw.Acts.Z1300000129.«a19», KzLaw.Acts.Z1300000129.«a20», KzLaw.Acts.Z1300000129.«a21», KzLaw.Acts.Z1300000129.«a22», KzLaw.Acts.Z1300000129.«a23», KzLaw.Acts.Z1300000129.«a24», KzLaw.Acts.Z1300000129.«a25», KzLaw.Acts.Z1300000129.«a26», KzLaw.Acts.Z1300000129.«a26-1», KzLaw.Acts.Z1300000129.«a26-2», KzLaw.Acts.Z1300000129.«a27», KzLaw.Acts.Z1300000129.«a28», KzLaw.Acts.Z1300000129.«a29», KzLaw.Acts.Z1300000129.«a30», KzLaw.Acts.Z1300000129.«a31», KzLaw.Acts.Z1300000129.«a32», KzLaw.Acts.Z1300000129.«a33»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1300000129
