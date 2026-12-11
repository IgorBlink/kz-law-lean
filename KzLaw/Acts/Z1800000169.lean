import KzLaw.Acts.Z1800000169.S0

/-! О защите детей от информации, причиняющей вред их здоровью и развитию (law, 2018-07-02); consolidated text as captured 2026-09-08:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-39/segments/1788492699814.51/warc/CC-MAIN-20260908144316-20260908174316-00544.warc.gz -/

namespace KzLaw.Acts.Z1800000169
open KzLaw

noncomputable def act : Act := ⟨"Z1800000169", .inForce, [KzLaw.Acts.Z1800000169.«a1», KzLaw.Acts.Z1800000169.«a2», KzLaw.Acts.Z1800000169.«a3», KzLaw.Acts.Z1800000169.«a4», KzLaw.Acts.Z1800000169.«a5», KzLaw.Acts.Z1800000169.«a6», KzLaw.Acts.Z1800000169.«a7», KzLaw.Acts.Z1800000169.«a8», KzLaw.Acts.Z1800000169.«a9», KzLaw.Acts.Z1800000169.«a10», KzLaw.Acts.Z1800000169.«a11», KzLaw.Acts.Z1800000169.«a12», KzLaw.Acts.Z1800000169.«a13», KzLaw.Acts.Z1800000169.«a14», KzLaw.Acts.Z1800000169.«a15», KzLaw.Acts.Z1800000169.«a16», KzLaw.Acts.Z1800000169.«a17», KzLaw.Acts.Z1800000169.«a18», KzLaw.Acts.Z1800000169.«a19», KzLaw.Acts.Z1800000169.«a20»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1800000169
