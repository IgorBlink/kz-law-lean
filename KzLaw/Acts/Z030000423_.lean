import KzLaw.Acts.Z030000423_.S0

/-! О Фонде гарантирования страховых выплат (law, 2003-06-03); consolidated text as captured 2026-03-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-12/segments/1772687556954.99/warc/CC-MAIN-20260316170135-20260316200135-00842.warc.gz -/

namespace KzLaw.Acts.Z030000423_
open KzLaw

noncomputable def act : Act := ⟨"Z030000423_", .inForce, [KzLaw.Acts.Z030000423_.«a1», KzLaw.Acts.Z030000423_.«a2», KzLaw.Acts.Z030000423_.«a2-1», KzLaw.Acts.Z030000423_.«a3», KzLaw.Acts.Z030000423_.«a3-1», KzLaw.Acts.Z030000423_.«a3-2», KzLaw.Acts.Z030000423_.«a4», KzLaw.Acts.Z030000423_.«a4-1», KzLaw.Acts.Z030000423_.«a5», KzLaw.Acts.Z030000423_.«a6», KzLaw.Acts.Z030000423_.«a6-1», KzLaw.Acts.Z030000423_.«a6-2», KzLaw.Acts.Z030000423_.«a7», KzLaw.Acts.Z030000423_.«a8», KzLaw.Acts.Z030000423_.«a8-1», KzLaw.Acts.Z030000423_.«a9», KzLaw.Acts.Z030000423_.«a10», KzLaw.Acts.Z030000423_.«a11», KzLaw.Acts.Z030000423_.«a12», KzLaw.Acts.Z030000423_.«a13», KzLaw.Acts.Z030000423_.«a14», KzLaw.Acts.Z030000423_.«a15», KzLaw.Acts.Z030000423_.«a15-1», KzLaw.Acts.Z030000423_.«a16», KzLaw.Acts.Z030000423_.«a17», KzLaw.Acts.Z030000423_.«a17-1», KzLaw.Acts.Z030000423_.«a17-2», KzLaw.Acts.Z030000423_.«a17-3», KzLaw.Acts.Z030000423_.«a17-4», KzLaw.Acts.Z030000423_.«a17-5», KzLaw.Acts.Z030000423_.«a18», KzLaw.Acts.Z030000423_.«a19», KzLaw.Acts.Z030000423_.«a20», KzLaw.Acts.Z030000423_.«a21», KzLaw.Acts.Z030000423_.«a21-1», KzLaw.Acts.Z030000423_.«a22», KzLaw.Acts.Z030000423_.«a23», KzLaw.Acts.Z030000423_.«a24»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000423_
