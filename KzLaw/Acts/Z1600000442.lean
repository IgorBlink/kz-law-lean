import KzLaw.Acts.Z1600000442.S0

/-! Об использовании атомной энергии (law, 2016-01-12); consolidated text as captured 2026-07-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951123.52/warc/CC-MAIN-20260710070534-20260710100534-00988.warc.gz -/

namespace KzLaw.Acts.Z1600000442
open KzLaw

noncomputable def act : Act := ⟨"Z1600000442", .inForce, [KzLaw.Acts.Z1600000442.«a1», KzLaw.Acts.Z1600000442.«a2», KzLaw.Acts.Z1600000442.«a3», KzLaw.Acts.Z1600000442.«a4», KzLaw.Acts.Z1600000442.«a5», KzLaw.Acts.Z1600000442.«a6», KzLaw.Acts.Z1600000442.«a7», KzLaw.Acts.Z1600000442.«a7-1», KzLaw.Acts.Z1600000442.«a7-2», KzLaw.Acts.Z1600000442.«a7-3», KzLaw.Acts.Z1600000442.«a8», KzLaw.Acts.Z1600000442.«a9», KzLaw.Acts.Z1600000442.«a10», KzLaw.Acts.Z1600000442.«a11», KzLaw.Acts.Z1600000442.«a12», KzLaw.Acts.Z1600000442.«a13», KzLaw.Acts.Z1600000442.«a14», KzLaw.Acts.Z1600000442.«a15», KzLaw.Acts.Z1600000442.«a16», KzLaw.Acts.Z1600000442.«a17», KzLaw.Acts.Z1600000442.«a18», KzLaw.Acts.Z1600000442.«a19», KzLaw.Acts.Z1600000442.«a20», KzLaw.Acts.Z1600000442.«a21», KzLaw.Acts.Z1600000442.«a22», KzLaw.Acts.Z1600000442.«a23», KzLaw.Acts.Z1600000442.«a24», KzLaw.Acts.Z1600000442.«a25», KzLaw.Acts.Z1600000442.«a26», KzLaw.Acts.Z1600000442.«a26-1», KzLaw.Acts.Z1600000442.«a26-2», KzLaw.Acts.Z1600000442.«a26-3», KzLaw.Acts.Z1600000442.«a26-4», KzLaw.Acts.Z1600000442.«a26-5», KzLaw.Acts.Z1600000442.«a26-6», KzLaw.Acts.Z1600000442.«a26-7», KzLaw.Acts.Z1600000442.«a27», KzLaw.Acts.Z1600000442.«a28», KzLaw.Acts.Z1600000442.«a29»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000442
