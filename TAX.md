# What changes between the two Tax Code texts?

Open [Tax tables](docs/index.html#tax) locally for three interactive examples. Each calculation depends on the assumptions below. The [Lean proofs](KzLaw/Tax.lean) establish properties of those calculations. They cannot establish legislative intent, a controlling version or an amount due.

## Two different excise rates in Article 537

Paragraph 6, subparagraph 1 lists the following amounts in tenge. Compare the [Russian text](https://old.adilet.zan.kz/rus/docs/K2500000214#z9155) and [Kazakh text](https://old.adilet.zan.kz/kaz/docs/K2500000214#z9157) with the pinned [Russian](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/kodeksy/K2500000214.md#L18579-L18581) and [Kazakh](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/kodekster/K2500000214.md#L18567-L18569) rows.

| Printed row | Unit | Russian | Kazakh | Difference for 100 units |
| --- | --- | ---: | ---: | --- |
| 8 | Litre of pure alcohol equivalent | 2,805 | 2,850 | Kazakh amount is ₸4,500 higher |
| 10 | Litre of qualifying bulk wine | 187 | 180 | Russian amount is ₸700 higher |

Row 8 excludes wine, bulk wine, beer and beer drinks. Row 10 excludes bulk wine sold or used to produce ethyl alcohol or alcoholic products. Row 9 covers wine separately. Lean proves the differences for any positive whole number of the stated units.

The Kostanay revenue department gives 2,805 and 187 in both its [Kazakh notice](https://www.gov.kz/org/kgd-kostanay/press/news/details/1213829?lang=kk) and [Russian notice](https://www.gov.kz/org/kgd-kostanay/press/news/details/1213829?lang=ru). This is additional evidence about the figures. Anyone determining liability needs the applicable edition, facts and authoritative interpretation.

## The last two oil bands in Article 778

The [2027 Russian table](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/kodeksy/K2500000214.md#L26621-L26635) labels rows 9 and 10 as up to and above 10 million tonnes. The [Kazakh table](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/kodekster/K2500000214.md#L26604-L26632) uses the same upper limit twice. See [Adilet in Russian](https://old.adilet.zan.kz/rus/docs/K2500000214#z12613) and [Adilet in Kazakh](https://old.adilet.zan.kz/kaz/docs/K2500000214#z12613).

Assume the first matching band with an inclusive upper limit. The caller supplies annual tonnage for the contract and a listed US dollar price per barrel.

| Annual tonnes | 2026 both texts | 2027 at $190, Russian | 2027 at $190, Kazakh |
| ---: | ---: | ---: | ---: |
| 10,000,000 | 15% | 64% | 64% |
| 10,000,001 | 18% | 67% | No matching band |

In both languages the 2026 table has an explicit final band above 10 million. All 190 percentages in the 2027 grid match across languages. In every row the $200 column is one percentage point lower than $190. These are the only decreases among 180 horizontal comparisons. All 171 steps to a higher volume row increase. A decrease by itself does not establish an error.

The calculator reads printed rates only. It leaves unlisted prices unresolved and omits production revisions, domestic coefficients and the special treatment of fields under paragraph 2.

## A valid address with a surprising subject

The seventh row of [Article 808 in Russian](https://old.adilet.zan.kz/rus/docs/K2500000214#z12887) and [in Kazakh](https://old.adilet.zan.kz/kaz/docs/K2500000214#z12890) refers to [Article 761(2)(2)](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/kodeksy/K2500000214.md#L26225-L26231). This address exists. It deals with valuing raw gas in the signature bonus provisions. A check for missing references alone will pass.

For comparison, the model explicitly applies [Article 807(2)(2)](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/kodeksy/K2500000214.md#L27243-L27273), which specifies the seventh allocation as net income above 70% of deductions. The printed reference stays intact. The model takes nonnegative net income and deductions as inputs. At exactly 25% the first-level prose gives strict alternatives. Assigning all income to the first level there preserves total income and yields zero tax under Article 800.

With 80 units of income and 100 of deductions, the seven levels receive 25, 5, 10, 10, 10, 10 and 10. The first level is exempt. Applying 10%, 20%, 30%, 40%, 50% and 60% to the rest yields **20.5 units**. Lean proves conservation, monotonicity in income, and zero tax exactly at or below the threshold for this reading. The exact numerator is measured in ten-thousandths. There is no intermediate rounding.

## Reproduction and limits

The pinned snapshots were captured on September 10, 2026 in Russian and August 27, 2026 in Kazakh. They answer a historical comparison question. They do not establish that both texts took effect together or that no later correction exists.

The [row register](results/tax_table_rows.csv) aligns all 1,034 pipe rows and 389 HTML rows in the Russian Tax Code against 1,034 pipe rows and 401 HTML rows in Kazakh. It includes headings, separators and a signature block. Article 778 splits the Kazakh price grid into two panels. We join the twelve pairs by printed order and preserve both source lines. Article 781 adds 38 empty trailing cells, which the parser checks before removing. The [extractor](tools/tax_tables.py) also checks both excise rows, the oil bands and the seventh reference against the second Russian archive.

| Comparison across 5,137 cells in 30 articles | Rows |
| --- | ---: |
| Identical numeric strings in cell order | 1,264 |
| Same numeric strings reordered inside at least one cell | 33 |
| Different numeric strings | 2 |
| No digits | 124 |

The extractor removes spaces grouping thousands and retains decimal punctuation, repeated numbers and cell boundaries. It sorts numeric strings inside each cell. [Lean checks the resulting signatures](KzLaw/TaxRows.lean). The parser and the correspondence between numbers and meanings require separate review. Word order, comparisons, signs, currency and units can change a result even where digits agree. Only the nine selected positions have been given manual models in this step, including two article bodies outside the numbered denominator.

Run the [full rebuild](README.md#reproduce) with both pinned source repositories. To replay the comparison against the particular Adilet HTML captures, optionally supply a directory with the following files. Updated HTML or page layout can require a new review. The captures are kept outside the repository.

| File | SHA-256 |
| --- | --- |
| tax-214-rus.html | `991faed365d5d36d901c92bc3d38311207c6f34f9fab099bb89afe2f2c657154` |
| tax-214-kaz.html | `a163cbf77a1284ec5b931f8960d0c89a0b7d8f8c6eddee68da563408188d1ea2` |

```sh
python3 tools/tax_tables.py "$LAW" "$LEX" "$CAPTURES"
lake build KzLaw.Tax
python3 tools/tax_cases.py
```

The [independent checker](tools/tax_cases.py) compares 18,977 Lean outputs with exact Python calculations. It uses a separate transcription for oil rates and successive subtraction of exact fractions for the seven income bands.
