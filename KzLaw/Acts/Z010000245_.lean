import KzLaw.Acts.Z010000245_.S0

/-! Об автомобильных дорогах (law, 2001-07-17); consolidated text as captured 2026-04-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775805909603.95/warc/CC-MAIN-20260420052925-20260420082925-00874.warc.gz -/

namespace KzLaw.Acts.Z010000245_
open KzLaw

noncomputable def act : Act := ⟨"Z010000245_", .inForce, [KzLaw.Acts.Z010000245_.«a1», KzLaw.Acts.Z010000245_.«a2», KzLaw.Acts.Z010000245_.«a3», KzLaw.Acts.Z010000245_.«a4», KzLaw.Acts.Z010000245_.«a4-1», KzLaw.Acts.Z010000245_.«a5», KzLaw.Acts.Z010000245_.«a5-1», KzLaw.Acts.Z010000245_.«a5-2», KzLaw.Acts.Z010000245_.«a5-3», KzLaw.Acts.Z010000245_.«a6», KzLaw.Acts.Z010000245_.«a7», KzLaw.Acts.Z010000245_.«a8», KzLaw.Acts.Z010000245_.«a9», KzLaw.Acts.Z010000245_.«a10», KzLaw.Acts.Z010000245_.«a11», KzLaw.Acts.Z010000245_.«a12», KzLaw.Acts.Z010000245_.«a13», KzLaw.Acts.Z010000245_.«a14», KzLaw.Acts.Z010000245_.«a15», KzLaw.Acts.Z010000245_.«a16», KzLaw.Acts.Z010000245_.«a17», KzLaw.Acts.Z010000245_.«a18», KzLaw.Acts.Z010000245_.«a19», KzLaw.Acts.Z010000245_.«a19-1», KzLaw.Acts.Z010000245_.«a19-2», KzLaw.Acts.Z010000245_.«a19-3», KzLaw.Acts.Z010000245_.«a19-4», KzLaw.Acts.Z010000245_.«a19-5», KzLaw.Acts.Z010000245_.«a20», KzLaw.Acts.Z010000245_.«a21», KzLaw.Acts.Z010000245_.«a22», KzLaw.Acts.Z010000245_.«a23», KzLaw.Acts.Z010000245_.«a24», KzLaw.Acts.Z010000245_.«a25», KzLaw.Acts.Z010000245_.«a26», KzLaw.Acts.Z010000245_.«a27», KzLaw.Acts.Z010000245_.«a29», KzLaw.Acts.Z010000245_.«a30»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000245_
