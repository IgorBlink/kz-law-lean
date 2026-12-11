import KzLaw.Acts.Z980000220_.S0

/-! О товариществах с ограниченной и дополнительной ответственностью (law, 1998-04-22); consolidated text as captured 2026-07-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951602.30/warc/CC-MAIN-20260712141702-20260712171702-00547.warc.gz -/

namespace KzLaw.Acts.Z980000220_
open KzLaw

noncomputable def act : Act := ⟨"Z980000220_", .inForce, [KzLaw.Acts.Z980000220_.«a1», KzLaw.Acts.Z980000220_.«a1-1», KzLaw.Acts.Z980000220_.«a2», KzLaw.Acts.Z980000220_.«a3», KzLaw.Acts.Z980000220_.«a4», KzLaw.Acts.Z980000220_.«a5», KzLaw.Acts.Z980000220_.«a6», KzLaw.Acts.Z980000220_.«a7», KzLaw.Acts.Z980000220_.«a8», KzLaw.Acts.Z980000220_.«a9», KzLaw.Acts.Z980000220_.«a10», KzLaw.Acts.Z980000220_.«a11», KzLaw.Acts.Z980000220_.«a12», KzLaw.Acts.Z980000220_.«a12-1», KzLaw.Acts.Z980000220_.«a12-2», KzLaw.Acts.Z980000220_.«a13», KzLaw.Acts.Z980000220_.«a14», KzLaw.Acts.Z980000220_.«a15», KzLaw.Acts.Z980000220_.«a16», KzLaw.Acts.Z980000220_.«a16-1», KzLaw.Acts.Z980000220_.«a17», KzLaw.Acts.Z980000220_.«a18», KzLaw.Acts.Z980000220_.«a19», KzLaw.Acts.Z980000220_.«a20», KzLaw.Acts.Z980000220_.«a21», KzLaw.Acts.Z980000220_.«a22», KzLaw.Acts.Z980000220_.«a23», KzLaw.Acts.Z980000220_.«a24», KzLaw.Acts.Z980000220_.«a25», KzLaw.Acts.Z980000220_.«a26», KzLaw.Acts.Z980000220_.«a27», KzLaw.Acts.Z980000220_.«a28», KzLaw.Acts.Z980000220_.«a29», KzLaw.Acts.Z980000220_.«a30», KzLaw.Acts.Z980000220_.«a31», KzLaw.Acts.Z980000220_.«a32», KzLaw.Acts.Z980000220_.«a33», KzLaw.Acts.Z980000220_.«a34», KzLaw.Acts.Z980000220_.«a35», KzLaw.Acts.Z980000220_.«a36», KzLaw.Acts.Z980000220_.«a37», KzLaw.Acts.Z980000220_.«a37-1», KzLaw.Acts.Z980000220_.«a38», KzLaw.Acts.Z980000220_.«a39», KzLaw.Acts.Z980000220_.«a40», KzLaw.Acts.Z980000220_.«a41», KzLaw.Acts.Z980000220_.«a42», KzLaw.Acts.Z980000220_.«a43», KzLaw.Acts.Z980000220_.«a44», KzLaw.Acts.Z980000220_.«a45», KzLaw.Acts.Z980000220_.«a46», KzLaw.Acts.Z980000220_.«a47», KzLaw.Acts.Z980000220_.«a48», KzLaw.Acts.Z980000220_.«a49», KzLaw.Acts.Z980000220_.«a50», KzLaw.Acts.Z980000220_.«a51», KzLaw.Acts.Z980000220_.«a52», KzLaw.Acts.Z980000220_.«a53», KzLaw.Acts.Z980000220_.«a54», KzLaw.Acts.Z980000220_.«a55», KzLaw.Acts.Z980000220_.«a56», KzLaw.Acts.Z980000220_.«a57», KzLaw.Acts.Z980000220_.«a58», KzLaw.Acts.Z980000220_.«a59», KzLaw.Acts.Z980000220_.«a60», KzLaw.Acts.Z980000220_.«a60-1», KzLaw.Acts.Z980000220_.«a61», KzLaw.Acts.Z980000220_.«a62», KzLaw.Acts.Z980000220_.«a63», KzLaw.Acts.Z980000220_.«a64», KzLaw.Acts.Z980000220_.«a65», KzLaw.Acts.Z980000220_.«a66», KzLaw.Acts.Z980000220_.«a67», KzLaw.Acts.Z980000220_.«a68», KzLaw.Acts.Z980000220_.«a69»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000220_
