import KzLaw.Acts.Z1200000527.S0

/-! О национальной безопасности Республики Казахстан (law, 2012-01-06); consolidated text as captured 2026-06-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687572343.29/warc/CC-MAIN-20260607221841-20260608011841-00415.warc.gz -/

namespace KzLaw.Acts.Z1200000527
open KzLaw

noncomputable def act : Act := ⟨"Z1200000527", .inForce, [KzLaw.Acts.Z1200000527.«a1», KzLaw.Acts.Z1200000527.«a2», KzLaw.Acts.Z1200000527.«a2-1», KzLaw.Acts.Z1200000527.«a3», KzLaw.Acts.Z1200000527.«a4», KzLaw.Acts.Z1200000527.«a5», KzLaw.Acts.Z1200000527.«a6», KzLaw.Acts.Z1200000527.«a7», KzLaw.Acts.Z1200000527.«a8», KzLaw.Acts.Z1200000527.«a9», KzLaw.Acts.Z1200000527.«a10», KzLaw.Acts.Z1200000527.«a11», KzLaw.Acts.Z1200000527.«a12», KzLaw.Acts.Z1200000527.«a13», KzLaw.Acts.Z1200000527.«a14», KzLaw.Acts.Z1200000527.«a15», KzLaw.Acts.Z1200000527.«a16», KzLaw.Acts.Z1200000527.«a17», KzLaw.Acts.Z1200000527.«a18», KzLaw.Acts.Z1200000527.«a19», KzLaw.Acts.Z1200000527.«a20», KzLaw.Acts.Z1200000527.«a21», KzLaw.Acts.Z1200000527.«a22», KzLaw.Acts.Z1200000527.«a23», KzLaw.Acts.Z1200000527.«a24», KzLaw.Acts.Z1200000527.«a25», KzLaw.Acts.Z1200000527.«a26», KzLaw.Acts.Z1200000527.«a27», KzLaw.Acts.Z1200000527.«a28», KzLaw.Acts.Z1200000527.«a29», KzLaw.Acts.Z1200000527.«a30»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1200000527
