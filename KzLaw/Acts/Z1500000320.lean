import KzLaw.Acts.Z1500000320.S0

/-! О миротворческой деятельности Республики Казахстан (law, 2015-06-15); consolidated text as captured 2025-07-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-30/segments/1751906235605.94/warc/CC-MAIN-20250720052416-20250720082416-00393.warc.gz -/

namespace KzLaw.Acts.Z1500000320
open KzLaw

noncomputable def act : Act := ⟨"Z1500000320", .inForce, [KzLaw.Acts.Z1500000320.«a1», KzLaw.Acts.Z1500000320.«a2», KzLaw.Acts.Z1500000320.«a3», KzLaw.Acts.Z1500000320.«a4», KzLaw.Acts.Z1500000320.«a5», KzLaw.Acts.Z1500000320.«a6», KzLaw.Acts.Z1500000320.«a7», KzLaw.Acts.Z1500000320.«a8», KzLaw.Acts.Z1500000320.«a9», KzLaw.Acts.Z1500000320.«a10», KzLaw.Acts.Z1500000320.«a11», KzLaw.Acts.Z1500000320.«a12», KzLaw.Acts.Z1500000320.«a13», KzLaw.Acts.Z1500000320.«a14», KzLaw.Acts.Z1500000320.«a15», KzLaw.Acts.Z1500000320.«a16», KzLaw.Acts.Z1500000320.«a17», KzLaw.Acts.Z1500000320.«a18», KzLaw.Acts.Z1500000320.«a19», KzLaw.Acts.Z1500000320.«a20», KzLaw.Acts.Z1500000320.«a21», KzLaw.Acts.Z1500000320.«a22», KzLaw.Acts.Z1500000320.«a23», KzLaw.Acts.Z1500000320.«a24», KzLaw.Acts.Z1500000320.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000320
