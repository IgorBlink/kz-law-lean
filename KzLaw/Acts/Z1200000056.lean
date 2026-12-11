import KzLaw.Acts.Z1200000056.S0

/-! О микрофинансовой деятельности (law, 2012-11-26); consolidated text as captured 2026-07-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951123.52/warc/CC-MAIN-20260710070534-20260710100534-00087.warc.gz -/

namespace KzLaw.Acts.Z1200000056
open KzLaw

noncomputable def act : Act := ⟨"Z1200000056", .inForce, [KzLaw.Acts.Z1200000056.«a1», KzLaw.Acts.Z1200000056.«a2», KzLaw.Acts.Z1200000056.«a2-1», KzLaw.Acts.Z1200000056.«a3», KzLaw.Acts.Z1200000056.«a3-1», KzLaw.Acts.Z1200000056.«a3-2», KzLaw.Acts.Z1200000056.«a3-3», KzLaw.Acts.Z1200000056.«a4», KzLaw.Acts.Z1200000056.«a5», KzLaw.Acts.Z1200000056.«a6», KzLaw.Acts.Z1200000056.«a7», KzLaw.Acts.Z1200000056.«a8», KzLaw.Acts.Z1200000056.«a9», KzLaw.Acts.Z1200000056.«a9-1», KzLaw.Acts.Z1200000056.«a9-2», KzLaw.Acts.Z1200000056.«a10», KzLaw.Acts.Z1200000056.«a11», KzLaw.Acts.Z1200000056.«a12», KzLaw.Acts.Z1200000056.«a13», KzLaw.Acts.Z1200000056.«a14», KzLaw.Acts.Z1200000056.«a14-1», KzLaw.Acts.Z1200000056.«a15», KzLaw.Acts.Z1200000056.«a16», KzLaw.Acts.Z1200000056.«a17», KzLaw.Acts.Z1200000056.«a18», KzLaw.Acts.Z1200000056.«a19», KzLaw.Acts.Z1200000056.«a20», KzLaw.Acts.Z1200000056.«a21», KzLaw.Acts.Z1200000056.«a22», KzLaw.Acts.Z1200000056.«a23», KzLaw.Acts.Z1200000056.«a24», KzLaw.Acts.Z1200000056.«a25», KzLaw.Acts.Z1200000056.«a25-1», KzLaw.Acts.Z1200000056.«a25-2», KzLaw.Acts.Z1200000056.«a25-3», KzLaw.Acts.Z1200000056.«a25-4», KzLaw.Acts.Z1200000056.«a25-5», KzLaw.Acts.Z1200000056.«a26», KzLaw.Acts.Z1200000056.«a27», KzLaw.Acts.Z1200000056.«a28», KzLaw.Acts.Z1200000056.«a29», KzLaw.Acts.Z1200000056.«a29-1», KzLaw.Acts.Z1200000056.«a29-2», KzLaw.Acts.Z1200000056.«a29-3», KzLaw.Acts.Z1200000056.«a29-4», KzLaw.Acts.Z1200000056.«a29-5», KzLaw.Acts.Z1200000056.«a29-6», KzLaw.Acts.Z1200000056.«a29-7», KzLaw.Acts.Z1200000056.«a29-8», KzLaw.Acts.Z1200000056.«a29-9», KzLaw.Acts.Z1200000056.«a29-10», KzLaw.Acts.Z1200000056.«a29-11», KzLaw.Acts.Z1200000056.«a29-12», KzLaw.Acts.Z1200000056.«a29-13», KzLaw.Acts.Z1200000056.«a30», KzLaw.Acts.Z1200000056.«a31», KzLaw.Acts.Z1200000056.«a31-1», KzLaw.Acts.Z1200000056.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1200000056
