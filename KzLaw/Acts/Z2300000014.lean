import KzLaw.Acts.Z2300000014.S0

/-! О профессиональных квалификациях (law, 2023-07-04); consolidated text as captured 2026-08-17:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091674763.85/warc/CC-MAIN-20260817221418-20260818011418-00256.warc.gz -/

namespace KzLaw.Acts.Z2300000014
open KzLaw

noncomputable def act : Act := ⟨"Z2300000014", .inForce, [KzLaw.Acts.Z2300000014.«a1», KzLaw.Acts.Z2300000014.«a2», KzLaw.Acts.Z2300000014.«a3», KzLaw.Acts.Z2300000014.«a4», KzLaw.Acts.Z2300000014.«a5», KzLaw.Acts.Z2300000014.«a6», KzLaw.Acts.Z2300000014.«a7», KzLaw.Acts.Z2300000014.«a8», KzLaw.Acts.Z2300000014.«a9», KzLaw.Acts.Z2300000014.«a10», KzLaw.Acts.Z2300000014.«a11», KzLaw.Acts.Z2300000014.«a12», KzLaw.Acts.Z2300000014.«a13», KzLaw.Acts.Z2300000014.«a14», KzLaw.Acts.Z2300000014.«a15», KzLaw.Acts.Z2300000014.«a16», KzLaw.Acts.Z2300000014.«a17», KzLaw.Acts.Z2300000014.«a18», KzLaw.Acts.Z2300000014.«a19», KzLaw.Acts.Z2300000014.«a20», KzLaw.Acts.Z2300000014.«a21», KzLaw.Acts.Z2300000014.«a22», KzLaw.Acts.Z2300000014.«a23», KzLaw.Acts.Z2300000014.«a24», KzLaw.Acts.Z2300000014.«a25», KzLaw.Acts.Z2300000014.«a26», KzLaw.Acts.Z2300000014.«a27», KzLaw.Acts.Z2300000014.«a28», KzLaw.Acts.Z2300000014.«a29», KzLaw.Acts.Z2300000014.«a30», KzLaw.Acts.Z2300000014.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2300000014
