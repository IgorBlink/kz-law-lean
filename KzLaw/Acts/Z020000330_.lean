import KzLaw.Acts.Z020000330_.S0

/-! О комплексной предпринимательской лицензии (франчайзинге) (law, 2002-06-24); consolidated text as captured 2026-08-19:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091681394.92/warc/CC-MAIN-20260819164830-20260819194830-00734.warc.gz -/

namespace KzLaw.Acts.Z020000330_
open KzLaw

noncomputable def act : Act := ⟨"Z020000330_", .inForce, [KzLaw.Acts.Z020000330_.«a1», KzLaw.Acts.Z020000330_.«a2», KzLaw.Acts.Z020000330_.«a3», KzLaw.Acts.Z020000330_.«a4», KzLaw.Acts.Z020000330_.«a5», KzLaw.Acts.Z020000330_.«a6», KzLaw.Acts.Z020000330_.«a7», KzLaw.Acts.Z020000330_.«a8», KzLaw.Acts.Z020000330_.«a9», KzLaw.Acts.Z020000330_.«a10», KzLaw.Acts.Z020000330_.«a11», KzLaw.Acts.Z020000330_.«a12», KzLaw.Acts.Z020000330_.«a13», KzLaw.Acts.Z020000330_.«a14», KzLaw.Acts.Z020000330_.«a15», KzLaw.Acts.Z020000330_.«a16», KzLaw.Acts.Z020000330_.«a17», KzLaw.Acts.Z020000330_.«a18», KzLaw.Acts.Z020000330_.«a19», KzLaw.Acts.Z020000330_.«a20», KzLaw.Acts.Z020000330_.«a21», KzLaw.Acts.Z020000330_.«a22», KzLaw.Acts.Z020000330_.«a23», KzLaw.Acts.Z020000330_.«a24»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000330_
