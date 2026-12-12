# Which item 7 disappeared?

[Try both editions in the English viewer](docs/index.html#editions) · [See the grouped references](results/series.csv) · [Inspect the Lean proofs](KzLaw/EditionCases.lean)

## One number, two documents

In [Article 9-5 of the financial market law](https://old.adilet.zan.kz/rus/docs/Z030000474_#z3023), the archived paragraph 8, item 7 concerned a copy of a document confirming payment. Paragraph 10, item 7 concerns authority to file. A reference to “7” only makes sense with the paragraph that contains it.

The [archived paragraph 13](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2003/Z030000474_.md#L950) referenced both items. [Act 352 in Russian](https://old.adilet.zan.kz/rus/docs/Z2600000352#z177) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2600000352#z180) removed item 8/7 and changed the three references below. The slash separates a paragraph from an item.

| Citing clause | References before the edits | References after the edits |
| --- | --- | --- |
| 9(2) | 8/3, 8/4, 8/5, 8/6, 8/7 | 8/3, 8/4, 8/5, 8/6 |
| 10(4) | 8/1, 8/3, 8/4, 8/7 | 8/1, 8/3, 8/4 |
| 13 | 8/4, 8/7, 10/1, 10/2, 10/6, 10/7, 11/3, 11/4 | 8/4, 10/1, 10/2, 10/6, 10/7, 11/3, 11/4 |

The proof `delta` covers every possible assignment of evidence to paths. For the selected references the original set is complete exactly when the amended set is complete and 8/7 is available. Whether an item applies to an individual filing is a separate question.

### Dates

The [publication record](https://old.adilet.zan.kz/rus/docs/Z2600000352/info) lists two newspapers on 21 August 2026, then the electronic bank on 25 August. The [commencement provision](https://old.adilet.zan.kz/rus/docs/Z2600000352#z756) gives lines 15 through 17 of Article 1(14)(4) an immediate start. Those lines address paragraph 19. The document changes occupy lines 10 through 14, counting the lead as line 1. Sixty full days after 21 August end on 20 October. The calculated start is 21 October.

The date selector isolates this amendment for 9 September through 31 December 2026. The lower bound is the archive date. The upper bound limits the example to 2026. The comparison leaves later changes, transitional facts and the rest of the filing requirements open.

### A reason for caution

The [Russian](https://old.adilet.zan.kz/rus/docs/Z030000474_#z3034) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z030000474_#z2667) renderings retain exception language after the exclusion marker. Act 352 also changes the wording of the gateway exception. The model records that text and never infers a new document requirement from it. The old copy test handles the two specified exceptions under paragraph 8. Removing a requirement to supply a copy leaves the underlying fee question open.

## Why the parser missed six targets

The words “of this article” appear only after the last group in paragraph 13. The base citation table recognized the two targets under paragraph 11. The [supplement](tools/series.py) pairs each group of items with its own paragraph. It adds the other six for this clause and 35 more across the archive. It scans the Russian text of all 313 structured acts for this particular form. It skips quoted phrases and does not expand ranges or infer how a conjunction applies.

Across 16 matches in nine acts, [Lean checks](KzLaw/Series.lean) all 71 target positions and their sources against the original archive. The [base table](results/edges.csv) already included 30. Neither table alone establishes legal effect. The 41 additional links are structural checks and do not count as new semantic models.

## Which lists changed?

The [edition ledger](results/edition_groups.csv) compares the 28 restored lists. The normalized Russian text matches in 21. Another two show seven exclusion notices in editorial spans outside paragraph elements. Those notices are present in both languages. Four other lists have different Russian wording and one paragraph has been replaced. The remaining 27 lists have matching item numbers across the two Adilet languages. Their meanings may differ.

In the [Insurance Payments Guarantee Fund Act](https://old.adilet.zan.kz/rus/docs/Z030000423_#z1794), the compared Article 4-1 ends at paragraph 2 and refers to Article 9-4 of the financial market law. The older [paragraph 4](docs/index.html#bound/2483) remains available for archive tests. The [Kazakh text](https://old.adilet.zan.kz/kaz/docs/Z030000423_#z450) and Russian text retain a training threshold in paragraph 1. At least one member of the executive body needs evidence of attending at least half the courses in the specified programme. Two members each attending three of ten courses cannot combine their counts. The model assumes a complete, nonempty roster and equally counted courses in one programme.

## Verification

The [rebuild](tools/rebuild.sh) uses local pinned repositories. The [evidence checker](tools/editions.py) rechecks the archive text against [saved hashes](tools/edition_evidence.json). Rechecking Adilet requires local HTML captures for both languages of the twelve acts in the ledger, plus Act 352 and its publication records. Use file names such as `Z030000474_-rus.html`, `Z2600000352-kaz.html` and `Z2600000352-kaz-info.html`. Pages are excluded from the repository. The [source register](results/edition_sources.csv) contains 112 checks.

```sh
lake build KzLaw.EditionCases
python3 tools/series.py "$LAW"
python3 tools/editions.py "$LAW" "$PAGES"
python3 tools/check_editions.py
python3 -m unittest discover -s tools -p test_editions.py
```

The [independent checker](tools/check_editions.py) compares 14,393 results including all 304 subsets of the three reference sets, 4,158 route and date combinations, 19 amendment line inputs, 18 combinations of exception evidence and 9,894 course examples. The text matching, choice of legal scope and factual inputs remain outside these proofs.
