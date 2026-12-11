import KzLaw.Acts.Z920003600_.S0

/-! О социальной защите гpаждан, постpадавших вследствие ядеpных испытаний на Семипалатинском испытательном ядеpном полигоне (law, ); consolidated text as captured 2026-08-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385515.44/warc/CC-MAIN-20260812135259-20260812165259-00890.warc.gz -/

namespace KzLaw.Acts.Z920003600_
open KzLaw

noncomputable def act : Act := ⟨"Z920003600_", .inForce, [KzLaw.Acts.Z920003600_.«a1», KzLaw.Acts.Z920003600_.«a2», KzLaw.Acts.Z920003600_.«a3», KzLaw.Acts.Z920003600_.«a4», KzLaw.Acts.Z920003600_.«a5», KzLaw.Acts.Z920003600_.«a6», KzLaw.Acts.Z920003600_.«a7», KzLaw.Acts.Z920003600_.«a8», KzLaw.Acts.Z920003600_.«a9», KzLaw.Acts.Z920003600_.«a10», KzLaw.Acts.Z920003600_.«a11», KzLaw.Acts.Z920003600_.«a12», KzLaw.Acts.Z920003600_.«a13», KzLaw.Acts.Z920003600_.«a14», KzLaw.Acts.Z920003600_.«a15», KzLaw.Acts.Z920003600_.«a16», KzLaw.Acts.Z920003600_.«a17», KzLaw.Acts.Z920003600_.«a18», KzLaw.Acts.Z920003600_.«a19», KzLaw.Acts.Z920003600_.«a20», KzLaw.Acts.Z920003600_.«a21»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z920003600_
