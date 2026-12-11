import KzLaw.Acts.Z980000279_.S0

/-! О наркотических средствах, психотропных веществах, их аналогах и прекурсорах и мерах противодействия их незаконному обороту и злоупотреблению ими (law, 1998-07-10); consolidated text as captured 2026-05-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213377106.75/warc/CC-MAIN-20260520213931-20260521003931-00631.warc.gz -/

namespace KzLaw.Acts.Z980000279_
open KzLaw

noncomputable def act : Act := ⟨"Z980000279_", .inForce, [KzLaw.Acts.Z980000279_.«a1», KzLaw.Acts.Z980000279_.«a2», KzLaw.Acts.Z980000279_.«a3», KzLaw.Acts.Z980000279_.«a4», KzLaw.Acts.Z980000279_.«a5», KzLaw.Acts.Z980000279_.«a6», KzLaw.Acts.Z980000279_.«a6-1», KzLaw.Acts.Z980000279_.«a7», KzLaw.Acts.Z980000279_.«a8», KzLaw.Acts.Z980000279_.«a9», KzLaw.Acts.Z980000279_.«a10», KzLaw.Acts.Z980000279_.«a11», KzLaw.Acts.Z980000279_.«a12», KzLaw.Acts.Z980000279_.«a13», KzLaw.Acts.Z980000279_.«a14», KzLaw.Acts.Z980000279_.«a15», KzLaw.Acts.Z980000279_.«a16», KzLaw.Acts.Z980000279_.«a17», KzLaw.Acts.Z980000279_.«a18», KzLaw.Acts.Z980000279_.«a19», KzLaw.Acts.Z980000279_.«a20», KzLaw.Acts.Z980000279_.«a21», KzLaw.Acts.Z980000279_.«a22», KzLaw.Acts.Z980000279_.«a23», KzLaw.Acts.Z980000279_.«a24», KzLaw.Acts.Z980000279_.«a25», KzLaw.Acts.Z980000279_.«a26», KzLaw.Acts.Z980000279_.«a27», KzLaw.Acts.Z980000279_.«a28», KzLaw.Acts.Z980000279_.«a29», KzLaw.Acts.Z980000279_.«a30», KzLaw.Acts.Z980000279_.«a31», KzLaw.Acts.Z980000279_.«a32», KzLaw.Acts.Z980000279_.«a33», KzLaw.Acts.Z980000279_.«a34», KzLaw.Acts.Z980000279_.«a35», KzLaw.Acts.Z980000279_.«a36», KzLaw.Acts.Z980000279_.«a37», KzLaw.Acts.Z980000279_.«a38», KzLaw.Acts.Z980000279_.«aannex1», KzLaw.Acts.Z980000279_.«aannex2»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000279_
