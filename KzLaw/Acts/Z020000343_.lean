import KzLaw.Acts.Z020000343_.S0

/-! О социальной и медико-педагогической коррекционной поддержке детей с ограниченными возможностями (law, 2002-07-11); consolidated text as captured 2026-07-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663952318.74/warc/CC-MAIN-20260720030358-20260720060358-00788.warc.gz -/

namespace KzLaw.Acts.Z020000343_
open KzLaw

noncomputable def act : Act := ⟨"Z020000343_", .inForce, [KzLaw.Acts.Z020000343_.«a1», KzLaw.Acts.Z020000343_.«a2», KzLaw.Acts.Z020000343_.«a3», KzLaw.Acts.Z020000343_.«a4», KzLaw.Acts.Z020000343_.«a5», KzLaw.Acts.Z020000343_.«a6», KzLaw.Acts.Z020000343_.«a7», KzLaw.Acts.Z020000343_.«a8», KzLaw.Acts.Z020000343_.«a9», KzLaw.Acts.Z020000343_.«a10», KzLaw.Acts.Z020000343_.«a11», KzLaw.Acts.Z020000343_.«a12», KzLaw.Acts.Z020000343_.«a13», KzLaw.Acts.Z020000343_.«a14», KzLaw.Acts.Z020000343_.«a15», KzLaw.Acts.Z020000343_.«a16», KzLaw.Acts.Z020000343_.«a17», KzLaw.Acts.Z020000343_.«a18», KzLaw.Acts.Z020000343_.«a19»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000343_
