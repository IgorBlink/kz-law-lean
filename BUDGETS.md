# Checking Kazakhstan’s national budgets

Open the [budget comparison](docs/index.html#budgets) locally. The 30 budget acts start in 1994, 1997 and 1999 through 2026. Some acts include future planning years. A plan for 2012 in a 2011 act can differ from a later plan that covers the same year.

## The ₸400 billion line

Look at Annex 2 of the 2011–2013 budget. The archived [Russian line](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2010/Z1000000357.md#L1264) and [Kazakh line](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2010/Z1000000357.md#L1282) use thousands of tenge.

| Check | Thousands of tenge |
| --- | ---: |
| Russian ministry row | 49,165,673 |
| Kazakh ministry row | 449,165,673 |
| Sum of nine programmes in either version | 49,165,673 |
| Group total less two siblings | 261,689,044 − 208,485,545 − 4,037,826 = 49,165,673 |

The [Lean proof](KzLaw/BudgetCases.lean) checks both equations and the unique value that balances them. The two snapshots were captured on different dates. This evidence cannot establish which version applied or how funds were used. Check the original [Russian](https://adilet.zan.kz/rus/docs/Z1000000357) and [Kazakh](https://adilet.zan.kz/kaz/docs/Z1000000357) publications and the relevant amendments.

## Other checks

The [detailed tables](results/budget_lines.csv) contain 46,879 rows. [34,182 checks](results/budget_checks.csv) cover language pairs, totals and other equations. The viewer lists 42 differences between detailed rows plus two top-level differences. The latter concern 1999 revenue and the units of the 2006 operating balance. It also lists 72 subtotal flags and 50 places where a check was skipped. A subtotal flag can share an underlying cause with a language difference.

For the proof definitions see [Budget.lean](KzLaw/Kernel/Budget.lean) and [Subtotals.lean](KzLaw/Kernel/Subtotals.lean). For the full table walkthrough in the source language see the [original notes](BUDGETS.ru.md).
