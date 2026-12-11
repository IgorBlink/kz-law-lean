import KzLaw.Acts.Z1400000199.S0

/-! Об органах внутренних дел Республики Казахстан (law, 2014-04-23); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699802.46/warc/CC-MAIN-20260908114048-20260908144048-00545.warc.gz -/

namespace KzLaw.Acts.Z1400000199
open KzLaw

noncomputable def act : Act := ⟨"Z1400000199", .inForce, [KzLaw.Acts.Z1400000199.«a1», KzLaw.Acts.Z1400000199.«a2», KzLaw.Acts.Z1400000199.«a3», KzLaw.Acts.Z1400000199.«a4», KzLaw.Acts.Z1400000199.«a5», KzLaw.Acts.Z1400000199.«a6», KzLaw.Acts.Z1400000199.«a7», KzLaw.Acts.Z1400000199.«a8», KzLaw.Acts.Z1400000199.«a9», KzLaw.Acts.Z1400000199.«a9-1», KzLaw.Acts.Z1400000199.«a10», KzLaw.Acts.Z1400000199.«a11», KzLaw.Acts.Z1400000199.«a12», KzLaw.Acts.Z1400000199.«a13», KzLaw.Acts.Z1400000199.«a14», KzLaw.Acts.Z1400000199.«a15», KzLaw.Acts.Z1400000199.«a16», KzLaw.Acts.Z1400000199.«a17», KzLaw.Acts.Z1400000199.«a18», KzLaw.Acts.Z1400000199.«a19», KzLaw.Acts.Z1400000199.«a20», KzLaw.Acts.Z1400000199.«a21», KzLaw.Acts.Z1400000199.«a22», KzLaw.Acts.Z1400000199.«a23», KzLaw.Acts.Z1400000199.«a24», KzLaw.Acts.Z1400000199.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1400000199
