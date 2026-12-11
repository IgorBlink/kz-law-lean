import KzLaw.Acts.Z060000207_.S0

/-! О культуре (law, 2006-12-15); consolidated text as captured 2026-09-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699737.33/warc/CC-MAIN-20260907142525-20260907172525-00984.warc.gz -/

namespace KzLaw.Acts.Z060000207_
open KzLaw

noncomputable def act : Act := ⟨"Z060000207_", .inForce, [KzLaw.Acts.Z060000207_.«a1», KzLaw.Acts.Z060000207_.«a2», KzLaw.Acts.Z060000207_.«a3», KzLaw.Acts.Z060000207_.«a4», KzLaw.Acts.Z060000207_.«a5», KzLaw.Acts.Z060000207_.«a6», KzLaw.Acts.Z060000207_.«a7», KzLaw.Acts.Z060000207_.«a8», KzLaw.Acts.Z060000207_.«a9», KzLaw.Acts.Z060000207_.«a9-1», KzLaw.Acts.Z060000207_.«a10», KzLaw.Acts.Z060000207_.«a11», KzLaw.Acts.Z060000207_.«a12», KzLaw.Acts.Z060000207_.«a12-1», KzLaw.Acts.Z060000207_.«a13», KzLaw.Acts.Z060000207_.«a14», KzLaw.Acts.Z060000207_.«a15», KzLaw.Acts.Z060000207_.«a15-1», KzLaw.Acts.Z060000207_.«a16», KzLaw.Acts.Z060000207_.«a17», KzLaw.Acts.Z060000207_.«a17-1», KzLaw.Acts.Z060000207_.«a18», KzLaw.Acts.Z060000207_.«a18-1», KzLaw.Acts.Z060000207_.«a18-2», KzLaw.Acts.Z060000207_.«a19», KzLaw.Acts.Z060000207_.«a19-1», KzLaw.Acts.Z060000207_.«a19-2», KzLaw.Acts.Z060000207_.«a19-3», KzLaw.Acts.Z060000207_.«a20», KzLaw.Acts.Z060000207_.«a20-1», KzLaw.Acts.Z060000207_.«a21», KzLaw.Acts.Z060000207_.«a22», KzLaw.Acts.Z060000207_.«a22-1», KzLaw.Acts.Z060000207_.«a23», KzLaw.Acts.Z060000207_.«a24», KzLaw.Acts.Z060000207_.«a24-1», KzLaw.Acts.Z060000207_.«a24-2», KzLaw.Acts.Z060000207_.«a24-3», KzLaw.Acts.Z060000207_.«a24-4», KzLaw.Acts.Z060000207_.«a25», KzLaw.Acts.Z060000207_.«a26», KzLaw.Acts.Z060000207_.«a27», KzLaw.Acts.Z060000207_.«a28», KzLaw.Acts.Z060000207_.«a28-1», KzLaw.Acts.Z060000207_.«a28-2», KzLaw.Acts.Z060000207_.«a28-3», KzLaw.Acts.Z060000207_.«a28-4», KzLaw.Acts.Z060000207_.«a28-5», KzLaw.Acts.Z060000207_.«a28-6», KzLaw.Acts.Z060000207_.«a29», KzLaw.Acts.Z060000207_.«a30», KzLaw.Acts.Z060000207_.«a31», KzLaw.Acts.Z060000207_.«a32», KzLaw.Acts.Z060000207_.«a33», KzLaw.Acts.Z060000207_.«a34», KzLaw.Acts.Z060000207_.«a35», KzLaw.Acts.Z060000207_.«a36», KzLaw.Acts.Z060000207_.«a37», KzLaw.Acts.Z060000207_.«a38», KzLaw.Acts.Z060000207_.«a39», KzLaw.Acts.Z060000207_.«a40»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z060000207_
