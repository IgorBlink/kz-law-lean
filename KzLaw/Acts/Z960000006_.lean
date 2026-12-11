import KzLaw.Acts.Z960000006_.S0

/-! ОБ АВТОРСКОМ ПРАВЕ И СМЕЖНЫХ ПРАВАХ (law, 1996-06-10); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951950.16/warc/CC-MAIN-20260717225202-20260718015202-00859.warc.gz -/

namespace KzLaw.Acts.Z960000006_
open KzLaw

noncomputable def act : Act := ⟨"Z960000006_", .inForce, [KzLaw.Acts.Z960000006_.«a1», KzLaw.Acts.Z960000006_.«a2», KzLaw.Acts.Z960000006_.«a3», KzLaw.Acts.Z960000006_.«a4», KzLaw.Acts.Z960000006_.«a5», KzLaw.Acts.Z960000006_.«a6», KzLaw.Acts.Z960000006_.«a7», KzLaw.Acts.Z960000006_.«a8», KzLaw.Acts.Z960000006_.«a9», KzLaw.Acts.Z960000006_.«a9-1», KzLaw.Acts.Z960000006_.«a9-2», KzLaw.Acts.Z960000006_.«a10», KzLaw.Acts.Z960000006_.«a11», KzLaw.Acts.Z960000006_.«a12», KzLaw.Acts.Z960000006_.«a13», KzLaw.Acts.Z960000006_.«a14», KzLaw.Acts.Z960000006_.«a15», KzLaw.Acts.Z960000006_.«a16», KzLaw.Acts.Z960000006_.«a16-1», KzLaw.Acts.Z960000006_.«a17», KzLaw.Acts.Z960000006_.«a18», KzLaw.Acts.Z960000006_.«a19», KzLaw.Acts.Z960000006_.«a20», KzLaw.Acts.Z960000006_.«a21», KzLaw.Acts.Z960000006_.«a22», KzLaw.Acts.Z960000006_.«a23», KzLaw.Acts.Z960000006_.«a24», KzLaw.Acts.Z960000006_.«a25», KzLaw.Acts.Z960000006_.«a26», KzLaw.Acts.Z960000006_.«a27», KzLaw.Acts.Z960000006_.«a28», KzLaw.Acts.Z960000006_.«a29», KzLaw.Acts.Z960000006_.«a30», KzLaw.Acts.Z960000006_.«a31», KzLaw.Acts.Z960000006_.«a32», KzLaw.Acts.Z960000006_.«a33», KzLaw.Acts.Z960000006_.«a34», KzLaw.Acts.Z960000006_.«a35», KzLaw.Acts.Z960000006_.«a36», KzLaw.Acts.Z960000006_.«a37», KzLaw.Acts.Z960000006_.«a38», KzLaw.Acts.Z960000006_.«a39», KzLaw.Acts.Z960000006_.«a40», KzLaw.Acts.Z960000006_.«a40-1», KzLaw.Acts.Z960000006_.«a40-2», KzLaw.Acts.Z960000006_.«a41», KzLaw.Acts.Z960000006_.«a42», KzLaw.Acts.Z960000006_.«a43», KzLaw.Acts.Z960000006_.«a44», KzLaw.Acts.Z960000006_.«a45», KzLaw.Acts.Z960000006_.«a45-1», KzLaw.Acts.Z960000006_.«a46», KzLaw.Acts.Z960000006_.«a46-1», KzLaw.Acts.Z960000006_.«a46-2», KzLaw.Acts.Z960000006_.«a47», KzLaw.Acts.Z960000006_.«a47-1», KzLaw.Acts.Z960000006_.«a47-2», KzLaw.Acts.Z960000006_.«a47-3», KzLaw.Acts.Z960000006_.«a48», KzLaw.Acts.Z960000006_.«a48-1», KzLaw.Acts.Z960000006_.«a48-2», KzLaw.Acts.Z960000006_.«a49»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z960000006_
