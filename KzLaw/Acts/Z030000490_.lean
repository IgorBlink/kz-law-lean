import KzLaw.Acts.Z030000490_.S0

/-! О государственном мониторинге собственности в отраслях экономики, имеющих стратегическое значение (law, 2003-11-04); consolidated text as captured 2026-07-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951784.77/warc/CC-MAIN-20260716035414-20260716065414-00091.warc.gz -/

namespace KzLaw.Acts.Z030000490_
open KzLaw

noncomputable def act : Act := ⟨"Z030000490_", .inForce, [KzLaw.Acts.Z030000490_.«a1», KzLaw.Acts.Z030000490_.«a2», KzLaw.Acts.Z030000490_.«a3», KzLaw.Acts.Z030000490_.«a4», KzLaw.Acts.Z030000490_.«a5», KzLaw.Acts.Z030000490_.«a5-1», KzLaw.Acts.Z030000490_.«a6», KzLaw.Acts.Z030000490_.«a7», KzLaw.Acts.Z030000490_.«a8», KzLaw.Acts.Z030000490_.«a9», KzLaw.Acts.Z030000490_.«a10», KzLaw.Acts.Z030000490_.«a11», KzLaw.Acts.Z030000490_.«a12», KzLaw.Acts.Z030000490_.«a13», KzLaw.Acts.Z030000490_.«a14», KzLaw.Acts.Z030000490_.«a15», KzLaw.Acts.Z030000490_.«a16», KzLaw.Acts.Z030000490_.«a17», KzLaw.Acts.Z030000490_.«a18», KzLaw.Acts.Z030000490_.«a19», KzLaw.Acts.Z030000490_.«a20», KzLaw.Acts.Z030000490_.«a21», KzLaw.Acts.Z030000490_.«a22»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000490_
