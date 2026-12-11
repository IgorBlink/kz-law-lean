import KzLaw.Acts.Z1400000211.S0

/-! О профессиональных союзах (law, 2014-06-27); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951904.31/warc/CC-MAIN-20260717103357-20260717133357-00250.warc.gz -/

namespace KzLaw.Acts.Z1400000211
open KzLaw

noncomputable def act : Act := ⟨"Z1400000211", .inForce, [KzLaw.Acts.Z1400000211.«a1», KzLaw.Acts.Z1400000211.«a2», KzLaw.Acts.Z1400000211.«a3», KzLaw.Acts.Z1400000211.«a4», KzLaw.Acts.Z1400000211.«a5», KzLaw.Acts.Z1400000211.«a6», KzLaw.Acts.Z1400000211.«a7», KzLaw.Acts.Z1400000211.«a8», KzLaw.Acts.Z1400000211.«a9», KzLaw.Acts.Z1400000211.«a10», KzLaw.Acts.Z1400000211.«a11», KzLaw.Acts.Z1400000211.«a12», KzLaw.Acts.Z1400000211.«a13», KzLaw.Acts.Z1400000211.«a14», KzLaw.Acts.Z1400000211.«a15», KzLaw.Acts.Z1400000211.«a16», KzLaw.Acts.Z1400000211.«a17», KzLaw.Acts.Z1400000211.«a18», KzLaw.Acts.Z1400000211.«a19», KzLaw.Acts.Z1400000211.«a20», KzLaw.Acts.Z1400000211.«a21», KzLaw.Acts.Z1400000211.«a22», KzLaw.Acts.Z1400000211.«a23», KzLaw.Acts.Z1400000211.«a24», KzLaw.Acts.Z1400000211.«a25», KzLaw.Acts.Z1400000211.«a26», KzLaw.Acts.Z1400000211.«a27», KzLaw.Acts.Z1400000211.«a28», KzLaw.Acts.Z1400000211.«a29», KzLaw.Acts.Z1400000211.«a30», KzLaw.Acts.Z1400000211.«a31», KzLaw.Acts.Z1400000211.«a32», KzLaw.Acts.Z1400000211.«a33», KzLaw.Acts.Z1400000211.«a34»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1400000211
