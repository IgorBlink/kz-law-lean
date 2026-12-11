import KzLaw.Acts.Z030000440_.S0

/-! Об обязательном страховании гражданско-правовой ответственности аудиторских организаций (law, 2003-06-13); consolidated text as captured 2026-08-11:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385431.4/warc/CC-MAIN-20260811163319-20260811193319-00671.warc.gz -/

namespace KzLaw.Acts.Z030000440_
open KzLaw

noncomputable def act : Act := ⟨"Z030000440_", .inForce, [KzLaw.Acts.Z030000440_.«a1», KzLaw.Acts.Z030000440_.«a2», KzLaw.Acts.Z030000440_.«a3», KzLaw.Acts.Z030000440_.«a4», KzLaw.Acts.Z030000440_.«a4-1», KzLaw.Acts.Z030000440_.«a5», KzLaw.Acts.Z030000440_.«a6», KzLaw.Acts.Z030000440_.«a7», KzLaw.Acts.Z030000440_.«a7-1», KzLaw.Acts.Z030000440_.«a8», KzLaw.Acts.Z030000440_.«a8-1», KzLaw.Acts.Z030000440_.«a9», KzLaw.Acts.Z030000440_.«a10», KzLaw.Acts.Z030000440_.«a11», KzLaw.Acts.Z030000440_.«a12», KzLaw.Acts.Z030000440_.«a13», KzLaw.Acts.Z030000440_.«a14», KzLaw.Acts.Z030000440_.«a15», KzLaw.Acts.Z030000440_.«a16», KzLaw.Acts.Z030000440_.«a17», KzLaw.Acts.Z030000440_.«a18», KzLaw.Acts.Z030000440_.«a19», KzLaw.Acts.Z030000440_.«a19-1», KzLaw.Acts.Z030000440_.«a20», KzLaw.Acts.Z030000440_.«a21», KzLaw.Acts.Z030000440_.«a22», KzLaw.Acts.Z030000440_.«a23»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000440_
