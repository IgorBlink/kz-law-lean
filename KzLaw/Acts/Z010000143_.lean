import KzLaw.Acts.Z010000143_.S0

/-! О зерне (law, 2001-01-19); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951904.31/warc/CC-MAIN-20260717103357-20260717133357-00636.warc.gz -/

namespace KzLaw.Acts.Z010000143_
open KzLaw

noncomputable def act : Act := ⟨"Z010000143_", .inForce, [KzLaw.Acts.Z010000143_.«a1», KzLaw.Acts.Z010000143_.«a2», KzLaw.Acts.Z010000143_.«a3», KzLaw.Acts.Z010000143_.«a4», KzLaw.Acts.Z010000143_.«a5», KzLaw.Acts.Z010000143_.«a6», KzLaw.Acts.Z010000143_.«a6-1», KzLaw.Acts.Z010000143_.«a6-2», KzLaw.Acts.Z010000143_.«a6-3», KzLaw.Acts.Z010000143_.«a6-4», KzLaw.Acts.Z010000143_.«a7», KzLaw.Acts.Z010000143_.«a7-1», KzLaw.Acts.Z010000143_.«a7-2», KzLaw.Acts.Z010000143_.«a8», KzLaw.Acts.Z010000143_.«a9», KzLaw.Acts.Z010000143_.«a9-1», KzLaw.Acts.Z010000143_.«a9-2», KzLaw.Acts.Z010000143_.«a9-3», KzLaw.Acts.Z010000143_.«a9-4», KzLaw.Acts.Z010000143_.«a9-5», KzLaw.Acts.Z010000143_.«a9-6», KzLaw.Acts.Z010000143_.«a9-7», KzLaw.Acts.Z010000143_.«a9-8», KzLaw.Acts.Z010000143_.«a10», KzLaw.Acts.Z010000143_.«a12-1», KzLaw.Acts.Z010000143_.«a12-2», KzLaw.Acts.Z010000143_.«a12-3», KzLaw.Acts.Z010000143_.«a13», KzLaw.Acts.Z010000143_.«a13-1», KzLaw.Acts.Z010000143_.«a14», KzLaw.Acts.Z010000143_.«a15», KzLaw.Acts.Z010000143_.«a16», KzLaw.Acts.Z010000143_.«a16-1», KzLaw.Acts.Z010000143_.«a17», KzLaw.Acts.Z010000143_.«a18», KzLaw.Acts.Z010000143_.«a19», KzLaw.Acts.Z010000143_.«a20», KzLaw.Acts.Z010000143_.«a21», KzLaw.Acts.Z010000143_.«a22», KzLaw.Acts.Z010000143_.«a23», KzLaw.Acts.Z010000143_.«a24», KzLaw.Acts.Z010000143_.«a24-1», KzLaw.Acts.Z010000143_.«a25», KzLaw.Acts.Z010000143_.«a26», KzLaw.Acts.Z010000143_.«a27», KzLaw.Acts.Z010000143_.«a28», KzLaw.Acts.Z010000143_.«a29», KzLaw.Acts.Z010000143_.«a30», KzLaw.Acts.Z010000143_.«a31», KzLaw.Acts.Z010000143_.«a32», KzLaw.Acts.Z010000143_.«a33», KzLaw.Acts.Z010000143_.«a33-1», KzLaw.Acts.Z010000143_.«a33-2», KzLaw.Acts.Z010000143_.«a34», KzLaw.Acts.Z010000143_.«a35», KzLaw.Acts.Z010000143_.«a36», KzLaw.Acts.Z010000143_.«a37», KzLaw.Acts.Z010000143_.«a38», KzLaw.Acts.Z010000143_.«a39», KzLaw.Acts.Z010000143_.«a39-1», KzLaw.Acts.Z010000143_.«a40», KzLaw.Acts.Z010000143_.«a40-1», KzLaw.Acts.Z010000143_.«a41», KzLaw.Acts.Z010000143_.«a41-1», KzLaw.Acts.Z010000143_.«a41-2», KzLaw.Acts.Z010000143_.«a41-3», KzLaw.Acts.Z010000143_.«a41-4», KzLaw.Acts.Z010000143_.«a42»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000143_
