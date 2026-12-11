import KzLaw.Acts.Z080000061_.S0

/-! Об аккредитации в области оценки соответствия (law, 2008-07-05); consolidated text as captured 2026-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385205.8/warc/CC-MAIN-20260809063011-20260809093011-00737.warc.gz -/

namespace KzLaw.Acts.Z080000061_
open KzLaw

noncomputable def act : Act := ⟨"Z080000061_", .inForce, [KzLaw.Acts.Z080000061_.«a1», KzLaw.Acts.Z080000061_.«a2», KzLaw.Acts.Z080000061_.«a3», KzLaw.Acts.Z080000061_.«a4», KzLaw.Acts.Z080000061_.«a5», KzLaw.Acts.Z080000061_.«a6», KzLaw.Acts.Z080000061_.«a7», KzLaw.Acts.Z080000061_.«a7-1», KzLaw.Acts.Z080000061_.«a8», KzLaw.Acts.Z080000061_.«a9», KzLaw.Acts.Z080000061_.«a10», KzLaw.Acts.Z080000061_.«a11», KzLaw.Acts.Z080000061_.«a12», KzLaw.Acts.Z080000061_.«a13», KzLaw.Acts.Z080000061_.«a14», KzLaw.Acts.Z080000061_.«a15», KzLaw.Acts.Z080000061_.«a16», KzLaw.Acts.Z080000061_.«a17», KzLaw.Acts.Z080000061_.«a18», KzLaw.Acts.Z080000061_.«a19», KzLaw.Acts.Z080000061_.«a20», KzLaw.Acts.Z080000061_.«a21», KzLaw.Acts.Z080000061_.«a22», KzLaw.Acts.Z080000061_.«a23», KzLaw.Acts.Z080000061_.«a24», KzLaw.Acts.Z080000061_.«a25», KzLaw.Acts.Z080000061_.«a26», KzLaw.Acts.Z080000061_.«a27», KzLaw.Acts.Z080000061_.«a28», KzLaw.Acts.Z080000061_.«a29», KzLaw.Acts.Z080000061_.«a30», KzLaw.Acts.Z080000061_.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z080000061_
