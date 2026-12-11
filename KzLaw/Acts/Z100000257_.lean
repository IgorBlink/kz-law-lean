import KzLaw.Acts.Z100000257_.S0

/-! О государственной статистике (law, 2010-03-19); consolidated text as captured 2026-08-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091674763.85/warc/CC-MAIN-20260817221418-20260818011418-00822.warc.gz -/

namespace KzLaw.Acts.Z100000257_
open KzLaw

noncomputable def act : Act := ⟨"Z100000257_", .inForce, [KzLaw.Acts.Z100000257_.«a1», KzLaw.Acts.Z100000257_.«a2», KzLaw.Acts.Z100000257_.«a3», KzLaw.Acts.Z100000257_.«a4», KzLaw.Acts.Z100000257_.«a5», KzLaw.Acts.Z100000257_.«a6», KzLaw.Acts.Z100000257_.«a7», KzLaw.Acts.Z100000257_.«a8», KzLaw.Acts.Z100000257_.«a9», KzLaw.Acts.Z100000257_.«a10», KzLaw.Acts.Z100000257_.«a11», KzLaw.Acts.Z100000257_.«a12», KzLaw.Acts.Z100000257_.«a12-1», KzLaw.Acts.Z100000257_.«a12-2», KzLaw.Acts.Z100000257_.«a13», KzLaw.Acts.Z100000257_.«a14», KzLaw.Acts.Z100000257_.«a15», KzLaw.Acts.Z100000257_.«a16», KzLaw.Acts.Z100000257_.«a17», KzLaw.Acts.Z100000257_.«a18», KzLaw.Acts.Z100000257_.«a19», KzLaw.Acts.Z100000257_.«a20», KzLaw.Acts.Z100000257_.«a21», KzLaw.Acts.Z100000257_.«a22», KzLaw.Acts.Z100000257_.«a23», KzLaw.Acts.Z100000257_.«a23-1», KzLaw.Acts.Z100000257_.«a24», KzLaw.Acts.Z100000257_.«a25», KzLaw.Acts.Z100000257_.«a26», KzLaw.Acts.Z100000257_.«a27», KzLaw.Acts.Z100000257_.«a28»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z100000257_
