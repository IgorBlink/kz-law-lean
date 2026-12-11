import KzLaw.Acts.Z960000003_.S0

/-! Об общественных объединениях (law, 1996-05-31); consolidated text as captured 2026-08-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091674763.85/warc/CC-MAIN-20260817221418-20260818011418-00381.warc.gz -/

namespace KzLaw.Acts.Z960000003_
open KzLaw

noncomputable def act : Act := ⟨"Z960000003_", .inForce, [KzLaw.Acts.Z960000003_.«a1», KzLaw.Acts.Z960000003_.«a2», KzLaw.Acts.Z960000003_.«a3», KzLaw.Acts.Z960000003_.«a4», KzLaw.Acts.Z960000003_.«a5», KzLaw.Acts.Z960000003_.«a6», KzLaw.Acts.Z960000003_.«a7», KzLaw.Acts.Z960000003_.«a7-1», KzLaw.Acts.Z960000003_.«a8», KzLaw.Acts.Z960000003_.«a9», KzLaw.Acts.Z960000003_.«a10», KzLaw.Acts.Z960000003_.«a11», KzLaw.Acts.Z960000003_.«a12», KzLaw.Acts.Z960000003_.«a13», KzLaw.Acts.Z960000003_.«a14», KzLaw.Acts.Z960000003_.«a15», KzLaw.Acts.Z960000003_.«a16», KzLaw.Acts.Z960000003_.«a17», KzLaw.Acts.Z960000003_.«a18», KzLaw.Acts.Z960000003_.«a19», KzLaw.Acts.Z960000003_.«a20», KzLaw.Acts.Z960000003_.«a21», KzLaw.Acts.Z960000003_.«a22», KzLaw.Acts.Z960000003_.«a23», KzLaw.Acts.Z960000003_.«a24»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z960000003_
