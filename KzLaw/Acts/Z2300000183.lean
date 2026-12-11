import KzLaw.Acts.Z2300000183.S0

/-! О растительном мире (law, 2023-01-02); consolidated text as captured 2025-10-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-43/segments/1759648664484.95/warc/CC-MAIN-20251016210746-20251017000746-00818.warc.gz -/

namespace KzLaw.Acts.Z2300000183
open KzLaw

noncomputable def act : Act := ⟨"Z2300000183", .inForce, [KzLaw.Acts.Z2300000183.«a1», KzLaw.Acts.Z2300000183.«a2», KzLaw.Acts.Z2300000183.«a3», KzLaw.Acts.Z2300000183.«a4», KzLaw.Acts.Z2300000183.«a5», KzLaw.Acts.Z2300000183.«a6», KzLaw.Acts.Z2300000183.«a7», KzLaw.Acts.Z2300000183.«a8», KzLaw.Acts.Z2300000183.«a9», KzLaw.Acts.Z2300000183.«a10», KzLaw.Acts.Z2300000183.«a11», KzLaw.Acts.Z2300000183.«a12», KzLaw.Acts.Z2300000183.«a13», KzLaw.Acts.Z2300000183.«a14», KzLaw.Acts.Z2300000183.«a15», KzLaw.Acts.Z2300000183.«a16», KzLaw.Acts.Z2300000183.«a17», KzLaw.Acts.Z2300000183.«a18», KzLaw.Acts.Z2300000183.«a19», KzLaw.Acts.Z2300000183.«a20», KzLaw.Acts.Z2300000183.«a21», KzLaw.Acts.Z2300000183.«a22», KzLaw.Acts.Z2300000183.«a23», KzLaw.Acts.Z2300000183.«a24», KzLaw.Acts.Z2300000183.«a25», KzLaw.Acts.Z2300000183.«a26», KzLaw.Acts.Z2300000183.«a27», KzLaw.Acts.Z2300000183.«a28», KzLaw.Acts.Z2300000183.«a29», KzLaw.Acts.Z2300000183.«a30», KzLaw.Acts.Z2300000183.«a31», KzLaw.Acts.Z2300000183.«a32», KzLaw.Acts.Z2300000183.«a33», KzLaw.Acts.Z2300000183.«a34», KzLaw.Acts.Z2300000183.«a35», KzLaw.Acts.Z2300000183.«a36», KzLaw.Acts.Z2300000183.«a37», KzLaw.Acts.Z2300000183.«a38», KzLaw.Acts.Z2300000183.«a39», KzLaw.Acts.Z2300000183.«a40», KzLaw.Acts.Z2300000183.«a41», KzLaw.Acts.Z2300000183.«a42», KzLaw.Acts.Z2300000183.«a43», KzLaw.Acts.Z2300000183.«a44», KzLaw.Acts.Z2300000183.«a45», KzLaw.Acts.Z2300000183.«a46», KzLaw.Acts.Z2300000183.«a47», KzLaw.Acts.Z2300000183.«a48», KzLaw.Acts.Z2300000183.«a49», KzLaw.Acts.Z2300000183.«a50», KzLaw.Acts.Z2300000183.«a51», KzLaw.Acts.Z2300000183.«a52», KzLaw.Acts.Z2300000183.«a53», KzLaw.Acts.Z2300000183.«a54», KzLaw.Acts.Z2300000183.«a55», KzLaw.Acts.Z2300000183.«a56», KzLaw.Acts.Z2300000183.«a57», KzLaw.Acts.Z2300000183.«a58»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2300000183
