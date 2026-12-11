import KzLaw.Acts.Z1000000351.S0

/-! О государственном регулировании производства и оборота биотоплива (law, 2010-11-15); consolidated text as captured 2026-02-18:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-08/segments/1770395864658.85/warc/CC-MAIN-20260218050034-20260218080034-00210.warc.gz -/

namespace KzLaw.Acts.Z1000000351
open KzLaw

noncomputable def act : Act := ⟨"Z1000000351", .inForce, [KzLaw.Acts.Z1000000351.«a1», KzLaw.Acts.Z1000000351.«a2», KzLaw.Acts.Z1000000351.«a3», KzLaw.Acts.Z1000000351.«a4», KzLaw.Acts.Z1000000351.«a5», KzLaw.Acts.Z1000000351.«a6», KzLaw.Acts.Z1000000351.«a7», KzLaw.Acts.Z1000000351.«a7-1», KzLaw.Acts.Z1000000351.«a8», KzLaw.Acts.Z1000000351.«a9», KzLaw.Acts.Z1000000351.«a10», KzLaw.Acts.Z1000000351.«a11», KzLaw.Acts.Z1000000351.«a12», KzLaw.Acts.Z1000000351.«a13», KzLaw.Acts.Z1000000351.«a14», KzLaw.Acts.Z1000000351.«a15», KzLaw.Acts.Z1000000351.«a16», KzLaw.Acts.Z1000000351.«a17», KzLaw.Acts.Z1000000351.«a18», KzLaw.Acts.Z1000000351.«a19», KzLaw.Acts.Z1000000351.«a20», KzLaw.Acts.Z1000000351.«a21», KzLaw.Acts.Z1000000351.«a22», KzLaw.Acts.Z1000000351.«a23», KzLaw.Acts.Z1000000351.«a24»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1000000351
