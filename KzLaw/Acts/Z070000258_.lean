import KzLaw.Acts.Z070000258_.S0

/-! О государственных символах Республики Казахстан (constitutional-law, 2007-06-04); consolidated text as captured 2026-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385258.30/warc/CC-MAIN-20260809184318-20260809214318-00005.warc.gz -/

namespace KzLaw.Acts.Z070000258_
open KzLaw

noncomputable def act : Act := ⟨"Z070000258_", .inForce, [KzLaw.Acts.Z070000258_.«a1», KzLaw.Acts.Z070000258_.«a2», KzLaw.Acts.Z070000258_.«a3», KzLaw.Acts.Z070000258_.«a4», KzLaw.Acts.Z070000258_.«a5», KzLaw.Acts.Z070000258_.«a6», KzLaw.Acts.Z070000258_.«a7», KzLaw.Acts.Z070000258_.«a8», KzLaw.Acts.Z070000258_.«a9», KzLaw.Acts.Z070000258_.«a10», KzLaw.Acts.Z070000258_.«a11», KzLaw.Acts.Z070000258_.«a12», KzLaw.Acts.Z070000258_.«a13», KzLaw.Acts.Z070000258_.«a14», KzLaw.Acts.Z070000258_.«a15», KzLaw.Acts.Z070000258_.«a16», KzLaw.Acts.Z070000258_.«aannex1», KzLaw.Acts.Z070000258_.«aannex2», KzLaw.Acts.Z070000258_.«aannex3»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000258_
