# When one amount appears in two budget tables

[Compare the five annexes](docs/index.html#spending/2027/0) · [Follow regional flows](docs/index.html#transfers/2028) · [Lean proofs](KzLaw/TransferCases.lean)

## Why the 2027 total can look ₸140 billion too high

The plan for 2027 shows ₸442,999,963,000 of capital expenditure in Annex 2. Two separate tables give minimum funding for veterinary facilities and rural infrastructure. Adding the two minimums again produces ₸583,103,690,000.

Each minimum already appears as a component of capital expenditure. Compare the [first component](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2025/Z2500000238.md#L844) and [eighth component](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2025/Z2500000238.md#L995) with the totals and regional rows in [Annex 4](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2025/Z2500000238.md#L1062) and [Annex 5](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2025/Z2500000238.md#L1095).

| Year | Capital expenditure | Veterinary minimum | Rural minimum | Overstatement if added again |
| --- | ---: | ---: | ---: | ---: |
| 2026 | 36,382,500 | 36,382,500 | blank | 36,382,500 |
| 2027 | 442,999,963 | 29,818,000 | 110,285,727 | 140,103,727 |
| 2028 | 405,925,290 | blank | 121,314,304 | 121,314,304 |

The table uses **thousands of tenge**. All 126 comparisons agree across three years, 20 regional budgets and the total for each pair of tables. Lean distinguishes an empty cell from a printed zero. It sums the printed values only. The hypothetical three-year overstatement is **₸297,800,531,000**. The printed totals reconcile. This comparison supplies no evidence of excess spending or missing money.

The [2026–2028 transfer law in Russian](https://old.adilet.zan.kz/rus/docs/Z2500000238#z75) and [in Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2500000238#z69) ties all five annexes to local expenses in Article 3. The schedule is applied at whole-year granularity for the three columns in its term.

## Which budget pays?

Article 1 of each transfer act sets withdrawals from local budgets. Article 2 sets subventions from the national budget. The model preserves both directions. It checks regional sums, unique jurisdictions and whether the same budget appears on both sides in a year.

- The general transfer schedule for Mangystau changes from a subvention of ₸78,578,470,000 in 2027 to a withdrawal of ₸1,248,369,000 in 2028.
- Pavlodar is absent from both main lists in 2028. [Annex 1](docs/index.html#spending/2028/13) still includes ₸21,392,029,000 for Pavlodar. The absence leaves the main transfer amount unspecified here.
- In 2011–2014 the annual budgets print Kostanay and Kyzylorda in the reverse order from the transfer laws. Their amounts agree when matched by jurisdiction. The city of Almaty and the Almaty region also have distinct identifiers.

The [amount ledger](results/transfer_amounts.csv) includes 458 values per language in eight three-year laws for 2005–2028, and 415 values per language in the annual budgets through 2026. Both language editions of the two sets agree on the applicable figures. The 2027 and 2028 columns have no annual comparison in this dataset. These are appropriations in the captured editions. The comparison cannot establish actual transfers.

## What happens below a funding minimum?

The [Budget Code, Article 79(3)](https://old.adilet.zan.kz/rus/docs/K2500000171#z2054) and its [Kazakh version](https://old.adilet.zan.kz/kaz/docs/K2500000171#z2054) refer to the minimum after amendments and the consolidated annual payments plan at year-end. A positive difference is taken into account when determining transfers for the next three-year period.

For example, [select Pavlodar in 2027](docs/index.html#spending/2027/13). Assume the rural minimum applies. A plan of 4,000,000 against the printed 4,295,498 gives a difference of 295,498 in thousands of tenge. If an approved change lowers the minimum to 4,100,000, the difference falls to 100,000. The example requires the reader to confirm the scope and any change. It cannot validate a reallocation, decide a penalty or predict a subsequent award.

The [general rules](KzLaw/Kernel/Transfer.lean) also cover the budget level and decision instrument in Article 79(1–2) and the planning year in Article 80(1). The 2026 code example does not determine what rules applied in earlier years.

## Verification and limits

[Adilet](https://adilet.zan.kz) supplied the published texts. The [source ledger](results/transfer_sources.csv) lists 246 archive ranges and the [annex ledger](results/transfer_annexes.csv) records 853 paired rows. The parser checked 1,960 figures and 599 blanks in each language. It skips repeated printed column numbers, uses explicit regional names and allows two subsections with 16 regions. The Python comparison checks the bilingual cells by section, region and year. A section’s place in the table is an editorial alignment. The [generated Lean data](KzLaw/TransferData.lean) retains both languages for the main schedules and one shared set of annex values for the arithmetic.

The [2023–2025 law](https://adilet.zan.kz/rus/docs/Z2200000161) is present in the secondary archive only. That law has no new credit in the 313-act index. The six positions in each of the seven indexed acts and four Budget Code positions receive a partial manual model. The five unnumbered expense clauses share one article. Only numbered provisions enter the coverage denominator.

One [Kazakh paragraph on reallocations](https://old.adilet.zan.kz/kaz/docs/K2500000171#z2053) has a different order of jurisdictions in the archive and the retrieved text. The [parser](tools/transfers.py) accepts only that specific change. The relevant shortfall paragraph matched in both languages.

The normal [offline rebuild](tools/rebuild.sh) uses pinned sources and [hashes and numeric evidence](tools/transfer_evidence.json). To repeat the external check, save the Russian and Kazakh Adilet HTML for the eight identifiers in `ACTS`, the Budget Code and Act 239-VIII in a local folder as `{act}-rus.html` and `{act}-kaz.html`. The commands below check those pages against the pins, then compare the executable Lean results with independent calculations.

```sh
python3 tools/transfers.py "$law" "$lex" "$pages"
lake build KzLaw.TransferCases
python3 tools/check_transfers.py
```

The [independent tests](tools/check_transfers.py) cover 30,522 cases. The table extraction, language alignment, source status and legal interpretation remain outside the Lean proofs.
