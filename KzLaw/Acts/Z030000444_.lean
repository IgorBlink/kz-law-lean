import KzLaw.Acts.Z030000444_.S0

/-! Об обязательном страховании гражданско-правовой ответственности перевозчика перед пассажирами (law, 2003-07-01); consolidated text as captured 2025-11-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439647531.81/warc/CC-MAIN-20251117205931-20251117235931-00410.warc.gz -/

namespace KzLaw.Acts.Z030000444_
open KzLaw

noncomputable def act : Act := ⟨"Z030000444_", .inForce, [KzLaw.Acts.Z030000444_.«a1», KzLaw.Acts.Z030000444_.«a2», KzLaw.Acts.Z030000444_.«a3», KzLaw.Acts.Z030000444_.«a4», KzLaw.Acts.Z030000444_.«a5», KzLaw.Acts.Z030000444_.«a6», KzLaw.Acts.Z030000444_.«a7», KzLaw.Acts.Z030000444_.«a8», KzLaw.Acts.Z030000444_.«a9», KzLaw.Acts.Z030000444_.«a10», KzLaw.Acts.Z030000444_.«a10-1», KzLaw.Acts.Z030000444_.«a11», KzLaw.Acts.Z030000444_.«a12», KzLaw.Acts.Z030000444_.«a13», KzLaw.Acts.Z030000444_.«a14», KzLaw.Acts.Z030000444_.«a15», KzLaw.Acts.Z030000444_.«a16», KzLaw.Acts.Z030000444_.«a17», KzLaw.Acts.Z030000444_.«a18», KzLaw.Acts.Z030000444_.«a19», KzLaw.Acts.Z030000444_.«a20», KzLaw.Acts.Z030000444_.«a21», KzLaw.Acts.Z030000444_.«a22», KzLaw.Acts.Z030000444_.«a23», KzLaw.Acts.Z030000444_.«a24», KzLaw.Acts.Z030000444_.«a24-1», KzLaw.Acts.Z030000444_.«a25», KzLaw.Acts.Z030000444_.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000444_
