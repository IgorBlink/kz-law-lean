import KzLaw.Acts.Z1600000488.S0

/-! Об арбитраже (law, 2016-04-08); consolidated text as captured 2026-07-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951784.77/warc/CC-MAIN-20260716035414-20260716065414-00733.warc.gz -/

namespace KzLaw.Acts.Z1600000488
open KzLaw

noncomputable def act : Act := ⟨"Z1600000488", .inForce, [KzLaw.Acts.Z1600000488.«a1», KzLaw.Acts.Z1600000488.«a2», KzLaw.Acts.Z1600000488.«a3», KzLaw.Acts.Z1600000488.«a4», KzLaw.Acts.Z1600000488.«a5», KzLaw.Acts.Z1600000488.«a6», KzLaw.Acts.Z1600000488.«a7», KzLaw.Acts.Z1600000488.«a8», KzLaw.Acts.Z1600000488.«a9», KzLaw.Acts.Z1600000488.«a10», KzLaw.Acts.Z1600000488.«a11», KzLaw.Acts.Z1600000488.«a12», KzLaw.Acts.Z1600000488.«a13», KzLaw.Acts.Z1600000488.«a14», KzLaw.Acts.Z1600000488.«a15», KzLaw.Acts.Z1600000488.«a16», KzLaw.Acts.Z1600000488.«a17», KzLaw.Acts.Z1600000488.«a18», KzLaw.Acts.Z1600000488.«a19», KzLaw.Acts.Z1600000488.«a20», KzLaw.Acts.Z1600000488.«a21», KzLaw.Acts.Z1600000488.«a22», KzLaw.Acts.Z1600000488.«a23», KzLaw.Acts.Z1600000488.«a24», KzLaw.Acts.Z1600000488.«a25», KzLaw.Acts.Z1600000488.«a26», KzLaw.Acts.Z1600000488.«a27», KzLaw.Acts.Z1600000488.«a28», KzLaw.Acts.Z1600000488.«a29», KzLaw.Acts.Z1600000488.«a30», KzLaw.Acts.Z1600000488.«a31», KzLaw.Acts.Z1600000488.«a32», KzLaw.Acts.Z1600000488.«a33», KzLaw.Acts.Z1600000488.«a34», KzLaw.Acts.Z1600000488.«a35», KzLaw.Acts.Z1600000488.«a36», KzLaw.Acts.Z1600000488.«a37», KzLaw.Acts.Z1600000488.«a38», KzLaw.Acts.Z1600000488.«a39», KzLaw.Acts.Z1600000488.«a40», KzLaw.Acts.Z1600000488.«a41», KzLaw.Acts.Z1600000488.«a42», KzLaw.Acts.Z1600000488.«a43», KzLaw.Acts.Z1600000488.«a44», KzLaw.Acts.Z1600000488.«a45», KzLaw.Acts.Z1600000488.«a46», KzLaw.Acts.Z1600000488.«a47», KzLaw.Acts.Z1600000488.«a48», KzLaw.Acts.Z1600000488.«a49», KzLaw.Acts.Z1600000488.«a50», KzLaw.Acts.Z1600000488.«a51», KzLaw.Acts.Z1600000488.«a52», KzLaw.Acts.Z1600000488.«a53», KzLaw.Acts.Z1600000488.«a54», KzLaw.Acts.Z1600000488.«a55», KzLaw.Acts.Z1600000488.«a56», KzLaw.Acts.Z1600000488.«a57», KzLaw.Acts.Z1600000488.«a58», KzLaw.Acts.Z1600000488.«a59», KzLaw.Acts.Z1600000488.«a60»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000488
