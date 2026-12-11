import KzLaw.Acts.Z040000544_.S0

/-! О регулировании торговой деятельности (law, 2004-04-12); consolidated text as captured 2026-08-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385205.8/warc/CC-MAIN-20260809063011-20260809093011-00771.warc.gz -/

namespace KzLaw.Acts.Z040000544_
open KzLaw

noncomputable def act : Act := ⟨"Z040000544_", .inForce, [KzLaw.Acts.Z040000544_.«a1», KzLaw.Acts.Z040000544_.«a2», KzLaw.Acts.Z040000544_.«a3», KzLaw.Acts.Z040000544_.«a4», KzLaw.Acts.Z040000544_.«a5», KzLaw.Acts.Z040000544_.«a6», KzLaw.Acts.Z040000544_.«a7», KzLaw.Acts.Z040000544_.«a7-1», KzLaw.Acts.Z040000544_.«a7-2», KzLaw.Acts.Z040000544_.«a7-3», KzLaw.Acts.Z040000544_.«a7-4», KzLaw.Acts.Z040000544_.«a7-5», KzLaw.Acts.Z040000544_.«a8», KzLaw.Acts.Z040000544_.«a9», KzLaw.Acts.Z040000544_.«a10», KzLaw.Acts.Z040000544_.«a11», KzLaw.Acts.Z040000544_.«a12», KzLaw.Acts.Z040000544_.«a13», KzLaw.Acts.Z040000544_.«a14», KzLaw.Acts.Z040000544_.«a14-1», KzLaw.Acts.Z040000544_.«a14-2», KzLaw.Acts.Z040000544_.«a14-3», KzLaw.Acts.Z040000544_.«a15», KzLaw.Acts.Z040000544_.«a15-1», KzLaw.Acts.Z040000544_.«a16», KzLaw.Acts.Z040000544_.«a16-1», KzLaw.Acts.Z040000544_.«a16-2», KzLaw.Acts.Z040000544_.«a16-3», KzLaw.Acts.Z040000544_.«a17», KzLaw.Acts.Z040000544_.«a18», KzLaw.Acts.Z040000544_.«a18-1», KzLaw.Acts.Z040000544_.«a18-2», KzLaw.Acts.Z040000544_.«a18-3», KzLaw.Acts.Z040000544_.«a18-4», KzLaw.Acts.Z040000544_.«a18-5», KzLaw.Acts.Z040000544_.«a19», KzLaw.Acts.Z040000544_.«a20», KzLaw.Acts.Z040000544_.«a21», KzLaw.Acts.Z040000544_.«a22», KzLaw.Acts.Z040000544_.«a22-1», KzLaw.Acts.Z040000544_.«a22-2», KzLaw.Acts.Z040000544_.«a22-3», KzLaw.Acts.Z040000544_.«a22-4», KzLaw.Acts.Z040000544_.«a22-5», KzLaw.Acts.Z040000544_.«a22-6», KzLaw.Acts.Z040000544_.«a22-7», KzLaw.Acts.Z040000544_.«a23», KzLaw.Acts.Z040000544_.«a24», KzLaw.Acts.Z040000544_.«a25», KzLaw.Acts.Z040000544_.«a26», KzLaw.Acts.Z040000544_.«a27», KzLaw.Acts.Z040000544_.«a28», KzLaw.Acts.Z040000544_.«a29», KzLaw.Acts.Z040000544_.«a29-1», KzLaw.Acts.Z040000544_.«a29-2», KzLaw.Acts.Z040000544_.«a30», KzLaw.Acts.Z040000544_.«a31», KzLaw.Acts.Z040000544_.«a31-1», KzLaw.Acts.Z040000544_.«a32», KzLaw.Acts.Z040000544_.«a32-1», KzLaw.Acts.Z040000544_.«a32-2», KzLaw.Acts.Z040000544_.«a33», KzLaw.Acts.Z040000544_.«a33-1», KzLaw.Acts.Z040000544_.«a33-2», KzLaw.Acts.Z040000544_.«a34», KzLaw.Acts.Z040000544_.«a35», KzLaw.Acts.Z040000544_.«a36»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z040000544_
