import KzLaw.Acts.Z1800000167.S0

/-! О валютном регулировании и валютном контроле (law, 2018-07-02); consolidated text as captured 2026-09-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699737.33/warc/CC-MAIN-20260907142525-20260907172525-00542.warc.gz -/

namespace KzLaw.Acts.Z1800000167
open KzLaw

noncomputable def act : Act := ⟨"Z1800000167", .inForce, [KzLaw.Acts.Z1800000167.«a1», KzLaw.Acts.Z1800000167.«a2», KzLaw.Acts.Z1800000167.«a3», KzLaw.Acts.Z1800000167.«a4», KzLaw.Acts.Z1800000167.«a5», KzLaw.Acts.Z1800000167.«a6», KzLaw.Acts.Z1800000167.«a7», KzLaw.Acts.Z1800000167.«a8», KzLaw.Acts.Z1800000167.«a9», KzLaw.Acts.Z1800000167.«a10», KzLaw.Acts.Z1800000167.«a11», KzLaw.Acts.Z1800000167.«a12», KzLaw.Acts.Z1800000167.«a13», KzLaw.Acts.Z1800000167.«a14», KzLaw.Acts.Z1800000167.«a15», KzLaw.Acts.Z1800000167.«a16», KzLaw.Acts.Z1800000167.«a17», KzLaw.Acts.Z1800000167.«a18», KzLaw.Acts.Z1800000167.«a19», KzLaw.Acts.Z1800000167.«a20», KzLaw.Acts.Z1800000167.«a20-1», KzLaw.Acts.Z1800000167.«a21», KzLaw.Acts.Z1800000167.«a22», KzLaw.Acts.Z1800000167.«a23», KzLaw.Acts.Z1800000167.«a24», KzLaw.Acts.Z1800000167.«a25», KzLaw.Acts.Z1800000167.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1800000167
