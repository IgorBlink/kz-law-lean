import KzLaw.Acts.Z060000169_.S0

/-! Об обязательном гарантировании депозитов, размещенных в банках второго уровня Республики Казахстан (law, 2006-07-07); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699897.38/warc/CC-MAIN-20260909211506-20260910001506-00021.warc.gz -/

namespace KzLaw.Acts.Z060000169_
open KzLaw

noncomputable def act : Act := ⟨"Z060000169_", .inForce, [KzLaw.Acts.Z060000169_.«a1», KzLaw.Acts.Z060000169_.«a2», KzLaw.Acts.Z060000169_.«a2-1», KzLaw.Acts.Z060000169_.«a3», KzLaw.Acts.Z060000169_.«a4», KzLaw.Acts.Z060000169_.«a5», KzLaw.Acts.Z060000169_.«a6», KzLaw.Acts.Z060000169_.«a7», KzLaw.Acts.Z060000169_.«a8», KzLaw.Acts.Z060000169_.«a8-1», KzLaw.Acts.Z060000169_.«a9», KzLaw.Acts.Z060000169_.«a10», KzLaw.Acts.Z060000169_.«a11», KzLaw.Acts.Z060000169_.«a12», KzLaw.Acts.Z060000169_.«a13», KzLaw.Acts.Z060000169_.«a14», KzLaw.Acts.Z060000169_.«a15», KzLaw.Acts.Z060000169_.«a16», KzLaw.Acts.Z060000169_.«a17», KzLaw.Acts.Z060000169_.«a18», KzLaw.Acts.Z060000169_.«a19», KzLaw.Acts.Z060000169_.«a20», KzLaw.Acts.Z060000169_.«a21», KzLaw.Acts.Z060000169_.«a21-1», KzLaw.Acts.Z060000169_.«a22», KzLaw.Acts.Z060000169_.«a23», KzLaw.Acts.Z060000169_.«a24», KzLaw.Acts.Z060000169_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z060000169_
