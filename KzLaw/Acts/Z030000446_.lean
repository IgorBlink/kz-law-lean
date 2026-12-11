import KzLaw.Acts.Z030000446_.S0

/-! Об обязательном страховании гражданско-правовой ответственности владельцев транспортных средств (law, 2003-07-01); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699862.16/warc/CC-MAIN-20260909120442-20260909150442-00857.warc.gz -/

namespace KzLaw.Acts.Z030000446_
open KzLaw

noncomputable def act : Act := ⟨"Z030000446_", .inForce, [KzLaw.Acts.Z030000446_.«a1», KzLaw.Acts.Z030000446_.«a2», KzLaw.Acts.Z030000446_.«a3», KzLaw.Acts.Z030000446_.«a4», KzLaw.Acts.Z030000446_.«a5», KzLaw.Acts.Z030000446_.«a6», KzLaw.Acts.Z030000446_.«a7», KzLaw.Acts.Z030000446_.«a8», KzLaw.Acts.Z030000446_.«a8-1», KzLaw.Acts.Z030000446_.«a8-2», KzLaw.Acts.Z030000446_.«a8-3», KzLaw.Acts.Z030000446_.«a9», KzLaw.Acts.Z030000446_.«a10», KzLaw.Acts.Z030000446_.«a11», KzLaw.Acts.Z030000446_.«a12», KzLaw.Acts.Z030000446_.«a12-1», KzLaw.Acts.Z030000446_.«a13», KzLaw.Acts.Z030000446_.«a14», KzLaw.Acts.Z030000446_.«a15», KzLaw.Acts.Z030000446_.«a16», KzLaw.Acts.Z030000446_.«a17», KzLaw.Acts.Z030000446_.«a18», KzLaw.Acts.Z030000446_.«a18-1», KzLaw.Acts.Z030000446_.«a19», KzLaw.Acts.Z030000446_.«a20», KzLaw.Acts.Z030000446_.«a20-1», KzLaw.Acts.Z030000446_.«a21», KzLaw.Acts.Z030000446_.«a22», KzLaw.Acts.Z030000446_.«a22-1», KzLaw.Acts.Z030000446_.«a22-2», KzLaw.Acts.Z030000446_.«a23», KzLaw.Acts.Z030000446_.«a24», KzLaw.Acts.Z030000446_.«a25», KzLaw.Acts.Z030000446_.«a26», KzLaw.Acts.Z030000446_.«a26-1», KzLaw.Acts.Z030000446_.«a27», KzLaw.Acts.Z030000446_.«a28», KzLaw.Acts.Z030000446_.«a29», KzLaw.Acts.Z030000446_.«a29-1», KzLaw.Acts.Z030000446_.«a30», KzLaw.Acts.Z030000446_.«a30-1», KzLaw.Acts.Z030000446_.«a30-2», KzLaw.Acts.Z030000446_.«a30-3», KzLaw.Acts.Z030000446_.«a30-4», KzLaw.Acts.Z030000446_.«a31», KzLaw.Acts.Z030000446_.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000446_
