import KzLaw.Acts.Z2200000152.S0

/-! Об амнистии (law, 2022-11-02); consolidated text as captured 2024-07-19:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2024-30/segments/1720763514908.1/warc/CC-MAIN-20240719135636-20240719165636-00039.warc.gz -/

namespace KzLaw.Acts.Z2200000152
open KzLaw

noncomputable def act : Act := ⟨"Z2200000152", .inForce, [KzLaw.Acts.Z2200000152.«a1», KzLaw.Acts.Z2200000152.«a2», KzLaw.Acts.Z2200000152.«a3», KzLaw.Acts.Z2200000152.«a4»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z2200000152
