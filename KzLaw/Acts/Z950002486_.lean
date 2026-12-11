import KzLaw.Acts.Z950002486_.S0

/-! О производственном кооперативе (law, 1995-10-05); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699802.46/warc/CC-MAIN-20260908114048-20260908144048-00568.warc.gz -/

namespace KzLaw.Acts.Z950002486_
open KzLaw

noncomputable def act : Act := ⟨"Z950002486_", .inForce, [KzLaw.Acts.Z950002486_.«a1», KzLaw.Acts.Z950002486_.«a1-1», KzLaw.Acts.Z950002486_.«a1-2», KzLaw.Acts.Z950002486_.«a2», KzLaw.Acts.Z950002486_.«a2-1», KzLaw.Acts.Z950002486_.«a3», KzLaw.Acts.Z950002486_.«a4», KzLaw.Acts.Z950002486_.«a5», KzLaw.Acts.Z950002486_.«a6», KzLaw.Acts.Z950002486_.«a7», KzLaw.Acts.Z950002486_.«a8», KzLaw.Acts.Z950002486_.«a9», KzLaw.Acts.Z950002486_.«a10», KzLaw.Acts.Z950002486_.«a10-1», KzLaw.Acts.Z950002486_.«a11», KzLaw.Acts.Z950002486_.«a12», KzLaw.Acts.Z950002486_.«a13», KzLaw.Acts.Z950002486_.«a14», KzLaw.Acts.Z950002486_.«a15», KzLaw.Acts.Z950002486_.«a16», KzLaw.Acts.Z950002486_.«a17», KzLaw.Acts.Z950002486_.«a17-1», KzLaw.Acts.Z950002486_.«a18», KzLaw.Acts.Z950002486_.«a18-1», KzLaw.Acts.Z950002486_.«a19», KzLaw.Acts.Z950002486_.«a20», KzLaw.Acts.Z950002486_.«a21», KzLaw.Acts.Z950002486_.«a22», KzLaw.Acts.Z950002486_.«a23», KzLaw.Acts.Z950002486_.«a24», KzLaw.Acts.Z950002486_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z950002486_
