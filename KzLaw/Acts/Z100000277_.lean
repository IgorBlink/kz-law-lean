import KzLaw.Acts.Z100000277_.S0

/-! О внешней разведке (law, 2010-05-22); consolidated text as captured 2026-05-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213680315.97/warc/CC-MAIN-20260518174101-20260518204101-00129.warc.gz -/

namespace KzLaw.Acts.Z100000277_
open KzLaw

noncomputable def act : Act := ⟨"Z100000277_", .inForce, [KzLaw.Acts.Z100000277_.«a1», KzLaw.Acts.Z100000277_.«a2», KzLaw.Acts.Z100000277_.«a3», KzLaw.Acts.Z100000277_.«a3-1», KzLaw.Acts.Z100000277_.«a4», KzLaw.Acts.Z100000277_.«a5», KzLaw.Acts.Z100000277_.«a6», KzLaw.Acts.Z100000277_.«a7», KzLaw.Acts.Z100000277_.«a8», KzLaw.Acts.Z100000277_.«a9», KzLaw.Acts.Z100000277_.«a9-1», KzLaw.Acts.Z100000277_.«a10», KzLaw.Acts.Z100000277_.«a11», KzLaw.Acts.Z100000277_.«a12», KzLaw.Acts.Z100000277_.«a12-1», KzLaw.Acts.Z100000277_.«a13», KzLaw.Acts.Z100000277_.«a14», KzLaw.Acts.Z100000277_.«a15», KzLaw.Acts.Z100000277_.«a16», KzLaw.Acts.Z100000277_.«a16-1», KzLaw.Acts.Z100000277_.«a16-2», KzLaw.Acts.Z100000277_.«a16-3», KzLaw.Acts.Z100000277_.«a17», KzLaw.Acts.Z100000277_.«a18», KzLaw.Acts.Z100000277_.«a19», KzLaw.Acts.Z100000277_.«a20», KzLaw.Acts.Z100000277_.«a21», KzLaw.Acts.Z100000277_.«a22»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z100000277_
