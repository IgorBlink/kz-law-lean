import KzLaw.Acts.Z1400000202.S0

/-! О разрешениях и уведомлениях (law, 2014-05-16); consolidated text as captured 2026-07-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951621.75/warc/CC-MAIN-20260712202419-20260712232419-00220.warc.gz -/

namespace KzLaw.Acts.Z1400000202
open KzLaw

noncomputable def act : Act := ⟨"Z1400000202", .inForce, [KzLaw.Acts.Z1400000202.«a1», KzLaw.Acts.Z1400000202.«a2», KzLaw.Acts.Z1400000202.«a3», KzLaw.Acts.Z1400000202.«a4», KzLaw.Acts.Z1400000202.«a5», KzLaw.Acts.Z1400000202.«a6», KzLaw.Acts.Z1400000202.«a7», KzLaw.Acts.Z1400000202.«a8», KzLaw.Acts.Z1400000202.«a9», KzLaw.Acts.Z1400000202.«a9-1», KzLaw.Acts.Z1400000202.«a10», KzLaw.Acts.Z1400000202.«a11», KzLaw.Acts.Z1400000202.«a12», KzLaw.Acts.Z1400000202.«a13», KzLaw.Acts.Z1400000202.«a14», KzLaw.Acts.Z1400000202.«a15», KzLaw.Acts.Z1400000202.«a16», KzLaw.Acts.Z1400000202.«a17», KzLaw.Acts.Z1400000202.«a18», KzLaw.Acts.Z1400000202.«a19», KzLaw.Acts.Z1400000202.«a20», KzLaw.Acts.Z1400000202.«a21», KzLaw.Acts.Z1400000202.«a22», KzLaw.Acts.Z1400000202.«a23», KzLaw.Acts.Z1400000202.«a24», KzLaw.Acts.Z1400000202.«a25», KzLaw.Acts.Z1400000202.«a26», KzLaw.Acts.Z1400000202.«a27», KzLaw.Acts.Z1400000202.«a28», KzLaw.Acts.Z1400000202.«a29», KzLaw.Acts.Z1400000202.«a30», KzLaw.Acts.Z1400000202.«a31», KzLaw.Acts.Z1400000202.«a32», KzLaw.Acts.Z1400000202.«a33», KzLaw.Acts.Z1400000202.«a34», KzLaw.Acts.Z1400000202.«a35», KzLaw.Acts.Z1400000202.«a36», KzLaw.Acts.Z1400000202.«a37», KzLaw.Acts.Z1400000202.«a38», KzLaw.Acts.Z1400000202.«a39», KzLaw.Acts.Z1400000202.«a40», KzLaw.Acts.Z1400000202.«a41», KzLaw.Acts.Z1400000202.«a42», KzLaw.Acts.Z1400000202.«a43», KzLaw.Acts.Z1400000202.«a44», KzLaw.Acts.Z1400000202.«a45», KzLaw.Acts.Z1400000202.«a46», KzLaw.Acts.Z1400000202.«a47», KzLaw.Acts.Z1400000202.«a48», KzLaw.Acts.Z1400000202.«a49», KzLaw.Acts.Z1400000202.«a50», KzLaw.Acts.Z1400000202.«a51», KzLaw.Acts.Z1400000202.«a52», KzLaw.Acts.Z1400000202.«a53», KzLaw.Acts.Z1400000202.«aannex1», KzLaw.Acts.Z1400000202.«aannex2», KzLaw.Acts.Z1400000202.«aannex3»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1400000202
