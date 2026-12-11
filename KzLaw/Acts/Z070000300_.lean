import KzLaw.Acts.Z070000300_.S0

/-! Об экспортном контроле (law, 2007-07-21); consolidated text as captured 2026-05-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213679103.88/warc/CC-MAIN-20260518022707-20260518052707-00743.warc.gz -/

namespace KzLaw.Acts.Z070000300_
open KzLaw

noncomputable def act : Act := ⟨"Z070000300_", .inForce, [KzLaw.Acts.Z070000300_.«a1», KzLaw.Acts.Z070000300_.«a2», KzLaw.Acts.Z070000300_.«a3», KzLaw.Acts.Z070000300_.«a4», KzLaw.Acts.Z070000300_.«a5», KzLaw.Acts.Z070000300_.«a6», KzLaw.Acts.Z070000300_.«a7», KzLaw.Acts.Z070000300_.«a8», KzLaw.Acts.Z070000300_.«a9», KzLaw.Acts.Z070000300_.«a10», KzLaw.Acts.Z070000300_.«a11», KzLaw.Acts.Z070000300_.«a12», KzLaw.Acts.Z070000300_.«a13», KzLaw.Acts.Z070000300_.«a14», KzLaw.Acts.Z070000300_.«a15», KzLaw.Acts.Z070000300_.«a16», KzLaw.Acts.Z070000300_.«a17», KzLaw.Acts.Z070000300_.«a18», KzLaw.Acts.Z070000300_.«a19», KzLaw.Acts.Z070000300_.«a20»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000300_
