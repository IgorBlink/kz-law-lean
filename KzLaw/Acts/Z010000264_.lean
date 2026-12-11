import KzLaw.Acts.Z010000264_.S0

/-! О членстве Республики Казахстан в Международном Валютном Фонде, Международном Банке Реконструкции и Развития, Международной Финансовой Корпорации, Международной Ассоциации Развития, Многостороннем Агентстве Гарантии Инвестиций, Международном Центре по Урегулированию Инвестиционных Споров, Европейском Банке Реконструкции и Развития, Азиатском Банке Развития, Исламском Банке Развития, Азиатском Банке Инфраструктурных Инвестиций и Тюркском инвестиционном фонде (law, 2001-12-06); consolidated text as captured 2026-08-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-34/segments/1786091385515.44/warc/CC-MAIN-20260812135259-20260812165259-00765.warc.gz -/

namespace KzLaw.Acts.Z010000264_
open KzLaw

noncomputable def act : Act := ⟨"Z010000264_", .inForce, [KzLaw.Acts.Z010000264_.«a1», KzLaw.Acts.Z010000264_.«a2», KzLaw.Acts.Z010000264_.«a3», KzLaw.Acts.Z010000264_.«a4», KzLaw.Acts.Z010000264_.«a5», KzLaw.Acts.Z010000264_.«a6»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z010000264_
