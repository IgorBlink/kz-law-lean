import KzLaw.Acts.Z1500000383.S0

/-! Об общественных советах (law, 2015-11-02); consolidated text as captured 2026-07-11:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-30/segments/1783663951473.63/warc/CC-MAIN-20260711043148-20260711073148-00615.warc.gz -/

namespace KzLaw.Acts.Z1500000383
open KzLaw

noncomputable def act : Act := ⟨"Z1500000383", .inForce, [KzLaw.Acts.Z1500000383.«a1», KzLaw.Acts.Z1500000383.«a2», KzLaw.Acts.Z1500000383.«a2-1», KzLaw.Acts.Z1500000383.«a3», KzLaw.Acts.Z1500000383.«a4», KzLaw.Acts.Z1500000383.«a5», KzLaw.Acts.Z1500000383.«a5-1», KzLaw.Acts.Z1500000383.«a6», KzLaw.Acts.Z1500000383.«a7», KzLaw.Acts.Z1500000383.«a8», KzLaw.Acts.Z1500000383.«a9», KzLaw.Acts.Z1500000383.«a10», KzLaw.Acts.Z1500000383.«a11», KzLaw.Acts.Z1500000383.«a12», KzLaw.Acts.Z1500000383.«a13», KzLaw.Acts.Z1500000383.«a14», KzLaw.Acts.Z1500000383.«a15», KzLaw.Acts.Z1500000383.«a15-1», KzLaw.Acts.Z1500000383.«a16», KzLaw.Acts.Z1500000383.«a17», KzLaw.Acts.Z1500000383.«a18», KzLaw.Acts.Z1500000383.«a19», KzLaw.Acts.Z1500000383.«a20», KzLaw.Acts.Z1500000383.«a21», KzLaw.Acts.Z1500000383.«a22», KzLaw.Acts.Z1500000383.«a23», KzLaw.Acts.Z1500000383.«a24»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1500000383
