import KzLaw.Acts.Z930004200_.S0

/-! Об административно-территориальном устройстве Республики Казахстан (law, 1993-12-08); consolidated text as captured 2026-04-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775805908780.58/warc/CC-MAIN-20260413163432-20260413193432-00047.warc.gz -/

namespace KzLaw.Acts.Z930004200_
open KzLaw

noncomputable def act : Act := ⟨"Z930004200_", .inForce, [KzLaw.Acts.Z930004200_.«a1», KzLaw.Acts.Z930004200_.«a2», KzLaw.Acts.Z930004200_.«a3», KzLaw.Acts.Z930004200_.«a4», KzLaw.Acts.Z930004200_.«a5», KzLaw.Acts.Z930004200_.«a6», KzLaw.Acts.Z930004200_.«a7», KzLaw.Acts.Z930004200_.«a8», KzLaw.Acts.Z930004200_.«a9», KzLaw.Acts.Z930004200_.«a10», KzLaw.Acts.Z930004200_.«a11», KzLaw.Acts.Z930004200_.«a12», KzLaw.Acts.Z930004200_.«a13», KzLaw.Acts.Z930004200_.«a14», KzLaw.Acts.Z930004200_.«a14-1», KzLaw.Acts.Z930004200_.«a14-2», KzLaw.Acts.Z930004200_.«a15», KzLaw.Acts.Z930004200_.«a16»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z930004200_
