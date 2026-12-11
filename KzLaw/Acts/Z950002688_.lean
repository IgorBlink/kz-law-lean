import KzLaw.Acts.Z950002688_.S0

/-! О Правительстве Республики Казахстан (constitutional-law, 1995-12-18); consolidated text as captured 2026-06-07:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687572343.29/warc/CC-MAIN-20260607221841-20260608011841-00827.warc.gz -/

namespace KzLaw.Acts.Z950002688_
open KzLaw

noncomputable def act : Act := ⟨"Z950002688_", .inForce, [KzLaw.Acts.Z950002688_.«a1», KzLaw.Acts.Z950002688_.«a2», KzLaw.Acts.Z950002688_.«a3», KzLaw.Acts.Z950002688_.«a3-1», KzLaw.Acts.Z950002688_.«a4», KzLaw.Acts.Z950002688_.«a5», KzLaw.Acts.Z950002688_.«a6», KzLaw.Acts.Z950002688_.«a7», KzLaw.Acts.Z950002688_.«a8», KzLaw.Acts.Z950002688_.«a9», KzLaw.Acts.Z950002688_.«a10», KzLaw.Acts.Z950002688_.«a11», KzLaw.Acts.Z950002688_.«a12», KzLaw.Acts.Z950002688_.«a13», KzLaw.Acts.Z950002688_.«a14», KzLaw.Acts.Z950002688_.«a15», KzLaw.Acts.Z950002688_.«a16», KzLaw.Acts.Z950002688_.«a17», KzLaw.Acts.Z950002688_.«a18», KzLaw.Acts.Z950002688_.«a19», KzLaw.Acts.Z950002688_.«a20», KzLaw.Acts.Z950002688_.«a21», KzLaw.Acts.Z950002688_.«a21-1», KzLaw.Acts.Z950002688_.«a22», KzLaw.Acts.Z950002688_.«a23», KzLaw.Acts.Z950002688_.«a24», KzLaw.Acts.Z950002688_.«a25», KzLaw.Acts.Z950002688_.«a26», KzLaw.Acts.Z950002688_.«a27»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z950002688_
