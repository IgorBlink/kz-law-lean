import KzLaw.Acts.Z000000053_.S0

/-! Об обеспечении единства измерений (law, 2000-06-07); consolidated text as captured 2026-04-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775805908780.58/warc/CC-MAIN-20260413163432-20260413193432-00621.warc.gz -/

namespace KzLaw.Acts.Z000000053_
open KzLaw

noncomputable def act : Act := ⟨"Z000000053_", .inForce, [KzLaw.Acts.Z000000053_.«a1», KzLaw.Acts.Z000000053_.«a2», KzLaw.Acts.Z000000053_.«a3», KzLaw.Acts.Z000000053_.«a4», KzLaw.Acts.Z000000053_.«a5», KzLaw.Acts.Z000000053_.«a6», KzLaw.Acts.Z000000053_.«a6-1», KzLaw.Acts.Z000000053_.«a6-2», KzLaw.Acts.Z000000053_.«a6-3», KzLaw.Acts.Z000000053_.«a6-4», KzLaw.Acts.Z000000053_.«a6-5», KzLaw.Acts.Z000000053_.«a7», KzLaw.Acts.Z000000053_.«a8», KzLaw.Acts.Z000000053_.«a9», KzLaw.Acts.Z000000053_.«a10», KzLaw.Acts.Z000000053_.«a10-1», KzLaw.Acts.Z000000053_.«a11», KzLaw.Acts.Z000000053_.«a11-1», KzLaw.Acts.Z000000053_.«a11-2», KzLaw.Acts.Z000000053_.«a11-3», KzLaw.Acts.Z000000053_.«a12», KzLaw.Acts.Z000000053_.«a17», KzLaw.Acts.Z000000053_.«a18», KzLaw.Acts.Z000000053_.«a19», KzLaw.Acts.Z000000053_.«a20», KzLaw.Acts.Z000000053_.«a20-1», KzLaw.Acts.Z000000053_.«a21», KzLaw.Acts.Z000000053_.«a22», KzLaw.Acts.Z000000053_.«a23», KzLaw.Acts.Z000000053_.«a24», KzLaw.Acts.Z000000053_.«a25», KzLaw.Acts.Z000000053_.«a26», KzLaw.Acts.Z000000053_.«a27», KzLaw.Acts.Z000000053_.«a28», KzLaw.Acts.Z000000053_.«a28-1», KzLaw.Acts.Z000000053_.«a29», KzLaw.Acts.Z000000053_.«a30», KzLaw.Acts.Z000000053_.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z000000053_
