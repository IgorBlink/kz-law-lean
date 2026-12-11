import KzLaw.Acts.Z1200000020.S0

/-! О магистральном трубопроводе (law, 2012-06-22); consolidated text as captured 2026-06-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-25/segments/1780687573334.26/warc/CC-MAIN-20260615132716-20260615162716-00988.warc.gz -/

namespace KzLaw.Acts.Z1200000020
open KzLaw

noncomputable def act : Act := ⟨"Z1200000020", .inForce, [KzLaw.Acts.Z1200000020.«a1», KzLaw.Acts.Z1200000020.«a2», KzLaw.Acts.Z1200000020.«a3», KzLaw.Acts.Z1200000020.«a4», KzLaw.Acts.Z1200000020.«a5», KzLaw.Acts.Z1200000020.«a6», KzLaw.Acts.Z1200000020.«a7», KzLaw.Acts.Z1200000020.«a8», KzLaw.Acts.Z1200000020.«a9», KzLaw.Acts.Z1200000020.«a10», KzLaw.Acts.Z1200000020.«a11», KzLaw.Acts.Z1200000020.«a12», KzLaw.Acts.Z1200000020.«a13», KzLaw.Acts.Z1200000020.«a14», KzLaw.Acts.Z1200000020.«a15», KzLaw.Acts.Z1200000020.«a16», KzLaw.Acts.Z1200000020.«a17», KzLaw.Acts.Z1200000020.«a18», KzLaw.Acts.Z1200000020.«a19», KzLaw.Acts.Z1200000020.«a20», KzLaw.Acts.Z1200000020.«a21», KzLaw.Acts.Z1200000020.«a22», KzLaw.Acts.Z1200000020.«a23», KzLaw.Acts.Z1200000020.«a24», KzLaw.Acts.Z1200000020.«a25», KzLaw.Acts.Z1200000020.«a25-1», KzLaw.Acts.Z1200000020.«a26», KzLaw.Acts.Z1200000020.«a27», KzLaw.Acts.Z1200000020.«a28», KzLaw.Acts.Z1200000020.«a29», KzLaw.Acts.Z1200000020.«a30», KzLaw.Acts.Z1200000020.«a31», KzLaw.Acts.Z1200000020.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1200000020
