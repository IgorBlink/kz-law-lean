import KzLaw.Acts.Z1300000094.S0

/-! О персональных данных и их защите (law, 2013-05-21); consolidated text as captured 2026-04-13:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-17/segments/1775805908780.58/warc/CC-MAIN-20260413163432-20260413193432-00009.warc.gz -/

namespace KzLaw.Acts.Z1300000094
open KzLaw

noncomputable def act : Act := ⟨"Z1300000094", .inForce, [KzLaw.Acts.Z1300000094.«a1», KzLaw.Acts.Z1300000094.«a2», KzLaw.Acts.Z1300000094.«a3», KzLaw.Acts.Z1300000094.«a4», KzLaw.Acts.Z1300000094.«a5», KzLaw.Acts.Z1300000094.«a6», KzLaw.Acts.Z1300000094.«a7», KzLaw.Acts.Z1300000094.«a8», KzLaw.Acts.Z1300000094.«a8-1», KzLaw.Acts.Z1300000094.«a8-2», KzLaw.Acts.Z1300000094.«a9», KzLaw.Acts.Z1300000094.«a10», KzLaw.Acts.Z1300000094.«a11», KzLaw.Acts.Z1300000094.«a12», KzLaw.Acts.Z1300000094.«a13», KzLaw.Acts.Z1300000094.«a14», KzLaw.Acts.Z1300000094.«a15», KzLaw.Acts.Z1300000094.«a16», KzLaw.Acts.Z1300000094.«a17», KzLaw.Acts.Z1300000094.«a18», KzLaw.Acts.Z1300000094.«a19», KzLaw.Acts.Z1300000094.«a19-1», KzLaw.Acts.Z1300000094.«a20», KzLaw.Acts.Z1300000094.«a21», KzLaw.Acts.Z1300000094.«a22», KzLaw.Acts.Z1300000094.«a23», KzLaw.Acts.Z1300000094.«a23-1», KzLaw.Acts.Z1300000094.«a24», KzLaw.Acts.Z1300000094.«a25», KzLaw.Acts.Z1300000094.«a26», KzLaw.Acts.Z1300000094.«a27», KzLaw.Acts.Z1300000094.«a27-1», KzLaw.Acts.Z1300000094.«a27-2», KzLaw.Acts.Z1300000094.«a27-3», KzLaw.Acts.Z1300000094.«a28», KzLaw.Acts.Z1300000094.«a29», KzLaw.Acts.Z1300000094.«a30», KzLaw.Acts.Z1300000094.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1300000094
