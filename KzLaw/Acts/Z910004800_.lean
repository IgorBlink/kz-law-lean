import KzLaw.Acts.Z910004800_.S0

/-! О гражданстве Республики Казахстан (law, ); consolidated text as captured 2026-08-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385515.44/warc/CC-MAIN-20260812135259-20260812165259-00423.warc.gz -/

namespace KzLaw.Acts.Z910004800_
open KzLaw

noncomputable def act : Act := ⟨"Z910004800_", .inForce, [KzLaw.Acts.Z910004800_.«a1», KzLaw.Acts.Z910004800_.«a2», KzLaw.Acts.Z910004800_.«a2-1», KzLaw.Acts.Z910004800_.«a3», KzLaw.Acts.Z910004800_.«a4», KzLaw.Acts.Z910004800_.«a5», KzLaw.Acts.Z910004800_.«a6», KzLaw.Acts.Z910004800_.«a7», KzLaw.Acts.Z910004800_.«a8», KzLaw.Acts.Z910004800_.«a9», KzLaw.Acts.Z910004800_.«a10», KzLaw.Acts.Z910004800_.«a11», KzLaw.Acts.Z910004800_.«a11-1», KzLaw.Acts.Z910004800_.«a12», KzLaw.Acts.Z910004800_.«a13», KzLaw.Acts.Z910004800_.«a14», KzLaw.Acts.Z910004800_.«a15», KzLaw.Acts.Z910004800_.«a16», KzLaw.Acts.Z910004800_.«a16-1», KzLaw.Acts.Z910004800_.«a17», KzLaw.Acts.Z910004800_.«a18», KzLaw.Acts.Z910004800_.«a18-1», KzLaw.Acts.Z910004800_.«a19», KzLaw.Acts.Z910004800_.«a20», KzLaw.Acts.Z910004800_.«a20-1», KzLaw.Acts.Z910004800_.«a21», KzLaw.Acts.Z910004800_.«a22», KzLaw.Acts.Z910004800_.«a23», KzLaw.Acts.Z910004800_.«a24», KzLaw.Acts.Z910004800_.«a25», KzLaw.Acts.Z910004800_.«a26», KzLaw.Acts.Z910004800_.«a27», KzLaw.Acts.Z910004800_.«a28», KzLaw.Acts.Z910004800_.«a29», KzLaw.Acts.Z910004800_.«a30», KzLaw.Acts.Z910004800_.«a31», KzLaw.Acts.Z910004800_.«a32», KzLaw.Acts.Z910004800_.«a33», KzLaw.Acts.Z910004800_.«a34», KzLaw.Acts.Z910004800_.«a35», KzLaw.Acts.Z910004800_.«a36», KzLaw.Acts.Z910004800_.«a37», KzLaw.Acts.Z910004800_.«a38», KzLaw.Acts.Z910004800_.«a39», KzLaw.Acts.Z910004800_.«a40», KzLaw.Acts.Z910004800_.«a41»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z910004800_
