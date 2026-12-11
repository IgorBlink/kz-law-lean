import KzLaw.Acts.Z090000191_.S0

/-! О противодействии легализации (отмыванию) доходов, полученных преступным путем, финансированию терроризма и финансированию распространения оружия массового уничтожения (law, 2009-08-28); consolidated text as captured 2026-02-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-08/segments/1770395505898.17/warc/CC-MAIN-20260208095500-20260208125500-00211.warc.gz -/

namespace KzLaw.Acts.Z090000191_
open KzLaw

noncomputable def act : Act := ⟨"Z090000191_", .inForce, [KzLaw.Acts.Z090000191_.«a1», KzLaw.Acts.Z090000191_.«a2», KzLaw.Acts.Z090000191_.«a2-1», KzLaw.Acts.Z090000191_.«a2-2», KzLaw.Acts.Z090000191_.«a3», KzLaw.Acts.Z090000191_.«a4», KzLaw.Acts.Z090000191_.«a5», KzLaw.Acts.Z090000191_.«a6», KzLaw.Acts.Z090000191_.«a6-1», KzLaw.Acts.Z090000191_.«a7», KzLaw.Acts.Z090000191_.«a8», KzLaw.Acts.Z090000191_.«a9», KzLaw.Acts.Z090000191_.«a10», KzLaw.Acts.Z090000191_.«a10-1», KzLaw.Acts.Z090000191_.«a11», KzLaw.Acts.Z090000191_.«a11-1», KzLaw.Acts.Z090000191_.«a12», KzLaw.Acts.Z090000191_.«a12-1», KzLaw.Acts.Z090000191_.«a12-2», KzLaw.Acts.Z090000191_.«a12-3», KzLaw.Acts.Z090000191_.«a13», KzLaw.Acts.Z090000191_.«a14», KzLaw.Acts.Z090000191_.«a14-1», KzLaw.Acts.Z090000191_.«a15», KzLaw.Acts.Z090000191_.«a16», KzLaw.Acts.Z090000191_.«a17», KzLaw.Acts.Z090000191_.«a18», KzLaw.Acts.Z090000191_.«a19», KzLaw.Acts.Z090000191_.«a19-1», KzLaw.Acts.Z090000191_.«a19-2», KzLaw.Acts.Z090000191_.«a19-3», KzLaw.Acts.Z090000191_.«a19-4», KzLaw.Acts.Z090000191_.«a20», KzLaw.Acts.Z090000191_.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z090000191_
