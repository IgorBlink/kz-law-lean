import KzLaw.Acts.Z050000054_.S0

/-! О международных договорах Республики Казахстан (law, 2005-05-30); consolidated text as captured 2026-04-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775805908721.20/warc/CC-MAIN-20260413040425-20260413070425-00314.warc.gz -/

namespace KzLaw.Acts.Z050000054_
open KzLaw

noncomputable def act : Act := ⟨"Z050000054_", .inForce, [KzLaw.Acts.Z050000054_.«a1», KzLaw.Acts.Z050000054_.«a1-1», KzLaw.Acts.Z050000054_.«a1-2», KzLaw.Acts.Z050000054_.«a2», KzLaw.Acts.Z050000054_.«a2-1», KzLaw.Acts.Z050000054_.«a2-2», KzLaw.Acts.Z050000054_.«a2-3», KzLaw.Acts.Z050000054_.«a3», KzLaw.Acts.Z050000054_.«a4», KzLaw.Acts.Z050000054_.«a4-1», KzLaw.Acts.Z050000054_.«a5», KzLaw.Acts.Z050000054_.«a6», KzLaw.Acts.Z050000054_.«a7», KzLaw.Acts.Z050000054_.«a8», KzLaw.Acts.Z050000054_.«a9», KzLaw.Acts.Z050000054_.«a10», KzLaw.Acts.Z050000054_.«a11», KzLaw.Acts.Z050000054_.«a12», KzLaw.Acts.Z050000054_.«a13», KzLaw.Acts.Z050000054_.«a14», KzLaw.Acts.Z050000054_.«a15», KzLaw.Acts.Z050000054_.«a16», KzLaw.Acts.Z050000054_.«a17», KzLaw.Acts.Z050000054_.«a18», KzLaw.Acts.Z050000054_.«a19», KzLaw.Acts.Z050000054_.«a20», KzLaw.Acts.Z050000054_.«a20-1», KzLaw.Acts.Z050000054_.«a21», KzLaw.Acts.Z050000054_.«a22», KzLaw.Acts.Z050000054_.«a23», KzLaw.Acts.Z050000054_.«a24», KzLaw.Acts.Z050000054_.«a25», KzLaw.Acts.Z050000054_.«a26», KzLaw.Acts.Z050000054_.«a27», KzLaw.Acts.Z050000054_.«a28», KzLaw.Acts.Z050000054_.«a29», KzLaw.Acts.Z050000054_.«a30», KzLaw.Acts.Z050000054_.«a31», KzLaw.Acts.Z050000054_.«a31-1», KzLaw.Acts.Z050000054_.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z050000054_
