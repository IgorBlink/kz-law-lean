import KzLaw.Acts.Z070000219_.S0

/-! Об игорном бизнесе (law, 2007-01-12); consolidated text as captured 2026-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699862.16/warc/CC-MAIN-20260909120442-20260909150442-00577.warc.gz -/

namespace KzLaw.Acts.Z070000219_
open KzLaw

noncomputable def act : Act := ⟨"Z070000219_", .inForce, [KzLaw.Acts.Z070000219_.«a1», KzLaw.Acts.Z070000219_.«a1-1», KzLaw.Acts.Z070000219_.«a2», KzLaw.Acts.Z070000219_.«a3», KzLaw.Acts.Z070000219_.«a4», KzLaw.Acts.Z070000219_.«a5», KzLaw.Acts.Z070000219_.«a6», KzLaw.Acts.Z070000219_.«a6-1», KzLaw.Acts.Z070000219_.«a7», KzLaw.Acts.Z070000219_.«a8», KzLaw.Acts.Z070000219_.«a9», KzLaw.Acts.Z070000219_.«a10», KzLaw.Acts.Z070000219_.«a11», KzLaw.Acts.Z070000219_.«a12», KzLaw.Acts.Z070000219_.«a12-1», KzLaw.Acts.Z070000219_.«a12-2», KzLaw.Acts.Z070000219_.«a12-3», KzLaw.Acts.Z070000219_.«a13», KzLaw.Acts.Z070000219_.«a14», KzLaw.Acts.Z070000219_.«a15», KzLaw.Acts.Z070000219_.«a15-1», KzLaw.Acts.Z070000219_.«a16», KzLaw.Acts.Z070000219_.«a16-1», KzLaw.Acts.Z070000219_.«a16-2», KzLaw.Acts.Z070000219_.«a16-3», KzLaw.Acts.Z070000219_.«a17»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000219_
