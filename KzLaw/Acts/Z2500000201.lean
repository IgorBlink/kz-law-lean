import KzLaw.Acts.Z2500000201.S0

/-! О территориальной обороне Республики Казахстан (law, 2025-06-30); consolidated text as captured 2026-07-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951755.90/warc/CC-MAIN-20260715184519-20260715214519-00514.warc.gz -/

namespace KzLaw.Acts.Z2500000201
open KzLaw

noncomputable def act : Act := ⟨"Z2500000201", .inForce, [KzLaw.Acts.Z2500000201.«a1», KzLaw.Acts.Z2500000201.«a2», KzLaw.Acts.Z2500000201.«a3», KzLaw.Acts.Z2500000201.«a4», KzLaw.Acts.Z2500000201.«a5», KzLaw.Acts.Z2500000201.«a6», KzLaw.Acts.Z2500000201.«a7», KzLaw.Acts.Z2500000201.«a8», KzLaw.Acts.Z2500000201.«a9», KzLaw.Acts.Z2500000201.«a10», KzLaw.Acts.Z2500000201.«a11», KzLaw.Acts.Z2500000201.«a12», KzLaw.Acts.Z2500000201.«a13», KzLaw.Acts.Z2500000201.«a14», KzLaw.Acts.Z2500000201.«a15», KzLaw.Acts.Z2500000201.«a16», KzLaw.Acts.Z2500000201.«a17», KzLaw.Acts.Z2500000201.«a18», KzLaw.Acts.Z2500000201.«a19», KzLaw.Acts.Z2500000201.«a20», KzLaw.Acts.Z2500000201.«a21», KzLaw.Acts.Z2500000201.«a22», KzLaw.Acts.Z2500000201.«a23», KzLaw.Acts.Z2500000201.«a24», KzLaw.Acts.Z2500000201.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2500000201
