import KzLaw.Acts.Z010000178_.S0

/-! О Банке Развития Казахстана (law, 2001-04-25); consolidated text as captured 2026-04-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775805908781.55/warc/CC-MAIN-20260413193854-20260413223854-00674.warc.gz -/

namespace KzLaw.Acts.Z010000178_
open KzLaw

noncomputable def act : Act := ⟨"Z010000178_", .inForce, [KzLaw.Acts.Z010000178_.«a1», KzLaw.Acts.Z010000178_.«a1-1», KzLaw.Acts.Z010000178_.«a2», KzLaw.Acts.Z010000178_.«a3», KzLaw.Acts.Z010000178_.«a4», KzLaw.Acts.Z010000178_.«a4-1», KzLaw.Acts.Z010000178_.«a5», KzLaw.Acts.Z010000178_.«a6», KzLaw.Acts.Z010000178_.«a7», KzLaw.Acts.Z010000178_.«a8», KzLaw.Acts.Z010000178_.«a9», KzLaw.Acts.Z010000178_.«a10», KzLaw.Acts.Z010000178_.«a11», KzLaw.Acts.Z010000178_.«a12», KzLaw.Acts.Z010000178_.«a12-1», KzLaw.Acts.Z010000178_.«a13», KzLaw.Acts.Z010000178_.«a14», KzLaw.Acts.Z010000178_.«a14-1», KzLaw.Acts.Z010000178_.«a15», KzLaw.Acts.Z010000178_.«a16», KzLaw.Acts.Z010000178_.«a17», KzLaw.Acts.Z010000178_.«a18», KzLaw.Acts.Z010000178_.«a19», KzLaw.Acts.Z010000178_.«a20», KzLaw.Acts.Z010000178_.«a21», KzLaw.Acts.Z010000178_.«a22», KzLaw.Acts.Z010000178_.«a23», KzLaw.Acts.Z010000178_.«a24», KzLaw.Acts.Z010000178_.«a25», KzLaw.Acts.Z010000178_.«a26», KzLaw.Acts.Z010000178_.«a27», KzLaw.Acts.Z010000178_.«a28»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000178_
