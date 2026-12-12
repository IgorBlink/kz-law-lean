# Kazakhstan’s monthly calculation index

Open the English viewer at [vehicle fees](docs/index.html#plates), [annual schedules](docs/index.html#indices/2022), [residence years](docs/index.html#zones) or [all expressions](docs/index.html#mcis). The monthly calculation index (MCI) is a unit. A legal amount in tenge depends on the index value, the multiplier and the applicable rule.

## Which numbers cost more?

[Tax Code Article 667(3)(7)](https://old.adilet.zan.kz/rus/docs/K2500000214#z10790) gives four pairs of car number lists and then repeats the exclusions for the remaining combinations. The [Kazakh version](https://old.adilet.zan.kz/kaz/docs/K2500000214#z10789) gives the same lists and rates. The [fee ledger](results/plate_fees.csv) preserves three printed digits. The [government service](https://www.gov.kz/services/5126?lang=ru) also lists the prices.

| Group | Numbers | Mixed letters, MCI | Identical letters, MCI |
| --- | ---: | ---: | ---: |
| 010 through 090 in steps of ten, 077 and 707 | 11 | 57 | 114 |
| Round hundreds and triples except 777 | 17 | 137 | 194 |
| 001 through 009 and 777 | 10 | 228 | 285 |
| Remaining three-digit palindromes starting above zero | 80 | 15 | 72 |

The [Lean proofs](KzLaw/MciCases.lean) check the four groups against all eight printed lists and compare their union to both exclusion lists. Every one of these 118 numbers costs 57 MCI more with identical letters. At [₸4,325 per MCI](https://www.gov.kz/org/kgd-ulytau/documents/details/939202?lang=ru) in 2026 that adds ₸246,525. For 777 the two fees are ₸986,100 and ₸1,232,625. For 787 they are ₸64,875 and ₸311,400.

For the other 881 numbers from 001 to 999 the model distinguishes identical letters, requested combinations and ordinary issue. It handles one and two duplicate plates separately. It leaves number availability, letter restrictions, exemptions, other vehicle types and registration costs outside the examples. The input range describes the calculation only.

## Which monthly index applies?

The [annual budget ledger](results/mci_rates.csv) has 22 January values from 2005 through 2026 and three midyear changes per language. The [source lines](results/mci_sources.csv) include the effective date for each schedule. The dates are those in the consolidated budgets. They do not reconstruct what was known before an amendment was published.

| Change | General before | General after | Social before | Social after |
| --- | ---: | ---: | ---: | ---: |
| [July 2009](https://old.adilet.zan.kz/rus/docs/Z080000096_) | 1,273 | 1,296 | 1,273 | 1,296 |
| [April 2020](https://old.adilet.zan.kz/rus/docs/Z1900000276) | 2,651 | 2,778 | 2,651 | 2,778 |
| [April 2022](https://old.adilet.zan.kz/rus/docs/Z2100000077) | 3,063 | 3,063 | 3,063 | 3,180 |

Within these schedules the two columns differ only in April through December 2022. The [State Revenue Committee](https://www.gov.kz/org/kgd/press/news/details/372579?lang=ru) explains why. Applying the social rate to a 100 MCI general payment would increase the calculation by ₸11,700.

Callers specify a month and purpose. If a provision uses January 1, select January. A rate comparison for another year says nothing about whether the surrounding law applied then.

## A date written into the rule

[Article 12 of the Semipalatinsk social protection law](https://old.adilet.zan.kz/rus/docs/Z920003600_) refers to the MCI on the date of issue of one-time compensation. The example counts complete residence years in a single qualifying zone. For 1965 and 1966 in the first zone the two rates add to 6.28 MCI. With an illustrative issue-day index of ₸4,325 this gives ₸27,161. The fifth zone has a single rate across the period. Lean proves that the two inclusive bands together count exactly the years in 1949–1990 for any endpoints.

Article 13 uses current residence for additional pay and annual paid leave. The separate pension supplement in the first two zones requires retirement before 1998. The [bilingual table](results/zone_rates.csv) uses hundredths of an MCI for financial rows and days for leave. Eligibility, residence records, partial years, priority, other benefits and payment rounding require separate review.

## What the checks cover

The [extractor](tools/mci.py) records 3,286 mentions in the Russian article stream. It interprets 3,128 expressions in 90 acts, including 287 comparisons. The remaining 2,841 expressions only supply an amount. A range may yield just one printed endpoint. The [review ledger](results/mci_review.csv) keeps 154 unresolved mentions and four occurrences with repeated addresses. The index excludes these from new coverage.

The [expression ledger](results/mci.csv) retains the original phrase, source line, zero-based span, hash, marker and Lean entry. The [kernel](KzLaw/Kernel/Mci.lean) multiplies exact fractions and tests whole-tenge amounts without rounding. Each generated batch checks that the source location exists in the parsed snapshot and that the numerical rule list matches the entries. A successful proof does not verify the translation of natural language into an operator, the choice of year or the legal status of the snapshot.

There are 2,509 distinct numbered positions with at least one parsed expression. Most already had other partial models. This pass adds 249 first automated fragments and nine manually interpreted positions, counting only the first label per position.

## Reproduce the comparison

Run the [full rebuild](tools/rebuild.sh) with the two pinned source repositories. For a checkout with Lean installed, these smaller checks use the committed tables.

```sh
lake build KzLaw.MciCases
python3 tools/check_mci.py
python3 -m unittest discover -s tools -p test_mci.py
```

The [independent calculator](tools/check_mci.py) compares 30,800 exported Lean results with rational arithmetic, lookup in the Kazakh lists and one-year-at-a-time sums. The reviewed cases have 174 [pinned archive lines](tools/mci_evidence.json) in both languages. During preparation 102 of them were matched to Adilet pages for the Tax Code, the social protection law and the 2009, 2020, 2022 and 2026 budgets. The other years use the two language archives.

To recheck those page matches, place the 12 local HTML pages in a directory using names such as `K2500000214-rus.html` and `K2500000214-kaz.html`, then run `python3 tools/mci_sources.py "$LAW" "$PAGES"`. Without the page directory the rebuild checks local archive lines against the pins. The downloaded pages stay outside this project.
