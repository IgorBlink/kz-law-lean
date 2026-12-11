import KzLaw.Acts.Z040000576_.S0

/-! Об инвестиционных и венчурных фондах (law, 2004-07-07); consolidated text as captured 2026-08-11:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385431.4/warc/CC-MAIN-20260811163319-20260811193319-00331.warc.gz -/

namespace KzLaw.Acts.Z040000576_
open KzLaw

noncomputable def act : Act := ⟨"Z040000576_", .inForce, [KzLaw.Acts.Z040000576_.«a1», KzLaw.Acts.Z040000576_.«a2», KzLaw.Acts.Z040000576_.«a3», KzLaw.Acts.Z040000576_.«a3-1», KzLaw.Acts.Z040000576_.«a4», KzLaw.Acts.Z040000576_.«a4-1», KzLaw.Acts.Z040000576_.«a5», KzLaw.Acts.Z040000576_.«a6», KzLaw.Acts.Z040000576_.«a7», KzLaw.Acts.Z040000576_.«a8», KzLaw.Acts.Z040000576_.«a9», KzLaw.Acts.Z040000576_.«a10», KzLaw.Acts.Z040000576_.«a11», KzLaw.Acts.Z040000576_.«a12», KzLaw.Acts.Z040000576_.«a13», KzLaw.Acts.Z040000576_.«a14», KzLaw.Acts.Z040000576_.«a15», KzLaw.Acts.Z040000576_.«a16», KzLaw.Acts.Z040000576_.«a17», KzLaw.Acts.Z040000576_.«a18», KzLaw.Acts.Z040000576_.«a19», KzLaw.Acts.Z040000576_.«a20», KzLaw.Acts.Z040000576_.«a21», KzLaw.Acts.Z040000576_.«a22», KzLaw.Acts.Z040000576_.«a23», KzLaw.Acts.Z040000576_.«a24», KzLaw.Acts.Z040000576_.«a25», KzLaw.Acts.Z040000576_.«a26», KzLaw.Acts.Z040000576_.«a27», KzLaw.Acts.Z040000576_.«a28», KzLaw.Acts.Z040000576_.«a29», KzLaw.Acts.Z040000576_.«a30», KzLaw.Acts.Z040000576_.«a31», KzLaw.Acts.Z040000576_.«a32», KzLaw.Acts.Z040000576_.«a33», KzLaw.Acts.Z040000576_.«a34», KzLaw.Acts.Z040000576_.«a35», KzLaw.Acts.Z040000576_.«a36», KzLaw.Acts.Z040000576_.«a37», KzLaw.Acts.Z040000576_.«a38», KzLaw.Acts.Z040000576_.«a39», KzLaw.Acts.Z040000576_.«a40», KzLaw.Acts.Z040000576_.«a41», KzLaw.Acts.Z040000576_.«a42», KzLaw.Acts.Z040000576_.«a43», KzLaw.Acts.Z040000576_.«a44», KzLaw.Acts.Z040000576_.«a45», KzLaw.Acts.Z040000576_.«a46», KzLaw.Acts.Z040000576_.«a46-1», KzLaw.Acts.Z040000576_.«a46-2», KzLaw.Acts.Z040000576_.«a46-3», KzLaw.Acts.Z040000576_.«a46-4», KzLaw.Acts.Z040000576_.«a46-5», KzLaw.Acts.Z040000576_.«a46-6», KzLaw.Acts.Z040000576_.«a46-7», KzLaw.Acts.Z040000576_.«a46-8», KzLaw.Acts.Z040000576_.«a46-9», KzLaw.Acts.Z040000576_.«a46-10», KzLaw.Acts.Z040000576_.«a47», KzLaw.Acts.Z040000576_.«a48»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z040000576_
