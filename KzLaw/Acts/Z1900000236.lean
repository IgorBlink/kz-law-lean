import KzLaw.Acts.Z1900000236.S0

/-! Об оборонной промышленности и государственном оборонном заказе (law, 2019-03-18); consolidated text as captured 2026-08-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385515.44/warc/CC-MAIN-20260812135259-20260812165259-00594.warc.gz -/

namespace KzLaw.Acts.Z1900000236
open KzLaw

noncomputable def act : Act := ⟨"Z1900000236", .inForce, [KzLaw.Acts.Z1900000236.«a1», KzLaw.Acts.Z1900000236.«a2», KzLaw.Acts.Z1900000236.«a3», KzLaw.Acts.Z1900000236.«a4», KzLaw.Acts.Z1900000236.«a5», KzLaw.Acts.Z1900000236.«a6», KzLaw.Acts.Z1900000236.«a6-1», KzLaw.Acts.Z1900000236.«a7», KzLaw.Acts.Z1900000236.«a8», KzLaw.Acts.Z1900000236.«a9», KzLaw.Acts.Z1900000236.«a10», KzLaw.Acts.Z1900000236.«a11», KzLaw.Acts.Z1900000236.«a12», KzLaw.Acts.Z1900000236.«a13», KzLaw.Acts.Z1900000236.«a14», KzLaw.Acts.Z1900000236.«a15», KzLaw.Acts.Z1900000236.«a16», KzLaw.Acts.Z1900000236.«a17», KzLaw.Acts.Z1900000236.«a18», KzLaw.Acts.Z1900000236.«a19», KzLaw.Acts.Z1900000236.«a20», KzLaw.Acts.Z1900000236.«a21», KzLaw.Acts.Z1900000236.«a22», KzLaw.Acts.Z1900000236.«a23», KzLaw.Acts.Z1900000236.«a24», KzLaw.Acts.Z1900000236.«a25», KzLaw.Acts.Z1900000236.«a26», KzLaw.Acts.Z1900000236.«a27», KzLaw.Acts.Z1900000236.«a28», KzLaw.Acts.Z1900000236.«a29», KzLaw.Acts.Z1900000236.«a30», KzLaw.Acts.Z1900000236.«a31», KzLaw.Acts.Z1900000236.«a32»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1900000236
