import KzLaw.Acts.Z930002200_.S0

/-! О реабилитации жертв массовых политических репрессий (law, 1993-04-14); consolidated text as captured 2026-08-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385953.65/warc/CC-MAIN-20260816062741-20260816092741-00390.warc.gz -/

namespace KzLaw.Acts.Z930002200_
open KzLaw

noncomputable def act : Act := ⟨"Z930002200_", .inForce, [KzLaw.Acts.Z930002200_.«a1», KzLaw.Acts.Z930002200_.«a2», KzLaw.Acts.Z930002200_.«a3», KzLaw.Acts.Z930002200_.«a4», KzLaw.Acts.Z930002200_.«a5», KzLaw.Acts.Z930002200_.«a6», KzLaw.Acts.Z930002200_.«a7», KzLaw.Acts.Z930002200_.«a8», KzLaw.Acts.Z930002200_.«a9», KzLaw.Acts.Z930002200_.«a10», KzLaw.Acts.Z930002200_.«a11», KzLaw.Acts.Z930002200_.«a12», KzLaw.Acts.Z930002200_.«a13», KzLaw.Acts.Z930002200_.«a14», KzLaw.Acts.Z930002200_.«a15», KzLaw.Acts.Z930002200_.«a16», KzLaw.Acts.Z930002200_.«a17», KzLaw.Acts.Z930002200_.«a18», KzLaw.Acts.Z930002200_.«a19», KzLaw.Acts.Z930002200_.«a20», KzLaw.Acts.Z930002200_.«a21», KzLaw.Acts.Z930002200_.«a22», KzLaw.Acts.Z930002200_.«a23», KzLaw.Acts.Z930002200_.«a24», KzLaw.Acts.Z930002200_.«a25», KzLaw.Acts.Z930002200_.«a26», KzLaw.Acts.Z930002200_.«a27», KzLaw.Acts.Z930002200_.«a28»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z930002200_
