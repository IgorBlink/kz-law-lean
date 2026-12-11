import KzLaw.Acts.Z990000422_.S0

/-! Об охране селекционных достижений (law, 1999-07-13); consolidated text as captured 2026-06-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687572801.27/warc/CC-MAIN-20260613020618-20260613050618-00991.warc.gz -/

namespace KzLaw.Acts.Z990000422_
open KzLaw

noncomputable def act : Act := ⟨"Z990000422_", .inForce, [KzLaw.Acts.Z990000422_.«a1», KzLaw.Acts.Z990000422_.«a2», KzLaw.Acts.Z990000422_.«a3», KzLaw.Acts.Z990000422_.«a3-1», KzLaw.Acts.Z990000422_.«a3-2», KzLaw.Acts.Z990000422_.«a4», KzLaw.Acts.Z990000422_.«a5», KzLaw.Acts.Z990000422_.«a6», KzLaw.Acts.Z990000422_.«a7», KzLaw.Acts.Z990000422_.«a8», KzLaw.Acts.Z990000422_.«a9», KzLaw.Acts.Z990000422_.«a10», KzLaw.Acts.Z990000422_.«a11», KzLaw.Acts.Z990000422_.«a12», KzLaw.Acts.Z990000422_.«a13», KzLaw.Acts.Z990000422_.«a14», KzLaw.Acts.Z990000422_.«a15», KzLaw.Acts.Z990000422_.«a16», KzLaw.Acts.Z990000422_.«a17», KzLaw.Acts.Z990000422_.«a17-1», KzLaw.Acts.Z990000422_.«a18», KzLaw.Acts.Z990000422_.«a19», KzLaw.Acts.Z990000422_.«a20», KzLaw.Acts.Z990000422_.«a20-1», KzLaw.Acts.Z990000422_.«a20-2», KzLaw.Acts.Z990000422_.«a21», KzLaw.Acts.Z990000422_.«a21-1», KzLaw.Acts.Z990000422_.«a22», KzLaw.Acts.Z990000422_.«a22-1», KzLaw.Acts.Z990000422_.«a22-2», KzLaw.Acts.Z990000422_.«a22-3», KzLaw.Acts.Z990000422_.«a22-4», KzLaw.Acts.Z990000422_.«a22-5», KzLaw.Acts.Z990000422_.«a22-6», KzLaw.Acts.Z990000422_.«a23», KzLaw.Acts.Z990000422_.«a24», KzLaw.Acts.Z990000422_.«a25», KzLaw.Acts.Z990000422_.«a26», KzLaw.Acts.Z990000422_.«a27», KzLaw.Acts.Z990000422_.«a28», KzLaw.Acts.Z990000422_.«a29»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z990000422_
