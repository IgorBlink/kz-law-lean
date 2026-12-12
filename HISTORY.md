# Article dates and opening text

The [offline explorer](docs/index.html#ends) provides both source links for each dated exclusion. The [heading index](docs/index.html#openings) separates missing body text from opening sentences. The [historical example](docs/index.html#amnesty) illustrates how a single paragraph can depend on two dates.

## Nine end dates

A note may sit before its heading, after it or next to the retained body of an article. The older parser attached some notes to a neighbouring article and missed others because they used a dated phrase. It classified eight articles as active. In the Russian Cinematography Act the ninth article appears only as a note. The previous parser skipped that address entirely.

The [parser](tools/article_ends.py) now matches whole-article notices by act and article number. For this rule the Russian and Kazakh notes must agree on the printed date, and both captures must be strictly later. [Lean](KzLaw/ArticleEnds.lean) checks the dates and verifies that the resulting addresses exist and are excluded. The [evidence file](results/article_ends.csv) contains the source paths, line numbers and SHA-256 hashes of the notices. A disagreement, unavailable counterpart or capture on the printed date leaves this rule inconclusive.

| Act | Article | Printed end date |
| --- | --- | --- |
| Entrepreneurial Code | 173 and 197 | 2017-01-01 |
| Entrepreneurial Code | 272-4 | 2022-07-01 |
| Local government and self-government | 32-1 | 2025-01-01 |
| Agricultural and rural development | 16-1 | 2020-12-31 |
| State property | 22-1 and 116-1 | 2023-12-31 |
| Cinematography | 15 | 2025-12-31 |
| Industrial policy | 51 | 2026-01-01 |

For example, the end note in the [Russian Entrepreneurial Code](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/kodeksy/K1500000375.md#L5979-L5985) comes before Article 197. The [Kazakh note](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/kodekster/K1500000375.md#L6001) gives the same date. All five historical numbered positions are retained. Excluding them removes one fragment, one dependency, one conditional rule and two previously unmodelled positions from the active totals. The list of 75 citation flags is unchanged.

## What the parser stores as a heading

The [opening index](results/heading_sources.csv) covers 280 source lines. Of these, 274 are openings in eight acts where article wording can be printed directly next to the number. Another six require special handling. The source line is still kept in the heading field, so this supplementary pass preserves existing body line references.

| Recorded form | Lines | What the reader should check |
| --- | ---: | --- |
| Sentence without a separate body | 118 | An entire rule can appear here |
| Opening followed by body text | 156 | Read the opening together with the remaining clauses |
| Future date | 4 | A note gives January 1, 2027 for Articles 15-28, 15-31, 15-32 and 15-33 of act Z030000474_ |
| Note names another article | 2 | The nearby numbers are 15 and 145 in one act and 119-2 and 98-1 in another |

The second archive contains one exact occurrence for 273 openings, multiple occurrences for two and no exact occurrence for five. The search compares text within the same act after normalising markup escapes. Its results do not establish that two whole articles or editions are equivalent. The [source proofs](KzLaw/Headings.lean) check locations, flags and counts. Text extraction is checked separately in Python. Neither a future notice nor a note about a different article is used as evidence that an article expired.

## Historical example from Act 113 of 2006

Consider a hypothetical 18-month custodial term for an offence of minor or medium gravity. Assume the person falls outside the listed Article 1 groups, has no applicable exclusion, does not object and is reviewed during the execution period. Assume Articles 1–5 are the only routes under discussion.

| Months served at entry into force | Months served at review | Months remaining | Selected test |
| ---: | ---: | ---: | --- |
| 5 | 6 | 12 | Neither Article 2 nor Article 5 |
| 5 | 7 | 11 | Article 5 |
| 6 | 7 | 11 | Article 2 |

The [opening clauses](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2006/Z060000113_.md#L22-L40) compare a served fraction or remaining term. [Article 12](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2006/Z060000113_.md#L96-L102) fixes the fraction at entry into force. Article 5 measures a residual term of less than one year during implementation. The [Kazakh source](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2006/Z060000113_.md#L22-L38) is linked alongside the Russian text in the explorer.

The [Lean model](KzLaw/Amnesty.lean) takes exact whole months. It models selected groups, required evidence, objections, an uncovered offence in an aggregate, and unexecuted additional sentences. The caller supplies the legal classifications, the time window, and the other scope and exclusion checks. The [independent checker](tools/check_amnesty.py) uses exact fractions. It verifies 32 combinations of group predicates and 161,280 scenarios, including 80,256 invalid input combinations. The model is historical and incomplete. It cannot determine any person's legal entitlement.

## Reproduce

Run the [full rebuild](README.md#reproduce). The [tests](tools/test_history.py) include invalid dates, neighbouring articles, ambiguous proof inputs, archived source fingerprints and the threshold examples. The generator resolves references to teacher pay and treaty conditions by act, physical line and operation. Lean independently checks the resulting rows against the expected legal addresses. This preserves proof identities when an earlier row drops out.
