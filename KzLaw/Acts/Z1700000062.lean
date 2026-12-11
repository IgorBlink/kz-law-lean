import KzLaw.Acts.Z1700000062.S0

/-! О коллекторской деятельности (law, 2017-05-06); consolidated text as captured 2026-05-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-21/segments/1778213680315.97/warc/CC-MAIN-20260518174101-20260518204101-00006.warc.gz -/

namespace KzLaw.Acts.Z1700000062
open KzLaw

noncomputable def act : Act := ⟨"Z1700000062", .inForce, [KzLaw.Acts.Z1700000062.«a1», KzLaw.Acts.Z1700000062.«a2», KzLaw.Acts.Z1700000062.«a2-1», KzLaw.Acts.Z1700000062.«a3», KzLaw.Acts.Z1700000062.«a4», KzLaw.Acts.Z1700000062.«a5», KzLaw.Acts.Z1700000062.«a6», KzLaw.Acts.Z1700000062.«a6-1», KzLaw.Acts.Z1700000062.«a7», KzLaw.Acts.Z1700000062.«a8», KzLaw.Acts.Z1700000062.«a9», KzLaw.Acts.Z1700000062.«a10», KzLaw.Acts.Z1700000062.«a11», KzLaw.Acts.Z1700000062.«a12», KzLaw.Acts.Z1700000062.«a13», KzLaw.Acts.Z1700000062.«a14», KzLaw.Acts.Z1700000062.«a15», KzLaw.Acts.Z1700000062.«a16», KzLaw.Acts.Z1700000062.«a17», KzLaw.Acts.Z1700000062.«a18», KzLaw.Acts.Z1700000062.«a19», KzLaw.Acts.Z1700000062.«a19-1», KzLaw.Acts.Z1700000062.«a19-2», KzLaw.Acts.Z1700000062.«a19-3», KzLaw.Acts.Z1700000062.«a19-4», KzLaw.Acts.Z1700000062.«a19-5», KzLaw.Acts.Z1700000062.«a19-6», KzLaw.Acts.Z1700000062.«a19-7», KzLaw.Acts.Z1700000062.«a19-8», KzLaw.Acts.Z1700000062.«a19-9», KzLaw.Acts.Z1700000062.«a20», KzLaw.Acts.Z1700000062.«a21», KzLaw.Acts.Z1700000062.«a22»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1700000062
