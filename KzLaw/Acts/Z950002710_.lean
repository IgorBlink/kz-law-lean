import KzLaw.Acts.Z950002710_.S0

/-! Об органах национальной безопасности Республики Казахстан (law, 1995-12-21); consolidated text as captured 2026-06-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687573381.9/warc/CC-MAIN-20260615163408-20260615193408-00643.warc.gz -/

namespace KzLaw.Acts.Z950002710_
open KzLaw

noncomputable def act : Act := ⟨"Z950002710_", .inForce, [KzLaw.Acts.Z950002710_.«a1», KzLaw.Acts.Z950002710_.«a1-1», KzLaw.Acts.Z950002710_.«a2», KzLaw.Acts.Z950002710_.«a3», KzLaw.Acts.Z950002710_.«a4», KzLaw.Acts.Z950002710_.«a5», KzLaw.Acts.Z950002710_.«a6», KzLaw.Acts.Z950002710_.«a7», KzLaw.Acts.Z950002710_.«a8», KzLaw.Acts.Z950002710_.«a8-1», KzLaw.Acts.Z950002710_.«a9», KzLaw.Acts.Z950002710_.«a10», KzLaw.Acts.Z950002710_.«a10-1», KzLaw.Acts.Z950002710_.«a10-2», KzLaw.Acts.Z950002710_.«a11», KzLaw.Acts.Z950002710_.«a12», KzLaw.Acts.Z950002710_.«a13», KzLaw.Acts.Z950002710_.«a13-1», KzLaw.Acts.Z950002710_.«a14», KzLaw.Acts.Z950002710_.«a15», KzLaw.Acts.Z950002710_.«a15-1», KzLaw.Acts.Z950002710_.«a15-2», KzLaw.Acts.Z950002710_.«a15-3», KzLaw.Acts.Z950002710_.«a15-4», KzLaw.Acts.Z950002710_.«a16», KzLaw.Acts.Z950002710_.«a17», KzLaw.Acts.Z950002710_.«a18», KzLaw.Acts.Z950002710_.«a19», KzLaw.Acts.Z950002710_.«a20», KzLaw.Acts.Z950002710_.«a21», KzLaw.Acts.Z950002710_.«a22», KzLaw.Acts.Z950002710_.«a23», KzLaw.Acts.Z950002710_.«a24», KzLaw.Acts.Z950002710_.«a25», KzLaw.Acts.Z950002710_.«a26», KzLaw.Acts.Z950002710_.«a27», KzLaw.Acts.Z950002710_.«a28», KzLaw.Acts.Z950002710_.«a145»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z950002710_
