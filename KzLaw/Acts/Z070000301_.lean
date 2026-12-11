import KzLaw.Acts.Z070000301_.S0

/-! О безопасности пищевой продукции (law, 2007-07-21); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951904.31/warc/CC-MAIN-20260717103357-20260717133357-00159.warc.gz -/

namespace KzLaw.Acts.Z070000301_
open KzLaw

noncomputable def act : Act := ⟨"Z070000301_", .inForce, [KzLaw.Acts.Z070000301_.«a1», KzLaw.Acts.Z070000301_.«a2», KzLaw.Acts.Z070000301_.«a3», KzLaw.Acts.Z070000301_.«a4», KzLaw.Acts.Z070000301_.«a5», KzLaw.Acts.Z070000301_.«a6», KzLaw.Acts.Z070000301_.«a7», KzLaw.Acts.Z070000301_.«a8», KzLaw.Acts.Z070000301_.«a9», KzLaw.Acts.Z070000301_.«a10», KzLaw.Acts.Z070000301_.«a11», KzLaw.Acts.Z070000301_.«a12», KzLaw.Acts.Z070000301_.«a13», KzLaw.Acts.Z070000301_.«a14», KzLaw.Acts.Z070000301_.«a15», KzLaw.Acts.Z070000301_.«a16», KzLaw.Acts.Z070000301_.«a17», KzLaw.Acts.Z070000301_.«a18», KzLaw.Acts.Z070000301_.«a19», KzLaw.Acts.Z070000301_.«a20», KzLaw.Acts.Z070000301_.«a21», KzLaw.Acts.Z070000301_.«a22», KzLaw.Acts.Z070000301_.«a23», KzLaw.Acts.Z070000301_.«a24», KzLaw.Acts.Z070000301_.«a25», KzLaw.Acts.Z070000301_.«a26», KzLaw.Acts.Z070000301_.«a26-1», KzLaw.Acts.Z070000301_.«a27», KzLaw.Acts.Z070000301_.«a28», KzLaw.Acts.Z070000301_.«a29», KzLaw.Acts.Z070000301_.«a30», KzLaw.Acts.Z070000301_.«a31», KzLaw.Acts.Z070000301_.«a32», KzLaw.Acts.Z070000301_.«a33», KzLaw.Acts.Z070000301_.«a34», KzLaw.Acts.Z070000301_.«a35»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000301_
