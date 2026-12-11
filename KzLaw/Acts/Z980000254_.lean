import KzLaw.Acts.Z980000254_.S0

/-! О регистрации залога движимого имущества (law, 1998-06-30); consolidated text as captured 2026-02-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-08/segments/1770395505858.79/warc/CC-MAIN-20260207214431-20260208004431-00169.warc.gz -/

namespace KzLaw.Acts.Z980000254_
open KzLaw

noncomputable def act : Act := ⟨"Z980000254_", .inForce, [KzLaw.Acts.Z980000254_.«a1», KzLaw.Acts.Z980000254_.«a2», KzLaw.Acts.Z980000254_.«a2-1», KzLaw.Acts.Z980000254_.«a3», KzLaw.Acts.Z980000254_.«a3-1», KzLaw.Acts.Z980000254_.«a4», KzLaw.Acts.Z980000254_.«a5», KzLaw.Acts.Z980000254_.«a6», KzLaw.Acts.Z980000254_.«a7», KzLaw.Acts.Z980000254_.«a8», KzLaw.Acts.Z980000254_.«a9», KzLaw.Acts.Z980000254_.«a9-1», KzLaw.Acts.Z980000254_.«a9-2», KzLaw.Acts.Z980000254_.«a9-3», KzLaw.Acts.Z980000254_.«a9-4», KzLaw.Acts.Z980000254_.«a10», KzLaw.Acts.Z980000254_.«a11», KzLaw.Acts.Z980000254_.«a12», KzLaw.Acts.Z980000254_.«a13», KzLaw.Acts.Z980000254_.«a14», KzLaw.Acts.Z980000254_.«a15», KzLaw.Acts.Z980000254_.«a16», KzLaw.Acts.Z980000254_.«a17», KzLaw.Acts.Z980000254_.«a18», KzLaw.Acts.Z980000254_.«a19», KzLaw.Acts.Z980000254_.«a20», KzLaw.Acts.Z980000254_.«a21», KzLaw.Acts.Z980000254_.«a22», KzLaw.Acts.Z980000254_.«a23»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000254_
