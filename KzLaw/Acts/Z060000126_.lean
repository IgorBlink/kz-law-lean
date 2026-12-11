import KzLaw.Acts.Z060000126_.S0

/-! О проектном финансировании и секьюритизации (law, 2006-02-20); consolidated text as captured 2026-06-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687572766.4/warc/CC-MAIN-20260612164309-20260612194309-00084.warc.gz -/

namespace KzLaw.Acts.Z060000126_
open KzLaw

noncomputable def act : Act := ⟨"Z060000126_", .inForce, [KzLaw.Acts.Z060000126_.«a1», KzLaw.Acts.Z060000126_.«a2», KzLaw.Acts.Z060000126_.«a2-1», KzLaw.Acts.Z060000126_.«a2-2», KzLaw.Acts.Z060000126_.«a3», KzLaw.Acts.Z060000126_.«a4», KzLaw.Acts.Z060000126_.«a4-1», KzLaw.Acts.Z060000126_.«a4-2», KzLaw.Acts.Z060000126_.«a5», KzLaw.Acts.Z060000126_.«a5-1», KzLaw.Acts.Z060000126_.«a6», KzLaw.Acts.Z060000126_.«a6-1», KzLaw.Acts.Z060000126_.«a6-2», KzLaw.Acts.Z060000126_.«a6-3», KzLaw.Acts.Z060000126_.«a6-4», KzLaw.Acts.Z060000126_.«a6-5», KzLaw.Acts.Z060000126_.«a6-6», KzLaw.Acts.Z060000126_.«a6-7», KzLaw.Acts.Z060000126_.«a6-8», KzLaw.Acts.Z060000126_.«a6-9», KzLaw.Acts.Z060000126_.«a6-10», KzLaw.Acts.Z060000126_.«a7», KzLaw.Acts.Z060000126_.«a8», KzLaw.Acts.Z060000126_.«a9», KzLaw.Acts.Z060000126_.«a10», KzLaw.Acts.Z060000126_.«a11», KzLaw.Acts.Z060000126_.«a12», KzLaw.Acts.Z060000126_.«a13», KzLaw.Acts.Z060000126_.«a14», KzLaw.Acts.Z060000126_.«a14-1», KzLaw.Acts.Z060000126_.«a14-2», KzLaw.Acts.Z060000126_.«a14-3», KzLaw.Acts.Z060000126_.«a15», KzLaw.Acts.Z060000126_.«a16»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z060000126_
