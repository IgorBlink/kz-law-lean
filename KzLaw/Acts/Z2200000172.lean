import KzLaw.Acts.Z2200000172.S0

/-! О контроле специфических товаров (law, 2022-12-28); consolidated text as captured 2025-11-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439647531.81/warc/CC-MAIN-20251117205931-20251117235931-00601.warc.gz -/

namespace KzLaw.Acts.Z2200000172
open KzLaw

noncomputable def act : Act := ⟨"Z2200000172", .inForce, [KzLaw.Acts.Z2200000172.«a1», KzLaw.Acts.Z2200000172.«a2», KzLaw.Acts.Z2200000172.«a3», KzLaw.Acts.Z2200000172.«a4», KzLaw.Acts.Z2200000172.«a5», KzLaw.Acts.Z2200000172.«a6», KzLaw.Acts.Z2200000172.«a7», KzLaw.Acts.Z2200000172.«a8», KzLaw.Acts.Z2200000172.«a9», KzLaw.Acts.Z2200000172.«a10», KzLaw.Acts.Z2200000172.«a11», KzLaw.Acts.Z2200000172.«a12», KzLaw.Acts.Z2200000172.«a13», KzLaw.Acts.Z2200000172.«a14», KzLaw.Acts.Z2200000172.«a15», KzLaw.Acts.Z2200000172.«a16», KzLaw.Acts.Z2200000172.«a17», KzLaw.Acts.Z2200000172.«a18», KzLaw.Acts.Z2200000172.«a19», KzLaw.Acts.Z2200000172.«a20», KzLaw.Acts.Z2200000172.«a21», KzLaw.Acts.Z2200000172.«a22», KzLaw.Acts.Z2200000172.«a23», KzLaw.Acts.Z2200000172.«a24», KzLaw.Acts.Z2200000172.«a25», KzLaw.Acts.Z2200000172.«a26», KzLaw.Acts.Z2200000172.«a27», KzLaw.Acts.Z2200000172.«a28», KzLaw.Acts.Z2200000172.«a29», KzLaw.Acts.Z2200000172.«a30», KzLaw.Acts.Z2200000172.«a31», KzLaw.Acts.Z2200000172.«a32», KzLaw.Acts.Z2200000172.«a33», KzLaw.Acts.Z2200000172.«a34», KzLaw.Acts.Z2200000172.«a35», KzLaw.Acts.Z2200000172.«a36»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2200000172
