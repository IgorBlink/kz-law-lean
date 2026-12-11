import KzLaw.Acts.Z040000573_.S0

/-! О кредитных бюро и формировании кредитных историй в Республике Казахстан (law, 2004-07-06); consolidated text as captured 2026-04-23:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775806214018.91/warc/CC-MAIN-20260422225539-20260423015539-00623.warc.gz -/

namespace KzLaw.Acts.Z040000573_
open KzLaw

noncomputable def act : Act := ⟨"Z040000573_", .inForce, [KzLaw.Acts.Z040000573_.«a1», KzLaw.Acts.Z040000573_.«a2», KzLaw.Acts.Z040000573_.«a2-1», KzLaw.Acts.Z040000573_.«a3», KzLaw.Acts.Z040000573_.«a4», KzLaw.Acts.Z040000573_.«a5», KzLaw.Acts.Z040000573_.«a6», KzLaw.Acts.Z040000573_.«a7», KzLaw.Acts.Z040000573_.«a7-1», KzLaw.Acts.Z040000573_.«a8», KzLaw.Acts.Z040000573_.«a8-1», KzLaw.Acts.Z040000573_.«a9», KzLaw.Acts.Z040000573_.«a10», KzLaw.Acts.Z040000573_.«a11», KzLaw.Acts.Z040000573_.«a12», KzLaw.Acts.Z040000573_.«a13», KzLaw.Acts.Z040000573_.«a14», KzLaw.Acts.Z040000573_.«a15», KzLaw.Acts.Z040000573_.«a16», KzLaw.Acts.Z040000573_.«a17», KzLaw.Acts.Z040000573_.«a18», KzLaw.Acts.Z040000573_.«a19», KzLaw.Acts.Z040000573_.«a20», KzLaw.Acts.Z040000573_.«a21», KzLaw.Acts.Z040000573_.«a22», KzLaw.Acts.Z040000573_.«a23», KzLaw.Acts.Z040000573_.«a24», KzLaw.Acts.Z040000573_.«a25», KzLaw.Acts.Z040000573_.«a26», KzLaw.Acts.Z040000573_.«a27», KzLaw.Acts.Z040000573_.«a28», KzLaw.Acts.Z040000573_.«a29», KzLaw.Acts.Z040000573_.«a30», KzLaw.Acts.Z040000573_.«a30-1», KzLaw.Acts.Z040000573_.«a30-2», KzLaw.Acts.Z040000573_.«a30-3», KzLaw.Acts.Z040000573_.«a31», KzLaw.Acts.Z040000573_.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z040000573_
