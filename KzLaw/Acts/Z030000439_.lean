import KzLaw.Acts.Z030000439_.S0

/-! О государственном регулировании производства и оборота табачных изделий (law, 2003-06-12); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699802.46/warc/CC-MAIN-20260908114048-20260908144048-00604.warc.gz -/

namespace KzLaw.Acts.Z030000439_
open KzLaw

noncomputable def act : Act := ⟨"Z030000439_", .inForce, [KzLaw.Acts.Z030000439_.«a1», KzLaw.Acts.Z030000439_.«a2», KzLaw.Acts.Z030000439_.«a3», KzLaw.Acts.Z030000439_.«a4», KzLaw.Acts.Z030000439_.«a5», KzLaw.Acts.Z030000439_.«a6», KzLaw.Acts.Z030000439_.«a7», KzLaw.Acts.Z030000439_.«a8», KzLaw.Acts.Z030000439_.«a9», KzLaw.Acts.Z030000439_.«a10», KzLaw.Acts.Z030000439_.«a11», KzLaw.Acts.Z030000439_.«a12», KzLaw.Acts.Z030000439_.«a13», KzLaw.Acts.Z030000439_.«a14»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000439_
