import KzLaw.Acts.Z1700000044.S0

/-! О судебно-экспертной деятельности (law, 2017-02-10); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699802.46/warc/CC-MAIN-20260908114048-20260908144048-00331.warc.gz -/

namespace KzLaw.Acts.Z1700000044
open KzLaw

noncomputable def act : Act := ⟨"Z1700000044", .inForce, [KzLaw.Acts.Z1700000044.«a1», KzLaw.Acts.Z1700000044.«a2», KzLaw.Acts.Z1700000044.«a3», KzLaw.Acts.Z1700000044.«a4», KzLaw.Acts.Z1700000044.«a5», KzLaw.Acts.Z1700000044.«a6», KzLaw.Acts.Z1700000044.«a7», KzLaw.Acts.Z1700000044.«a8», KzLaw.Acts.Z1700000044.«a9», KzLaw.Acts.Z1700000044.«a10», KzLaw.Acts.Z1700000044.«a11», KzLaw.Acts.Z1700000044.«a12», KzLaw.Acts.Z1700000044.«a13», KzLaw.Acts.Z1700000044.«a14», KzLaw.Acts.Z1700000044.«a15», KzLaw.Acts.Z1700000044.«a16», KzLaw.Acts.Z1700000044.«a17», KzLaw.Acts.Z1700000044.«a18», KzLaw.Acts.Z1700000044.«a19», KzLaw.Acts.Z1700000044.«a20», KzLaw.Acts.Z1700000044.«a20-1», KzLaw.Acts.Z1700000044.«a21», KzLaw.Acts.Z1700000044.«a22», KzLaw.Acts.Z1700000044.«a23», KzLaw.Acts.Z1700000044.«a24», KzLaw.Acts.Z1700000044.«a25», KzLaw.Acts.Z1700000044.«a26», KzLaw.Acts.Z1700000044.«a27», KzLaw.Acts.Z1700000044.«a28», KzLaw.Acts.Z1700000044.«a29», KzLaw.Acts.Z1700000044.«a30», KzLaw.Acts.Z1700000044.«a31», KzLaw.Acts.Z1700000044.«a32», KzLaw.Acts.Z1700000044.«a33», KzLaw.Acts.Z1700000044.«a34», KzLaw.Acts.Z1700000044.«a35», KzLaw.Acts.Z1700000044.«a36», KzLaw.Acts.Z1700000044.«a37», KzLaw.Acts.Z1700000044.«a38», KzLaw.Acts.Z1700000044.«a39», KzLaw.Acts.Z1700000044.«a40», KzLaw.Acts.Z1700000044.«a41», KzLaw.Acts.Z1700000044.«a42», KzLaw.Acts.Z1700000044.«a43», KzLaw.Acts.Z1700000044.«a44», KzLaw.Acts.Z1700000044.«a45», KzLaw.Acts.Z1700000044.«a46», KzLaw.Acts.Z1700000044.«a47», KzLaw.Acts.Z1700000044.«a48», KzLaw.Acts.Z1700000044.«a49», KzLaw.Acts.Z1700000044.«a50», KzLaw.Acts.Z1700000044.«a51», KzLaw.Acts.Z1700000044.«a52», KzLaw.Acts.Z1700000044.«a53», KzLaw.Acts.Z1700000044.«a54», KzLaw.Acts.Z1700000044.«a55», KzLaw.Acts.Z1700000044.«a56», KzLaw.Acts.Z1700000044.«a57», KzLaw.Acts.Z1700000044.«a58», KzLaw.Acts.Z1700000044.«a59», KzLaw.Acts.Z1700000044.«a60», KzLaw.Acts.Z1700000044.«a61», KzLaw.Acts.Z1700000044.«a62», KzLaw.Acts.Z1700000044.«a63», KzLaw.Acts.Z1700000044.«a64»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1700000044
