import KzLaw.Acts.Z030000370_.S0

/-! Об электронном документе и электронной цифровой подписи (law, 2003-01-07); consolidated text as captured 2025-11-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439342792.1/warc/CC-MAIN-20251110032040-20251110062040-00763.warc.gz -/

namespace KzLaw.Acts.Z030000370_
open KzLaw

noncomputable def act : Act := ⟨"Z030000370_", .inForce, [KzLaw.Acts.Z030000370_.«a1», KzLaw.Acts.Z030000370_.«a2», KzLaw.Acts.Z030000370_.«a3», KzLaw.Acts.Z030000370_.«a4», KzLaw.Acts.Z030000370_.«a5», KzLaw.Acts.Z030000370_.«a5-1», KzLaw.Acts.Z030000370_.«a5-2», KzLaw.Acts.Z030000370_.«a5-3», KzLaw.Acts.Z030000370_.«a5-4», KzLaw.Acts.Z030000370_.«a6», KzLaw.Acts.Z030000370_.«a7», KzLaw.Acts.Z030000370_.«a8», KzLaw.Acts.Z030000370_.«a9», KzLaw.Acts.Z030000370_.«a10», KzLaw.Acts.Z030000370_.«a11», KzLaw.Acts.Z030000370_.«a12», KzLaw.Acts.Z030000370_.«a13», KzLaw.Acts.Z030000370_.«a14», KzLaw.Acts.Z030000370_.«a14-1», KzLaw.Acts.Z030000370_.«a15», KzLaw.Acts.Z030000370_.«a16», KzLaw.Acts.Z030000370_.«a17», KzLaw.Acts.Z030000370_.«a18», KzLaw.Acts.Z030000370_.«a19», KzLaw.Acts.Z030000370_.«a20», KzLaw.Acts.Z030000370_.«a20-1», KzLaw.Acts.Z030000370_.«a20-2», KzLaw.Acts.Z030000370_.«a21», KzLaw.Acts.Z030000370_.«a22», KzLaw.Acts.Z030000370_.«a23», KzLaw.Acts.Z030000370_.«a24», KzLaw.Acts.Z030000370_.«a25», KzLaw.Acts.Z030000370_.«a26»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z030000370_
