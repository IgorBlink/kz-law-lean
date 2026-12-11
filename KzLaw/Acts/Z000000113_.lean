import KzLaw.Acts.Z000000113_.S0

/-! О детских деревнях семейного типа и домах юношества (law, 2000-12-13); consolidated text as captured 2026-05-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213680315.97/warc/CC-MAIN-20260518174101-20260518204101-00953.warc.gz -/

namespace KzLaw.Acts.Z000000113_
open KzLaw

noncomputable def act : Act := ⟨"Z000000113_", .inForce, [KzLaw.Acts.Z000000113_.«a1», KzLaw.Acts.Z000000113_.«a2», KzLaw.Acts.Z000000113_.«a3», KzLaw.Acts.Z000000113_.«a4», KzLaw.Acts.Z000000113_.«a5», KzLaw.Acts.Z000000113_.«a6», KzLaw.Acts.Z000000113_.«a7», KzLaw.Acts.Z000000113_.«a8», KzLaw.Acts.Z000000113_.«a9», KzLaw.Acts.Z000000113_.«a10», KzLaw.Acts.Z000000113_.«a11», KzLaw.Acts.Z000000113_.«a12», KzLaw.Acts.Z000000113_.«a13», KzLaw.Acts.Z000000113_.«a14», KzLaw.Acts.Z000000113_.«a15», KzLaw.Acts.Z000000113_.«a16», KzLaw.Acts.Z000000113_.«a17», KzLaw.Acts.Z000000113_.«a18», KzLaw.Acts.Z000000113_.«a19», KzLaw.Acts.Z000000113_.«a20», KzLaw.Acts.Z000000113_.«a21», KzLaw.Acts.Z000000113_.«a22», KzLaw.Acts.Z000000113_.«a23», KzLaw.Acts.Z000000113_.«a24», KzLaw.Acts.Z000000113_.«a25», KzLaw.Acts.Z000000113_.«a26», KzLaw.Acts.Z000000113_.«a27», KzLaw.Acts.Z000000113_.«a28», KzLaw.Acts.Z000000113_.«a29», KzLaw.Acts.Z000000113_.«a30», KzLaw.Acts.Z000000113_.«a31», KzLaw.Acts.Z000000113_.«a32», KzLaw.Acts.Z000000113_.«a33», KzLaw.Acts.Z000000113_.«a34», KzLaw.Acts.Z000000113_.«a35», KzLaw.Acts.Z000000113_.«a36», KzLaw.Acts.Z000000113_.«a37»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z000000113_
