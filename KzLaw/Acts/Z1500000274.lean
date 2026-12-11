import KzLaw.Acts.Z1500000274.S0

/-! О Национальной гвардии Республики Казахстан (law, 2015-01-10); consolidated text as captured 2026-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385258.30/warc/CC-MAIN-20260809184318-20260809214318-00624.warc.gz -/

namespace KzLaw.Acts.Z1500000274
open KzLaw

noncomputable def act : Act := ⟨"Z1500000274", .inForce, [KzLaw.Acts.Z1500000274.«a1», KzLaw.Acts.Z1500000274.«a2», KzLaw.Acts.Z1500000274.«a3», KzLaw.Acts.Z1500000274.«a4», KzLaw.Acts.Z1500000274.«a5», KzLaw.Acts.Z1500000274.«a6», KzLaw.Acts.Z1500000274.«a7», KzLaw.Acts.Z1500000274.«a8», KzLaw.Acts.Z1500000274.«a9», KzLaw.Acts.Z1500000274.«a10», KzLaw.Acts.Z1500000274.«a11», KzLaw.Acts.Z1500000274.«a12», KzLaw.Acts.Z1500000274.«a13», KzLaw.Acts.Z1500000274.«a14», KzLaw.Acts.Z1500000274.«a15», KzLaw.Acts.Z1500000274.«a16», KzLaw.Acts.Z1500000274.«a17», KzLaw.Acts.Z1500000274.«a18», KzLaw.Acts.Z1500000274.«a19», KzLaw.Acts.Z1500000274.«a20», KzLaw.Acts.Z1500000274.«a21», KzLaw.Acts.Z1500000274.«a22», KzLaw.Acts.Z1500000274.«a23», KzLaw.Acts.Z1500000274.«a24», KzLaw.Acts.Z1500000274.«a25», KzLaw.Acts.Z1500000274.«a26», KzLaw.Acts.Z1500000274.«a27», KzLaw.Acts.Z1500000274.«a28», KzLaw.Acts.Z1500000274.«a29», KzLaw.Acts.Z1500000274.«a30», KzLaw.Acts.Z1500000274.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000274
