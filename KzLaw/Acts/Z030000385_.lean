import KzLaw.Acts.Z030000385_.S0

/-! О семеноводстве (law, 2003-02-08); consolidated text as captured 2026-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385258.30/warc/CC-MAIN-20260809184318-20260809214318-00879.warc.gz -/

namespace KzLaw.Acts.Z030000385_
open KzLaw

noncomputable def act : Act := ⟨"Z030000385_", .inForce, [KzLaw.Acts.Z030000385_.«a1», KzLaw.Acts.Z030000385_.«a2», KzLaw.Acts.Z030000385_.«a3», KzLaw.Acts.Z030000385_.«a4», KzLaw.Acts.Z030000385_.«a5», KzLaw.Acts.Z030000385_.«a6», KzLaw.Acts.Z030000385_.«a6-1», KzLaw.Acts.Z030000385_.«a7», KzLaw.Acts.Z030000385_.«a8», KzLaw.Acts.Z030000385_.«a9», KzLaw.Acts.Z030000385_.«a10», KzLaw.Acts.Z030000385_.«a11», KzLaw.Acts.Z030000385_.«a12», KzLaw.Acts.Z030000385_.«a13», KzLaw.Acts.Z030000385_.«a14», KzLaw.Acts.Z030000385_.«a14-1», KzLaw.Acts.Z030000385_.«a15», KzLaw.Acts.Z030000385_.«a16», KzLaw.Acts.Z030000385_.«a17», KzLaw.Acts.Z030000385_.«a18», KzLaw.Acts.Z030000385_.«a19», KzLaw.Acts.Z030000385_.«a20», KzLaw.Acts.Z030000385_.«a21», KzLaw.Acts.Z030000385_.«a22», KzLaw.Acts.Z030000385_.«a23», KzLaw.Acts.Z030000385_.«a23-1», KzLaw.Acts.Z030000385_.«a23-2», KzLaw.Acts.Z030000385_.«a23-3», KzLaw.Acts.Z030000385_.«a23-4», KzLaw.Acts.Z030000385_.«a24», KzLaw.Acts.Z030000385_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000385_
