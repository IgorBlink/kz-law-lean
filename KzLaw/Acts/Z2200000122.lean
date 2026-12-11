import KzLaw.Acts.Z2200000122.S0

/-! О биологической безопасности Республики Казахстан (law, 2022-05-21); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951895.57/warc/CC-MAIN-20260717072942-20260717102942-00446.warc.gz -/

namespace KzLaw.Acts.Z2200000122
open KzLaw

noncomputable def act : Act := ⟨"Z2200000122", .inForce, [KzLaw.Acts.Z2200000122.«a1», KzLaw.Acts.Z2200000122.«a2», KzLaw.Acts.Z2200000122.«a3», KzLaw.Acts.Z2200000122.«a4», KzLaw.Acts.Z2200000122.«a5», KzLaw.Acts.Z2200000122.«a6», KzLaw.Acts.Z2200000122.«a7», KzLaw.Acts.Z2200000122.«a8», KzLaw.Acts.Z2200000122.«a9», KzLaw.Acts.Z2200000122.«a10», KzLaw.Acts.Z2200000122.«a11», KzLaw.Acts.Z2200000122.«a12», KzLaw.Acts.Z2200000122.«a13», KzLaw.Acts.Z2200000122.«a14», KzLaw.Acts.Z2200000122.«a15», KzLaw.Acts.Z2200000122.«a16», KzLaw.Acts.Z2200000122.«a17», KzLaw.Acts.Z2200000122.«a18», KzLaw.Acts.Z2200000122.«a19», KzLaw.Acts.Z2200000122.«a20», KzLaw.Acts.Z2200000122.«a21», KzLaw.Acts.Z2200000122.«a22», KzLaw.Acts.Z2200000122.«a23», KzLaw.Acts.Z2200000122.«a24», KzLaw.Acts.Z2200000122.«a25», KzLaw.Acts.Z2200000122.«a26», KzLaw.Acts.Z2200000122.«a27», KzLaw.Acts.Z2200000122.«a28», KzLaw.Acts.Z2200000122.«a29», KzLaw.Acts.Z2200000122.«a30», KzLaw.Acts.Z2200000122.«a31», KzLaw.Acts.Z2200000122.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2200000122
