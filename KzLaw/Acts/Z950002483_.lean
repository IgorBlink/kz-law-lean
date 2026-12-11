import KzLaw.Acts.Z950002483_.S0

/-! О Службе государственной охраны Республики Казахстан (law, 1995-10-03); consolidated text as captured 2026-09-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699937.39/warc/CC-MAIN-20260910153055-20260910183055-00475.warc.gz -/

namespace KzLaw.Acts.Z950002483_
open KzLaw

noncomputable def act : Act := ⟨"Z950002483_", .inForce, [KzLaw.Acts.Z950002483_.«a1», KzLaw.Acts.Z950002483_.«a1-1», KzLaw.Acts.Z950002483_.«a1-2», KzLaw.Acts.Z950002483_.«a1-3», KzLaw.Acts.Z950002483_.«a1-4», KzLaw.Acts.Z950002483_.«a2», KzLaw.Acts.Z950002483_.«a3», KzLaw.Acts.Z950002483_.«a4», KzLaw.Acts.Z950002483_.«a4-1», KzLaw.Acts.Z950002483_.«a8», KzLaw.Acts.Z950002483_.«a9», KzLaw.Acts.Z950002483_.«a10», KzLaw.Acts.Z950002483_.«a11», KzLaw.Acts.Z950002483_.«a12», KzLaw.Acts.Z950002483_.«a13», KzLaw.Acts.Z950002483_.«a14», KzLaw.Acts.Z950002483_.«a15», KzLaw.Acts.Z950002483_.«a15-1», KzLaw.Acts.Z950002483_.«a16», KzLaw.Acts.Z950002483_.«a17», KzLaw.Acts.Z950002483_.«a18», KzLaw.Acts.Z950002483_.«a19», KzLaw.Acts.Z950002483_.«a20», KzLaw.Acts.Z950002483_.«a21», KzLaw.Acts.Z950002483_.«a22», KzLaw.Acts.Z950002483_.«a23», KzLaw.Acts.Z950002483_.«a24», KzLaw.Acts.Z950002483_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z950002483_
