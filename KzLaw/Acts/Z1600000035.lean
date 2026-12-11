import KzLaw.Acts.Z1600000035.S0

/-! О контрразведывательной деятельности (law, 2016-12-28); consolidated text as captured 2026-02-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-08/segments/1770395505955.49/warc/CC-MAIN-20260209072213-20260209102213-00116.warc.gz -/

namespace KzLaw.Acts.Z1600000035
open KzLaw

noncomputable def act : Act := ⟨"Z1600000035", .inForce, [KzLaw.Acts.Z1600000035.«a1», KzLaw.Acts.Z1600000035.«a2», KzLaw.Acts.Z1600000035.«a3», KzLaw.Acts.Z1600000035.«a4», KzLaw.Acts.Z1600000035.«a5», KzLaw.Acts.Z1600000035.«a6», KzLaw.Acts.Z1600000035.«a7», KzLaw.Acts.Z1600000035.«a8», KzLaw.Acts.Z1600000035.«a9», KzLaw.Acts.Z1600000035.«a10», KzLaw.Acts.Z1600000035.«a11», KzLaw.Acts.Z1600000035.«a12», KzLaw.Acts.Z1600000035.«a13», KzLaw.Acts.Z1600000035.«a14», KzLaw.Acts.Z1600000035.«a15», KzLaw.Acts.Z1600000035.«a16», KzLaw.Acts.Z1600000035.«a17», KzLaw.Acts.Z1600000035.«a18», KzLaw.Acts.Z1600000035.«a19», KzLaw.Acts.Z1600000035.«a20», KzLaw.Acts.Z1600000035.«a21», KzLaw.Acts.Z1600000035.«a22»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000035
