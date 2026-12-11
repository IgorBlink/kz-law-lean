import KzLaw.Acts.Z960000028_.S0

/-! Об административном надзоре за лицами, освобожденными из мест лишения свободы (law, 1996-07-15); consolidated text as captured 2025-12-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-51/segments/1764871307243.6/warc/CC-MAIN-20251207115052-20251207145052-00843.warc.gz -/

namespace KzLaw.Acts.Z960000028_
open KzLaw

noncomputable def act : Act := ⟨"Z960000028_", .inForce, [KzLaw.Acts.Z960000028_.«a1», KzLaw.Acts.Z960000028_.«a2», KzLaw.Acts.Z960000028_.«a3», KzLaw.Acts.Z960000028_.«a4», KzLaw.Acts.Z960000028_.«a5», KzLaw.Acts.Z960000028_.«a6», KzLaw.Acts.Z960000028_.«a7», KzLaw.Acts.Z960000028_.«a8», KzLaw.Acts.Z960000028_.«a9», KzLaw.Acts.Z960000028_.«a10», KzLaw.Acts.Z960000028_.«a11», KzLaw.Acts.Z960000028_.«a12», KzLaw.Acts.Z960000028_.«a13», KzLaw.Acts.Z960000028_.«a14», KzLaw.Acts.Z960000028_.«a15», KzLaw.Acts.Z960000028_.«a16», KzLaw.Acts.Z960000028_.«a17», KzLaw.Acts.Z960000028_.«a18», KzLaw.Acts.Z960000028_.«a19», KzLaw.Acts.Z960000028_.«a20»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z960000028_
