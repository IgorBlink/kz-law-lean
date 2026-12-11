import KzLaw.Acts.Z010000173_.S0

/-! Об амнистии граждан Республики Казахстан в связи с легализацией ими денег (law, 2001-04-02); consolidated text as captured 2026-06-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687572343.29/warc/CC-MAIN-20260607221841-20260608011841-00904.warc.gz -/

namespace KzLaw.Acts.Z010000173_
open KzLaw

noncomputable def act : Act := ⟨"Z010000173_", .inForce, [KzLaw.Acts.Z010000173_.«a1», KzLaw.Acts.Z010000173_.«a2», KzLaw.Acts.Z010000173_.«a3», KzLaw.Acts.Z010000173_.«a5», KzLaw.Acts.Z010000173_.«a6», KzLaw.Acts.Z010000173_.«a7», KzLaw.Acts.Z010000173_.«a8», KzLaw.Acts.Z010000173_.«a9»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000173_
