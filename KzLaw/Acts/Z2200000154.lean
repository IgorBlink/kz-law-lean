import KzLaw.Acts.Z2200000154.S0

/-! Об Уполномоченном по правам человека в Республике Казахстан (constitutional-law, 2022-11-05); consolidated text as captured 2026-07-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951602.30/warc/CC-MAIN-20260712141702-20260712171702-00541.warc.gz -/

namespace KzLaw.Acts.Z2200000154
open KzLaw

noncomputable def act : Act := ⟨"Z2200000154", .inForce, [KzLaw.Acts.Z2200000154.«a1», KzLaw.Acts.Z2200000154.«a2», KzLaw.Acts.Z2200000154.«a3», KzLaw.Acts.Z2200000154.«a4», KzLaw.Acts.Z2200000154.«a5», KzLaw.Acts.Z2200000154.«a6», KzLaw.Acts.Z2200000154.«a7», KzLaw.Acts.Z2200000154.«a8», KzLaw.Acts.Z2200000154.«a9», KzLaw.Acts.Z2200000154.«a10», KzLaw.Acts.Z2200000154.«a11», KzLaw.Acts.Z2200000154.«a12», KzLaw.Acts.Z2200000154.«a13», KzLaw.Acts.Z2200000154.«a14», KzLaw.Acts.Z2200000154.«a15», KzLaw.Acts.Z2200000154.«a16», KzLaw.Acts.Z2200000154.«a17», KzLaw.Acts.Z2200000154.«a18», KzLaw.Acts.Z2200000154.«a19», KzLaw.Acts.Z2200000154.«a20», KzLaw.Acts.Z2200000154.«a21», KzLaw.Acts.Z2200000154.«a22», KzLaw.Acts.Z2200000154.«a23»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2200000154
