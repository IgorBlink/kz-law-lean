import KzLaw.Acts.Z010000142_.S0

/-! О некоммерческих организациях (law, 2001-01-16); consolidated text as captured 2026-02-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-08/segments/1770395505955.49/warc/CC-MAIN-20260209072213-20260209102213-00605.warc.gz -/

namespace KzLaw.Acts.Z010000142_
open KzLaw

noncomputable def act : Act := ⟨"Z010000142_", .inForce, [KzLaw.Acts.Z010000142_.«a1», KzLaw.Acts.Z010000142_.«a2», KzLaw.Acts.Z010000142_.«a3», KzLaw.Acts.Z010000142_.«a4», KzLaw.Acts.Z010000142_.«a5», KzLaw.Acts.Z010000142_.«a6», KzLaw.Acts.Z010000142_.«a7», KzLaw.Acts.Z010000142_.«a8», KzLaw.Acts.Z010000142_.«a9», KzLaw.Acts.Z010000142_.«a10», KzLaw.Acts.Z010000142_.«a11», KzLaw.Acts.Z010000142_.«a12», KzLaw.Acts.Z010000142_.«a13», KzLaw.Acts.Z010000142_.«a14», KzLaw.Acts.Z010000142_.«a15», KzLaw.Acts.Z010000142_.«a16», KzLaw.Acts.Z010000142_.«a17», KzLaw.Acts.Z010000142_.«a18», KzLaw.Acts.Z010000142_.«a19», KzLaw.Acts.Z010000142_.«a20», KzLaw.Acts.Z010000142_.«a21», KzLaw.Acts.Z010000142_.«a22», KzLaw.Acts.Z010000142_.«a23», KzLaw.Acts.Z010000142_.«a24», KzLaw.Acts.Z010000142_.«a25», KzLaw.Acts.Z010000142_.«a26», KzLaw.Acts.Z010000142_.«a27», KzLaw.Acts.Z010000142_.«a28», KzLaw.Acts.Z010000142_.«a29», KzLaw.Acts.Z010000142_.«a30», KzLaw.Acts.Z010000142_.«a31», KzLaw.Acts.Z010000142_.«a32», KzLaw.Acts.Z010000142_.«a33», KzLaw.Acts.Z010000142_.«a34», KzLaw.Acts.Z010000142_.«a35», KzLaw.Acts.Z010000142_.«a36», KzLaw.Acts.Z010000142_.«a37», KzLaw.Acts.Z010000142_.«a38», KzLaw.Acts.Z010000142_.«a39», KzLaw.Acts.Z010000142_.«a40», KzLaw.Acts.Z010000142_.«a41», KzLaw.Acts.Z010000142_.«a42», KzLaw.Acts.Z010000142_.«a43»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000142_
