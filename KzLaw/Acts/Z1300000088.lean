import KzLaw.Acts.Z1300000088.S0

/-! О государственных и социально ответственных услугах (law, 2013-04-15); consolidated text as captured 2026-07-11:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951473.63/warc/CC-MAIN-20260711043148-20260711073148-00367.warc.gz -/

namespace KzLaw.Acts.Z1300000088
open KzLaw

noncomputable def act : Act := ⟨"Z1300000088", .inForce, [KzLaw.Acts.Z1300000088.«a1», KzLaw.Acts.Z1300000088.«a2», KzLaw.Acts.Z1300000088.«a3», KzLaw.Acts.Z1300000088.«a4», KzLaw.Acts.Z1300000088.«a5», KzLaw.Acts.Z1300000088.«a6», KzLaw.Acts.Z1300000088.«a7», KzLaw.Acts.Z1300000088.«a8», KzLaw.Acts.Z1300000088.«a9», KzLaw.Acts.Z1300000088.«a9-1», KzLaw.Acts.Z1300000088.«a10», KzLaw.Acts.Z1300000088.«a11», KzLaw.Acts.Z1300000088.«a11-1», KzLaw.Acts.Z1300000088.«a11-2», KzLaw.Acts.Z1300000088.«a12», KzLaw.Acts.Z1300000088.«a13», KzLaw.Acts.Z1300000088.«a14», KzLaw.Acts.Z1300000088.«a15», KzLaw.Acts.Z1300000088.«a16», KzLaw.Acts.Z1300000088.«a17», KzLaw.Acts.Z1300000088.«a18», KzLaw.Acts.Z1300000088.«a19», KzLaw.Acts.Z1300000088.«a19-1», KzLaw.Acts.Z1300000088.«a20», KzLaw.Acts.Z1300000088.«a21», KzLaw.Acts.Z1300000088.«a21-1», KzLaw.Acts.Z1300000088.«a21-2», KzLaw.Acts.Z1300000088.«a22», KzLaw.Acts.Z1300000088.«a23», KzLaw.Acts.Z1300000088.«a24», KzLaw.Acts.Z1300000088.«a25», KzLaw.Acts.Z1300000088.«a26», KzLaw.Acts.Z1300000088.«a27», KzLaw.Acts.Z1300000088.«a27-1», KzLaw.Acts.Z1300000088.«a27-2», KzLaw.Acts.Z1300000088.«a27-3», KzLaw.Acts.Z1300000088.«a27-4», KzLaw.Acts.Z1300000088.«a28», KzLaw.Acts.Z1300000088.«a29», KzLaw.Acts.Z1300000088.«a30», KzLaw.Acts.Z1300000088.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1300000088
