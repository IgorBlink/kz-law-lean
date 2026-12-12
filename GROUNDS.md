# A ₸200 difference in the bankruptcy threshold

Compare [Article 5 of the personal bankruptcy law](https://adilet.zan.kz/rus/docs/Z2200000178) with [Article 7 of the 2026 budget](https://adilet.zan.kz/rus/docs/Z2500000239). In the ordinary scenario the amount ceiling is 1,600 monthly calculation indices. The 2026 index is ₸4,325, giving ₸6,920,000. The [Almaty department](https://www.gov.kz/org/kgd-almaty/press/news/details/1310916?lang=ru) gives that amount. A [Revenue Committee guidance note](https://www.gov.kz/org/kgd/press/article/details/236736?lang=ru) instead gives ₸6,920,200.

Try ₸6,920,001 in the [local comparison](docs/index.html#debt). It is one tenge above the statutory amount and still inside the guidance figure. For any whole-tenge amount, [the theorem `divergence`](KzLaw/PersonalInsolvency.lean) characterises the entire range of disagreement, from ₸6,920,001 through ₸6,920,200 inclusive.

This comparison tests one amount condition. Eligibility depends on the applicable edition, applicant status, history, creditors, exceptions and other facts. A guidance note and a statute have different roles. The [original working notes](GROUNDS.ru.md) include the source-by-source review.
