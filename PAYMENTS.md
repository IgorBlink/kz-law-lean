# Where does the next tenge go?

Use the [payment calculator](docs/index.html#priority/newBank) and [repeal lookup](docs/index.html#bank) from a local checkout. These comparisons assume established balances in whole tenge. The calculation cannot establish what a lender may charge, which edition applies to a specific dispute or what a particular person owes.

## One payment, two orders

The [former Banking Act, Article 34(7-1)](https://old.adilet.zan.kz/rus/docs/Z950002444_#z867) has two consecutive lists with the same item numbers. After ninety consecutive calendar days of delay, the second list moves the penalty behind current principal and interest. [Article 58(20) of the 2026 Act](https://old.adilet.zan.kz/rus/docs/Z2600000258#z1325) lists the penalty third. These are separate schedules. A late payment alone cannot select a legal regime.

| Assumed category | Owed | 2026 order, paid | Former order after 90 days, paid |
| --- | ---: | ---: | ---: |
| Overdue principal | ₸30,000 | ₸30,000 | ₸30,000 |
| Overdue interest | ₸10,000 | ₸10,000 | ₸10,000 |
| Existing penalty | ₸8,000 | ₸8,000 | ₸0 |
| Current principal | ₸20,000 | ₸2,000 | ₸10,000 |
| Current interest | ₸5,000 | ₸0 | ₸0 |
| Total | ₸73,000 | ₸50,000 | ₸50,000 |

The penalty allocation differs precisely when the payment is greater than ₸40,000 and less than ₸73,000. The example sets both types of fees and recovery costs to zero. The older lists use different descriptions for fees, so the calculator keeps them separate.

The [general proof](KzLaw/Kernel/Priority.lean) handles arbitrary non-negative integer amounts. Let **A** be common arrears, **P** the existing penalty and **C** the sum of current principal and interest. The penalty receives more when paid earlier exactly if P and C are both positive and the payment is strictly between A and A + P + C. The increase equals the reduction in payment toward the current instalment. Every initial segment receives the smaller of the payment and the total owed in that segment. Each allocation is bounded by the corresponding claim. Any excess stays unallocated.

[Article 58(18–19)](https://old.adilet.zan.kz/rus/docs/Z2600000258#z1320) and [Article 60(3)](https://old.adilet.zan.kz/rus/docs/Z2600000258#z1357) address separate limits. For a supplied overdue amount of ₸100,000, the daily rate calculation alone yields ₸500 for day 90 and ₸30 for day 91. The model keeps the annual limit separate. It also distinguishes restrictions on demanding specified charges accrued after 90 consecutive days for an individual non-business loan or 180 for the mortgage case. These tests do not establish collectability or erase earlier balances. [Lean examples](KzLaw/PriorityCases.lean) retain exact fractions without prescribing rounding.

## When did the law change?

Both newspapers list [January 17, 2026](https://old.adilet.zan.kz/rus/docs/Z2600000258/info) as publication day. Under [Article 135(1)](https://old.adilet.zan.kz/rus/docs/Z2600000258#z2919), 60 calendar days from January 18 through March 18 give a general start of March 19. Article 58(20) is outside the four enumerated exceptions to that date.

[Article 135(6)](https://old.adilet.zan.kz/rus/docs/Z2600000258#z2961) sets the general and delayed repeals. The [Kazakh wording](https://old.adilet.zan.kz/kaz/docs/Z2600000258#z3022) lists the same three groups. The [lookup table](results/bank_repeal.csv) is separate from structural coverage, which preserves the original archived positions for earlier legal relations.

| Former Banking Act | Articles | Numbered positions |
| --- | ---: | ---: |
| March 19, 2026 | 110 | 1,329 |
| July 1, 2026 | 21 | 204 |
| January 1, 2027 | 4 | 86 |
| Several dates | 4 | 2 |
| Already marked excluded | 11 | 65 |
| Total | 150 | 1,686 |

Article numbers and positions are separate counts. Articles 16, 16-3, 17 and 50 have mixed dates. In Article 50 the lookup assigns March 19 to 4/1, July 1 to 4/6 in the second part of paragraph 4, and January 1 to 7-2. The single label on the parent cannot answer this question. The model preserves pre-existing exclusion markers without deciding their original effective dates.

[Article 135(5), items 1 and 2](https://old.adilet.zan.kz/rus/docs/Z2600000258#z2949) distinguish earlier agreements from later legal relations arising under them. For an agreement signed on February 10, the comparison points to earlier rules for a relationship arising on March 18 and to the new law for one arising March 20. For a relationship arising on March 19 under that older agreement, the date-only model returns unknown. The general comparison does not resolve specific overrides, including the further items in paragraph 5. A payment date is insufficient to determine the date a relationship arose.

## Other schedules and evidence

The [former mortgage list](https://old.adilet.zan.kz/rus/docs/Z950002444_#z969) is separate. The [Microfinance Act](https://old.adilet.zan.kz/rus/docs/Z1200000056#z242) excludes pawnshop contracts from the tested schedule. The [Tax Code](https://old.adilet.zan.kz/rus/docs/K2500000214#z1011) lists tax shortfall, late charges and fines. The [Customs Code](https://old.adilet.zan.kz/rus/docs/K1700000123#z2107) groups duties, taxes and interest before late charges. The calculator leaves the order within each group open.

[Lean](KzLaw/PriorityData.lean) checks 40 category assignments against the supplied schedules, the source positions and all 150 article records. [Source rows](results/priority_sources.csv) carry line numbers, occurrence indices and hashes. The interpretation of terms and the mapping from prose to premises are human inputs. All 65 Russian passages matched the second archive and the saved Adilet pages after normalization. The former law has the same 150 article numbers in both official languages, with 76 and 76-1 in opposite order. Article 47-2 in Kazakh has an extra space before the suffix. The source check matches headings by number.

Run the [full build](README.md#reproduce) to reproduce the ledger offline. The [independent comparison](tools/check_priority.py) uses cumulative totals and civil dates for 43,538 cases. To recheck the additional Adilet evidence, save both language pages for Z950002444_, Z2600000258, Z1200000056, K1700000123 and K2500000214 from `https://old.adilet.zan.kz/{language}/docs/{act}` as `{act}-{language}.html` with rus and kaz. Save the publication record of Z2600000258 in Russian as `info.html`. Run `python3 tools/priority_sources.py "$LAW" "$LEX" "$PAGES"`. This checks 440 blocks and the publication record against the [digests](tools/priority_evidence.json). Raw pages are outside the repository.
