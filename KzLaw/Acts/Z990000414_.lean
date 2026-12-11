import KzLaw.Acts.Z990000414_.S0

/-! О государственном специальном пособии лицам, работавшим на подземных и открытых горных работах, на работах с особо вредными и особо тяжелыми условиями труда или на работах с вредными и тяжелыми условиями труда (law, 1999-07-13); consolidated text as captured 2026-07-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951895.57/warc/CC-MAIN-20260717072942-20260717102942-00092.warc.gz -/

namespace KzLaw.Acts.Z990000414_
open KzLaw

noncomputable def act : Act := ⟨"Z990000414_", .inForce, [KzLaw.Acts.Z990000414_.«a1», KzLaw.Acts.Z990000414_.«a2», KzLaw.Acts.Z990000414_.«a3», KzLaw.Acts.Z990000414_.«a4», KzLaw.Acts.Z990000414_.«a5», KzLaw.Acts.Z990000414_.«a5-1», KzLaw.Acts.Z990000414_.«a5-2», KzLaw.Acts.Z990000414_.«a6», KzLaw.Acts.Z990000414_.«a7», KzLaw.Acts.Z990000414_.«a8»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z990000414_
