import KzLaw.Acts.Z2200000155.S0

/-! О прокуратуре (constitutional-law, 2022-11-05); consolidated text as captured 2025-11-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439343687.87/warc/CC-MAIN-20251113163346-20251113193346-00157.warc.gz -/

namespace KzLaw.Acts.Z2200000155
open KzLaw

noncomputable def act : Act := ⟨"Z2200000155", .inForce, [KzLaw.Acts.Z2200000155.«a1», KzLaw.Acts.Z2200000155.«a2», KzLaw.Acts.Z2200000155.«a3», KzLaw.Acts.Z2200000155.«a4», KzLaw.Acts.Z2200000155.«a5», KzLaw.Acts.Z2200000155.«a6», KzLaw.Acts.Z2200000155.«a7», KzLaw.Acts.Z2200000155.«a8», KzLaw.Acts.Z2200000155.«a9», KzLaw.Acts.Z2200000155.«a10», KzLaw.Acts.Z2200000155.«a11», KzLaw.Acts.Z2200000155.«a11-1», KzLaw.Acts.Z2200000155.«a12», KzLaw.Acts.Z2200000155.«a13», KzLaw.Acts.Z2200000155.«a14», KzLaw.Acts.Z2200000155.«a15», KzLaw.Acts.Z2200000155.«a16», KzLaw.Acts.Z2200000155.«a17», KzLaw.Acts.Z2200000155.«a18», KzLaw.Acts.Z2200000155.«a19», KzLaw.Acts.Z2200000155.«a20», KzLaw.Acts.Z2200000155.«a21», KzLaw.Acts.Z2200000155.«a22», KzLaw.Acts.Z2200000155.«a23», KzLaw.Acts.Z2200000155.«a24», KzLaw.Acts.Z2200000155.«a25», KzLaw.Acts.Z2200000155.«a26», KzLaw.Acts.Z2200000155.«a27», KzLaw.Acts.Z2200000155.«a28», KzLaw.Acts.Z2200000155.«a29», KzLaw.Acts.Z2200000155.«a30», KzLaw.Acts.Z2200000155.«a31», KzLaw.Acts.Z2200000155.«a32», KzLaw.Acts.Z2200000155.«a33», KzLaw.Acts.Z2200000155.«a34», KzLaw.Acts.Z2200000155.«a35», KzLaw.Acts.Z2200000155.«a36», KzLaw.Acts.Z2200000155.«a37», KzLaw.Acts.Z2200000155.«a38», KzLaw.Acts.Z2200000155.«a39», KzLaw.Acts.Z2200000155.«a40», KzLaw.Acts.Z2200000155.«a41», KzLaw.Acts.Z2200000155.«a42», KzLaw.Acts.Z2200000155.«a43», KzLaw.Acts.Z2200000155.«a44», KzLaw.Acts.Z2200000155.«a45», KzLaw.Acts.Z2200000155.«a46», KzLaw.Acts.Z2200000155.«a47», KzLaw.Acts.Z2200000155.«a48»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2200000155
