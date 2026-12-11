import KzLaw.Acts.Z080000070_.S0

/-! Об Ассамблее народа Казахстана (law, 2008-10-20); consolidated text as captured 2026-04-22:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775806210626.96/warc/CC-MAIN-20260422072350-20260422102350-00667.warc.gz -/

namespace KzLaw.Acts.Z080000070_
open KzLaw

noncomputable def act : Act := ⟨"Z080000070_", .inForce, [KzLaw.Acts.Z080000070_.«a1», KzLaw.Acts.Z080000070_.«a2», KzLaw.Acts.Z080000070_.«a3», KzLaw.Acts.Z080000070_.«a4», KzLaw.Acts.Z080000070_.«a5», KzLaw.Acts.Z080000070_.«a6», KzLaw.Acts.Z080000070_.«a7», KzLaw.Acts.Z080000070_.«a8», KzLaw.Acts.Z080000070_.«a9», KzLaw.Acts.Z080000070_.«a10», KzLaw.Acts.Z080000070_.«a10-1», KzLaw.Acts.Z080000070_.«a11», KzLaw.Acts.Z080000070_.«a12», KzLaw.Acts.Z080000070_.«a13», KzLaw.Acts.Z080000070_.«a13-1», KzLaw.Acts.Z080000070_.«a14», KzLaw.Acts.Z080000070_.«a14-1», KzLaw.Acts.Z080000070_.«a15», KzLaw.Acts.Z080000070_.«a16», KzLaw.Acts.Z080000070_.«a17», KzLaw.Acts.Z080000070_.«a18», KzLaw.Acts.Z080000070_.«a19», KzLaw.Acts.Z080000070_.«a19-1», KzLaw.Acts.Z080000070_.«a20»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z080000070_
