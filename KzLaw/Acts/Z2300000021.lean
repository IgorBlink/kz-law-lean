import KzLaw.Acts.Z2300000021.S0

/-! О возврате государству незаконно приобретенных активов (law, 2023-07-12); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951904.31/warc/CC-MAIN-20260717103357-20260717133357-00669.warc.gz -/

namespace KzLaw.Acts.Z2300000021
open KzLaw

noncomputable def act : Act := ⟨"Z2300000021", .inForce, [KzLaw.Acts.Z2300000021.«a1», KzLaw.Acts.Z2300000021.«a2», KzLaw.Acts.Z2300000021.«a3», KzLaw.Acts.Z2300000021.«a4», KzLaw.Acts.Z2300000021.«a5», KzLaw.Acts.Z2300000021.«a6», KzLaw.Acts.Z2300000021.«a7», KzLaw.Acts.Z2300000021.«a8», KzLaw.Acts.Z2300000021.«a9», KzLaw.Acts.Z2300000021.«a10», KzLaw.Acts.Z2300000021.«a11», KzLaw.Acts.Z2300000021.«a12», KzLaw.Acts.Z2300000021.«a13», KzLaw.Acts.Z2300000021.«a14», KzLaw.Acts.Z2300000021.«a15», KzLaw.Acts.Z2300000021.«a16», KzLaw.Acts.Z2300000021.«a17», KzLaw.Acts.Z2300000021.«a18», KzLaw.Acts.Z2300000021.«a19», KzLaw.Acts.Z2300000021.«a20», KzLaw.Acts.Z2300000021.«a21», KzLaw.Acts.Z2300000021.«a22», KzLaw.Acts.Z2300000021.«a23», KzLaw.Acts.Z2300000021.«a24», KzLaw.Acts.Z2300000021.«a25», KzLaw.Acts.Z2300000021.«a26», KzLaw.Acts.Z2300000021.«a27», KzLaw.Acts.Z2300000021.«a28», KzLaw.Acts.Z2300000021.«a29», KzLaw.Acts.Z2300000021.«a30», KzLaw.Acts.Z2300000021.«a31», KzLaw.Acts.Z2300000021.«a32», KzLaw.Acts.Z2300000021.«a33», KzLaw.Acts.Z2300000021.«a34», KzLaw.Acts.Z2300000021.«a35», KzLaw.Acts.Z2300000021.«a36», KzLaw.Acts.Z2300000021.«a37», KzLaw.Acts.Z2300000021.«a38»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2300000021
