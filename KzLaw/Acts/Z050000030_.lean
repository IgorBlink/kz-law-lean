import KzLaw.Acts.Z050000030_.S0

/-! Об обязательном страховании работника от несчастных случаев при исполнении им трудовых (служебных) обязанностей (law, 2005-02-07); consolidated text as captured 2026-09-10:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699937.39/warc/CC-MAIN-20260910153055-20260910183055-00268.warc.gz -/

namespace KzLaw.Acts.Z050000030_
open KzLaw

noncomputable def act : Act := ⟨"Z050000030_", .inForce, [KzLaw.Acts.Z050000030_.«a1», KzLaw.Acts.Z050000030_.«a2», KzLaw.Acts.Z050000030_.«a3», KzLaw.Acts.Z050000030_.«a4», KzLaw.Acts.Z050000030_.«a5», KzLaw.Acts.Z050000030_.«a6», KzLaw.Acts.Z050000030_.«a6-1», KzLaw.Acts.Z050000030_.«a6-2», KzLaw.Acts.Z050000030_.«a7», KzLaw.Acts.Z050000030_.«a8», KzLaw.Acts.Z050000030_.«a9», KzLaw.Acts.Z050000030_.«a10», KzLaw.Acts.Z050000030_.«a11», KzLaw.Acts.Z050000030_.«a12», KzLaw.Acts.Z050000030_.«a13», KzLaw.Acts.Z050000030_.«a14», KzLaw.Acts.Z050000030_.«a15», KzLaw.Acts.Z050000030_.«a16», KzLaw.Acts.Z050000030_.«a16-1», KzLaw.Acts.Z050000030_.«a17», KzLaw.Acts.Z050000030_.«a17-1», KzLaw.Acts.Z050000030_.«a18», KzLaw.Acts.Z050000030_.«a19», KzLaw.Acts.Z050000030_.«a19-1», KzLaw.Acts.Z050000030_.«a20», KzLaw.Acts.Z050000030_.«a21», KzLaw.Acts.Z050000030_.«a22», KzLaw.Acts.Z050000030_.«a23», KzLaw.Acts.Z050000030_.«a23-1», KzLaw.Acts.Z050000030_.«a23-2», KzLaw.Acts.Z050000030_.«a24», KzLaw.Acts.Z050000030_.«a24-1», KzLaw.Acts.Z050000030_.«a25», KzLaw.Acts.Z050000030_.«a26», KzLaw.Acts.Z050000030_.«a27», KzLaw.Acts.Z050000030_.«a28»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z050000030_
