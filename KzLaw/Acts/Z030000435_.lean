import KzLaw.Acts.Z030000435_.S0

/-! Об обязательном страховании гражданско-правовой ответственности частных нотариусов (law, 2003-06-11); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951895.57/warc/CC-MAIN-20260717072942-20260717102942-00480.warc.gz -/

namespace KzLaw.Acts.Z030000435_
open KzLaw

noncomputable def act : Act := ⟨"Z030000435_", .inForce, [KzLaw.Acts.Z030000435_.«a1», KzLaw.Acts.Z030000435_.«a2», KzLaw.Acts.Z030000435_.«a3», KzLaw.Acts.Z030000435_.«a4», KzLaw.Acts.Z030000435_.«a4-1», KzLaw.Acts.Z030000435_.«a4-2», KzLaw.Acts.Z030000435_.«a5», KzLaw.Acts.Z030000435_.«a6», KzLaw.Acts.Z030000435_.«a7», KzLaw.Acts.Z030000435_.«a8», KzLaw.Acts.Z030000435_.«a8-1», KzLaw.Acts.Z030000435_.«a9», KzLaw.Acts.Z030000435_.«a10», KzLaw.Acts.Z030000435_.«a11», KzLaw.Acts.Z030000435_.«a12», KzLaw.Acts.Z030000435_.«a13», KzLaw.Acts.Z030000435_.«a14», KzLaw.Acts.Z030000435_.«a15», KzLaw.Acts.Z030000435_.«a16», KzLaw.Acts.Z030000435_.«a17», KzLaw.Acts.Z030000435_.«a18», KzLaw.Acts.Z030000435_.«a19», KzLaw.Acts.Z030000435_.«a19-1», KzLaw.Acts.Z030000435_.«a20», KzLaw.Acts.Z030000435_.«a21», KzLaw.Acts.Z030000435_.«a22», KzLaw.Acts.Z030000435_.«a23»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000435_
