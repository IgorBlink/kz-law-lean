import KzLaw.Acts.Z1200000528.S0

/-! О космической деятельности (law, 2012-01-06); consolidated text as captured 2025-11-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439344120.7/warc/CC-MAIN-20251115140257-20251115170257-00801.warc.gz -/

namespace KzLaw.Acts.Z1200000528
open KzLaw

noncomputable def act : Act := ⟨"Z1200000528", .inForce, [KzLaw.Acts.Z1200000528.«a1», KzLaw.Acts.Z1200000528.«a2», KzLaw.Acts.Z1200000528.«a3», KzLaw.Acts.Z1200000528.«a4», KzLaw.Acts.Z1200000528.«a5», KzLaw.Acts.Z1200000528.«a6», KzLaw.Acts.Z1200000528.«a7», KzLaw.Acts.Z1200000528.«a8», KzLaw.Acts.Z1200000528.«a9», KzLaw.Acts.Z1200000528.«a10», KzLaw.Acts.Z1200000528.«a11», KzLaw.Acts.Z1200000528.«a12», KzLaw.Acts.Z1200000528.«a13», KzLaw.Acts.Z1200000528.«a14», KzLaw.Acts.Z1200000528.«a15», KzLaw.Acts.Z1200000528.«a16», KzLaw.Acts.Z1200000528.«a17», KzLaw.Acts.Z1200000528.«a18», KzLaw.Acts.Z1200000528.«a19», KzLaw.Acts.Z1200000528.«a19-1», KzLaw.Acts.Z1200000528.«a19-2», KzLaw.Acts.Z1200000528.«a19-3», KzLaw.Acts.Z1200000528.«a20», KzLaw.Acts.Z1200000528.«a21», KzLaw.Acts.Z1200000528.«a22», KzLaw.Acts.Z1200000528.«a23», KzLaw.Acts.Z1200000528.«a24», KzLaw.Acts.Z1200000528.«a25», KzLaw.Acts.Z1200000528.«a26», KzLaw.Acts.Z1200000528.«a27», KzLaw.Acts.Z1200000528.«a28», KzLaw.Acts.Z1200000528.«a29», KzLaw.Acts.Z1200000528.«a30», KzLaw.Acts.Z1200000528.«a31», KzLaw.Acts.Z1200000528.«a32», KzLaw.Acts.Z1200000528.«a33», KzLaw.Acts.Z1200000528.«a34», KzLaw.Acts.Z1200000528.«a35», KzLaw.Acts.Z1200000528.«a36», KzLaw.Acts.Z1200000528.«a37»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1200000528
