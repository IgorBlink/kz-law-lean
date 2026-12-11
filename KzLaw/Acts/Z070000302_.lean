import KzLaw.Acts.Z070000302_.S0

/-! О безопасности химической продукции (law, 2007-07-21); consolidated text as captured 2026-04-22:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775806214018.91/warc/CC-MAIN-20260422225539-20260423015539-00190.warc.gz -/

namespace KzLaw.Acts.Z070000302_
open KzLaw

noncomputable def act : Act := ⟨"Z070000302_", .inForce, [KzLaw.Acts.Z070000302_.«a1», KzLaw.Acts.Z070000302_.«a2», KzLaw.Acts.Z070000302_.«a3», KzLaw.Acts.Z070000302_.«a4», KzLaw.Acts.Z070000302_.«a5», KzLaw.Acts.Z070000302_.«a6», KzLaw.Acts.Z070000302_.«a7», KzLaw.Acts.Z070000302_.«a8», KzLaw.Acts.Z070000302_.«a8-1», KzLaw.Acts.Z070000302_.«a8-2», KzLaw.Acts.Z070000302_.«a9», KzLaw.Acts.Z070000302_.«a10», KzLaw.Acts.Z070000302_.«a11», KzLaw.Acts.Z070000302_.«a12», KzLaw.Acts.Z070000302_.«a13», KzLaw.Acts.Z070000302_.«a14», KzLaw.Acts.Z070000302_.«a15», KzLaw.Acts.Z070000302_.«a16», KzLaw.Acts.Z070000302_.«a17», KzLaw.Acts.Z070000302_.«a18», KzLaw.Acts.Z070000302_.«a19», KzLaw.Acts.Z070000302_.«a20», KzLaw.Acts.Z070000302_.«a21», KzLaw.Acts.Z070000302_.«a22», KzLaw.Acts.Z070000302_.«a23», KzLaw.Acts.Z070000302_.«a24», KzLaw.Acts.Z070000302_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000302_
