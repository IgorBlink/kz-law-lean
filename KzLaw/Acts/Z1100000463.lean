import KzLaw.Acts.Z1100000463.S0

/-! О государственном регулировании производства и оборота отдельных видов нефтепродуктов (law, 2011-07-20); consolidated text as captured 2026-08-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385953.65/warc/CC-MAIN-20260816062741-20260816092741-00774.warc.gz -/

namespace KzLaw.Acts.Z1100000463
open KzLaw

noncomputable def act : Act := ⟨"Z1100000463", .inForce, [KzLaw.Acts.Z1100000463.«a1», KzLaw.Acts.Z1100000463.«a2», KzLaw.Acts.Z1100000463.«a3», KzLaw.Acts.Z1100000463.«a4», KzLaw.Acts.Z1100000463.«a5», KzLaw.Acts.Z1100000463.«a6», KzLaw.Acts.Z1100000463.«a7», KzLaw.Acts.Z1100000463.«a8», KzLaw.Acts.Z1100000463.«a9», KzLaw.Acts.Z1100000463.«a10», KzLaw.Acts.Z1100000463.«a11», KzLaw.Acts.Z1100000463.«a11-1», KzLaw.Acts.Z1100000463.«a12», KzLaw.Acts.Z1100000463.«a13», KzLaw.Acts.Z1100000463.«a14», KzLaw.Acts.Z1100000463.«a15», KzLaw.Acts.Z1100000463.«a16», KzLaw.Acts.Z1100000463.«a17», KzLaw.Acts.Z1100000463.«a18», KzLaw.Acts.Z1100000463.«a19», KzLaw.Acts.Z1100000463.«a20», KzLaw.Acts.Z1100000463.«a21», KzLaw.Acts.Z1100000463.«a22», KzLaw.Acts.Z1100000463.«a23», KzLaw.Acts.Z1100000463.«a24», KzLaw.Acts.Z1100000463.«a25», KzLaw.Acts.Z1100000463.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1100000463
