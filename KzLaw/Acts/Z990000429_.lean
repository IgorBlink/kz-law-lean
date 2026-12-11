import KzLaw.Acts.Z990000429_.S0

/-! О государственном регулировании производства и оборота этилового спирта и алкогольной продукции (law, 1999-07-16); consolidated text as captured 2026-05-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213377403.40/warc/CC-MAIN-20260511232538-20260512022538-00593.warc.gz -/

namespace KzLaw.Acts.Z990000429_
open KzLaw

noncomputable def act : Act := ⟨"Z990000429_", .inForce, [KzLaw.Acts.Z990000429_.«a1», KzLaw.Acts.Z990000429_.«a2», KzLaw.Acts.Z990000429_.«a3», KzLaw.Acts.Z990000429_.«a3-1», KzLaw.Acts.Z990000429_.«a4», KzLaw.Acts.Z990000429_.«a5», KzLaw.Acts.Z990000429_.«a6», KzLaw.Acts.Z990000429_.«a7», KzLaw.Acts.Z990000429_.«a8», KzLaw.Acts.Z990000429_.«a9», KzLaw.Acts.Z990000429_.«a10», KzLaw.Acts.Z990000429_.«a11», KzLaw.Acts.Z990000429_.«a12», KzLaw.Acts.Z990000429_.«a12-1», KzLaw.Acts.Z990000429_.«a13», KzLaw.Acts.Z990000429_.«a14», KzLaw.Acts.Z990000429_.«a15», KzLaw.Acts.Z990000429_.«a16», KzLaw.Acts.Z990000429_.«a17», KzLaw.Acts.Z990000429_.«a18», KzLaw.Acts.Z990000429_.«a19», KzLaw.Acts.Z990000429_.«a20», KzLaw.Acts.Z990000429_.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z990000429_
