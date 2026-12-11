import KzLaw.Acts.Z1200000561.S0

/-! О воинской службе и статусе военнослужащих (law, 2012-02-16); consolidated text as captured 2026-07-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663952318.74/warc/CC-MAIN-20260720030358-20260720060358-00918.warc.gz -/

namespace KzLaw.Acts.Z1200000561
open KzLaw

noncomputable def act : Act := ⟨"Z1200000561", .inForce, [KzLaw.Acts.Z1200000561.«a1», KzLaw.Acts.Z1200000561.«a2», KzLaw.Acts.Z1200000561.«a3», KzLaw.Acts.Z1200000561.«a4», KzLaw.Acts.Z1200000561.«a5», KzLaw.Acts.Z1200000561.«a6», KzLaw.Acts.Z1200000561.«a7», KzLaw.Acts.Z1200000561.«a7-1», KzLaw.Acts.Z1200000561.«a8», KzLaw.Acts.Z1200000561.«a9», KzLaw.Acts.Z1200000561.«a10», KzLaw.Acts.Z1200000561.«a11», KzLaw.Acts.Z1200000561.«a11-1», KzLaw.Acts.Z1200000561.«a12», KzLaw.Acts.Z1200000561.«a13», KzLaw.Acts.Z1200000561.«a13-1», KzLaw.Acts.Z1200000561.«a14», KzLaw.Acts.Z1200000561.«a14-1», KzLaw.Acts.Z1200000561.«a15», KzLaw.Acts.Z1200000561.«a16», KzLaw.Acts.Z1200000561.«a17», KzLaw.Acts.Z1200000561.«a18», KzLaw.Acts.Z1200000561.«a19», KzLaw.Acts.Z1200000561.«a20», KzLaw.Acts.Z1200000561.«a21», KzLaw.Acts.Z1200000561.«a22», KzLaw.Acts.Z1200000561.«a22-1», KzLaw.Acts.Z1200000561.«a23», KzLaw.Acts.Z1200000561.«a24», KzLaw.Acts.Z1200000561.«a25», KzLaw.Acts.Z1200000561.«a26», KzLaw.Acts.Z1200000561.«a26-1», KzLaw.Acts.Z1200000561.«a27», KzLaw.Acts.Z1200000561.«a28», KzLaw.Acts.Z1200000561.«a29», KzLaw.Acts.Z1200000561.«a30», KzLaw.Acts.Z1200000561.«a31», KzLaw.Acts.Z1200000561.«a32», KzLaw.Acts.Z1200000561.«a33», KzLaw.Acts.Z1200000561.«a34», KzLaw.Acts.Z1200000561.«a35», KzLaw.Acts.Z1200000561.«a36», KzLaw.Acts.Z1200000561.«a37», KzLaw.Acts.Z1200000561.«a38», KzLaw.Acts.Z1200000561.«a39», KzLaw.Acts.Z1200000561.«a39-1», KzLaw.Acts.Z1200000561.«a40», KzLaw.Acts.Z1200000561.«a40-1», KzLaw.Acts.Z1200000561.«a40-2», KzLaw.Acts.Z1200000561.«a40-3», KzLaw.Acts.Z1200000561.«a40-4», KzLaw.Acts.Z1200000561.«a41», KzLaw.Acts.Z1200000561.«a42», KzLaw.Acts.Z1200000561.«a43», KzLaw.Acts.Z1200000561.«a44», KzLaw.Acts.Z1200000561.«a45», KzLaw.Acts.Z1200000561.«a46», KzLaw.Acts.Z1200000561.«a47», KzLaw.Acts.Z1200000561.«a48», KzLaw.Acts.Z1200000561.«a48-1», KzLaw.Acts.Z1200000561.«a49», KzLaw.Acts.Z1200000561.«a50», KzLaw.Acts.Z1200000561.«a50-1», KzLaw.Acts.Z1200000561.«a51», KzLaw.Acts.Z1200000561.«a52», KzLaw.Acts.Z1200000561.«a53», KzLaw.Acts.Z1200000561.«a53-1», KzLaw.Acts.Z1200000561.«a54», KzLaw.Acts.Z1200000561.«a55»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1200000561
