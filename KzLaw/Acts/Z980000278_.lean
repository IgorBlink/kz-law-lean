import KzLaw.Acts.Z980000278_.S0

/-! О ПЛЕМЕННОМ ЖИВОТНОВОДСТВЕ (law, 1998-07-09); consolidated text as captured 2026-07-20:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663952318.74/warc/CC-MAIN-20260720030358-20260720060358-00600.warc.gz -/

namespace KzLaw.Acts.Z980000278_
open KzLaw

noncomputable def act : Act := ⟨"Z980000278_", .inForce, [KzLaw.Acts.Z980000278_.«a1», KzLaw.Acts.Z980000278_.«a2», KzLaw.Acts.Z980000278_.«a3», KzLaw.Acts.Z980000278_.«a4», KzLaw.Acts.Z980000278_.«a5», KzLaw.Acts.Z980000278_.«a6», KzLaw.Acts.Z980000278_.«a7», KzLaw.Acts.Z980000278_.«a8», KzLaw.Acts.Z980000278_.«a9», KzLaw.Acts.Z980000278_.«a10», KzLaw.Acts.Z980000278_.«a11», KzLaw.Acts.Z980000278_.«a12», KzLaw.Acts.Z980000278_.«a13», KzLaw.Acts.Z980000278_.«a14», KzLaw.Acts.Z980000278_.«a15», KzLaw.Acts.Z980000278_.«a16», KzLaw.Acts.Z980000278_.«a16-1», KzLaw.Acts.Z980000278_.«a16-2», KzLaw.Acts.Z980000278_.«a16-3», KzLaw.Acts.Z980000278_.«a16-4», KzLaw.Acts.Z980000278_.«a16-5», KzLaw.Acts.Z980000278_.«a17», KzLaw.Acts.Z980000278_.«a18», KzLaw.Acts.Z980000278_.«a19», KzLaw.Acts.Z980000278_.«a20», KzLaw.Acts.Z980000278_.«a20-1», KzLaw.Acts.Z980000278_.«a21», KzLaw.Acts.Z980000278_.«a22», KzLaw.Acts.Z980000278_.«a23», KzLaw.Acts.Z980000278_.«a24», KzLaw.Acts.Z980000278_.«a25», KzLaw.Acts.Z980000278_.«a26», KzLaw.Acts.Z980000278_.«a27», KzLaw.Acts.Z980000278_.«a28», KzLaw.Acts.Z980000278_.«a28-1», KzLaw.Acts.Z980000278_.«a28-2», KzLaw.Acts.Z980000278_.«a28-3», KzLaw.Acts.Z980000278_.«a30», KzLaw.Acts.Z980000278_.«a31», KzLaw.Acts.Z980000278_.«a32», KzLaw.Acts.Z980000278_.«a33»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z980000278_
