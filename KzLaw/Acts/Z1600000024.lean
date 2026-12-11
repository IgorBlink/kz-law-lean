import KzLaw.Acts.Z1600000024.S0

/-! Об объемах трансфертов общего характера между республиканским и областными бюджетами, бюджетами городов республиканского значения, столицы на 2017 – 2019 годы (law, 2016-11-29); consolidated text as captured 2025-11-19:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-47/segments/1762439657349.95/warc/CC-MAIN-20251119032929-20251119062929-00084.warc.gz -/

namespace KzLaw.Acts.Z1600000024
open KzLaw

noncomputable def act : Act := ⟨"Z1600000024", .inForce, [KzLaw.Acts.Z1600000024.«a1», KzLaw.Acts.Z1600000024.«a2», KzLaw.Acts.Z1600000024.«a3», KzLaw.Acts.Z1600000024.«a4», KzLaw.Acts.Z1600000024.«aannex1», KzLaw.Acts.Z1600000024.«aannex2», KzLaw.Acts.Z1600000024.«aannex3», KzLaw.Acts.Z1600000024.«aannex4», KzLaw.Acts.Z1600000024.«aannex5», KzLaw.Acts.Z1600000024.«aannex6», KzLaw.Acts.Z1600000024.«aannex7», KzLaw.Acts.Z1600000024.«aannex8»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1600000024
