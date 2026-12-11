import KzLaw.Acts.Z070000234_.S0

/-! О бухгалтерском учете и финансовой отчетности (law, 2007-02-28); consolidated text as captured 2026-07-21:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783664240082.70/warc/CC-MAIN-20260721002628-20260721032628-00959.warc.gz -/

namespace KzLaw.Acts.Z070000234_
open KzLaw

noncomputable def act : Act := ⟨"Z070000234_", .inForce, [KzLaw.Acts.Z070000234_.«a1», KzLaw.Acts.Z070000234_.«a2», KzLaw.Acts.Z070000234_.«a3», KzLaw.Acts.Z070000234_.«a4», KzLaw.Acts.Z070000234_.«a4-1», KzLaw.Acts.Z070000234_.«a5», KzLaw.Acts.Z070000234_.«a6», KzLaw.Acts.Z070000234_.«a7», KzLaw.Acts.Z070000234_.«a8», KzLaw.Acts.Z070000234_.«a9», KzLaw.Acts.Z070000234_.«a10», KzLaw.Acts.Z070000234_.«a11», KzLaw.Acts.Z070000234_.«a12», KzLaw.Acts.Z070000234_.«a13», KzLaw.Acts.Z070000234_.«a14», KzLaw.Acts.Z070000234_.«a15», KzLaw.Acts.Z070000234_.«a16», KzLaw.Acts.Z070000234_.«a17», KzLaw.Acts.Z070000234_.«a18», KzLaw.Acts.Z070000234_.«a19», KzLaw.Acts.Z070000234_.«a19-1», KzLaw.Acts.Z070000234_.«a20», KzLaw.Acts.Z070000234_.«a20-1», KzLaw.Acts.Z070000234_.«a21», KzLaw.Acts.Z070000234_.«a22», KzLaw.Acts.Z070000234_.«a23», KzLaw.Acts.Z070000234_.«a24», KzLaw.Acts.Z070000234_.«a25», KzLaw.Acts.Z070000234_.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z070000234_
