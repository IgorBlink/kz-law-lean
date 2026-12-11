import KzLaw.Acts.Z970000127_.S0

/-! О мобилизационной подготовке и мобилизации (law, 1997-06-16); consolidated text as captured 2025-11-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439344120.7/warc/CC-MAIN-20251115140257-20251115170257-00788.warc.gz -/

namespace KzLaw.Acts.Z970000127_
open KzLaw

noncomputable def act : Act := ⟨"Z970000127_", .inForce, [KzLaw.Acts.Z970000127_.«a1», KzLaw.Acts.Z970000127_.«a2», KzLaw.Acts.Z970000127_.«a3», KzLaw.Acts.Z970000127_.«a4», KzLaw.Acts.Z970000127_.«a5», KzLaw.Acts.Z970000127_.«a6», KzLaw.Acts.Z970000127_.«a7», KzLaw.Acts.Z970000127_.«a7-1», KzLaw.Acts.Z970000127_.«a8», KzLaw.Acts.Z970000127_.«a8-1», KzLaw.Acts.Z970000127_.«a9», KzLaw.Acts.Z970000127_.«a10», KzLaw.Acts.Z970000127_.«a11», KzLaw.Acts.Z970000127_.«a12», KzLaw.Acts.Z970000127_.«a13», KzLaw.Acts.Z970000127_.«a14», KzLaw.Acts.Z970000127_.«a15», KzLaw.Acts.Z970000127_.«a16», KzLaw.Acts.Z970000127_.«a17», KzLaw.Acts.Z970000127_.«a18», KzLaw.Acts.Z970000127_.«a19», KzLaw.Acts.Z970000127_.«a19-1», KzLaw.Acts.Z970000127_.«a19-2», KzLaw.Acts.Z970000127_.«a20», KzLaw.Acts.Z970000127_.«a21», KzLaw.Acts.Z970000127_.«a22»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z970000127_
