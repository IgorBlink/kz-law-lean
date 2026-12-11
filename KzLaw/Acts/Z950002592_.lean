import KzLaw.Acts.Z950002592_.S0

/-! О республиканском референдуме (constitutional-law, ); consolidated text as captured 2026-05-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213377589.60/warc/CC-MAIN-20260513090400-20260513120400-00196.warc.gz -/

namespace KzLaw.Acts.Z950002592_
open KzLaw

noncomputable def act : Act := ⟨"Z950002592_", .inForce, [KzLaw.Acts.Z950002592_.«a1», KzLaw.Acts.Z950002592_.«a2», KzLaw.Acts.Z950002592_.«a3», KzLaw.Acts.Z950002592_.«a4», KzLaw.Acts.Z950002592_.«a5», KzLaw.Acts.Z950002592_.«a6», KzLaw.Acts.Z950002592_.«a7», KzLaw.Acts.Z950002592_.«a7-1», KzLaw.Acts.Z950002592_.«a8», KzLaw.Acts.Z950002592_.«a9», KzLaw.Acts.Z950002592_.«a10», KzLaw.Acts.Z950002592_.«a11», KzLaw.Acts.Z950002592_.«a12», KzLaw.Acts.Z950002592_.«a13», KzLaw.Acts.Z950002592_.«a14», KzLaw.Acts.Z950002592_.«a15», KzLaw.Acts.Z950002592_.«a16», KzLaw.Acts.Z950002592_.«a17», KzLaw.Acts.Z950002592_.«a18», KzLaw.Acts.Z950002592_.«a19», KzLaw.Acts.Z950002592_.«a20», KzLaw.Acts.Z950002592_.«a21», KzLaw.Acts.Z950002592_.«a22», KzLaw.Acts.Z950002592_.«a23», KzLaw.Acts.Z950002592_.«a24», KzLaw.Acts.Z950002592_.«a25», KzLaw.Acts.Z950002592_.«a26», KzLaw.Acts.Z950002592_.«a27», KzLaw.Acts.Z950002592_.«a28», KzLaw.Acts.Z950002592_.«a29», KzLaw.Acts.Z950002592_.«a30», KzLaw.Acts.Z950002592_.«a31», KzLaw.Acts.Z950002592_.«a31-1», KzLaw.Acts.Z950002592_.«a32», KzLaw.Acts.Z950002592_.«a33», KzLaw.Acts.Z950002592_.«a34», KzLaw.Acts.Z950002592_.«a35», KzLaw.Acts.Z950002592_.«a36», KzLaw.Acts.Z950002592_.«a37»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z950002592_
