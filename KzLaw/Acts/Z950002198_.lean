import KzLaw.Acts.Z950002198_.S0

/-! О государственной регистрации юридических лиц и учетной регистрации филиалов и представительств (law, 1995-04-17); consolidated text as captured 2026-08-19:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091681394.92/warc/CC-MAIN-20260819164830-20260819194830-00218.warc.gz -/

namespace KzLaw.Acts.Z950002198_
open KzLaw

noncomputable def act : Act := ⟨"Z950002198_", .inForce, [KzLaw.Acts.Z950002198_.«a1», KzLaw.Acts.Z950002198_.«a2», KzLaw.Acts.Z950002198_.«a3», KzLaw.Acts.Z950002198_.«a4», KzLaw.Acts.Z950002198_.«a5», KzLaw.Acts.Z950002198_.«a5-1», KzLaw.Acts.Z950002198_.«a5-2», KzLaw.Acts.Z950002198_.«a6», KzLaw.Acts.Z950002198_.«a6-1», KzLaw.Acts.Z950002198_.«a6-2», KzLaw.Acts.Z950002198_.«a6-3», KzLaw.Acts.Z950002198_.«a7», KzLaw.Acts.Z950002198_.«a8», KzLaw.Acts.Z950002198_.«a9», KzLaw.Acts.Z950002198_.«a10», KzLaw.Acts.Z950002198_.«a11», KzLaw.Acts.Z950002198_.«a12», KzLaw.Acts.Z950002198_.«a13», KzLaw.Acts.Z950002198_.«a14», KzLaw.Acts.Z950002198_.«a14-1», KzLaw.Acts.Z950002198_.«a14-2», KzLaw.Acts.Z950002198_.«a15», KzLaw.Acts.Z950002198_.«a16», KzLaw.Acts.Z950002198_.«a16-1», KzLaw.Acts.Z950002198_.«a17», KzLaw.Acts.Z950002198_.«a18», KzLaw.Acts.Z950002198_.«a19»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z950002198_
