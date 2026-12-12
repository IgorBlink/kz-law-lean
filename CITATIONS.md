# What happened to the 75 flagged citations?

Open the [citation review](docs/index.html#refs) in a local checkout. The [original flags](results/review_en.csv) describe the captured text. A [separate review](results/citation_review.csv) keeps their numbers and gives each one a finding. A flag alone cannot establish that a law is contradictory.

| Review finding | Flags | What the next check involves |
| --- | ---: | --- |
| One alternative level | 31 | The final number appears once as a live subitem. Check whether the text omits or changes a level. |
| Inactive target | 31 | Check the edition, date and any reference to an earlier period. |
| Changed by amendment | 4 | Replay the replacement in Act 291-VIII and check its effective date. |
| Two possible parents in Article 42 | 2 | The meeting agenda and the minutes contain the same two numbers. |
| Other missing unit | 4 | Review tables, unnumbered parts and historical text. |
| Article absent | 2 | Confirm the intended act and edition. |
| Numbering gap | 1 | Inspect the sequence in Tax Code Article 705. |

[Lean](KzLaw/CitationReview.lean) checks the identity, evidence class and complete list of live two-level alternatives for all 75 records against the generated fault objects. The [search](KzLaw/Kernel/Citation.lean) stays in the target article and counts occurrences, including duplicates. Top-level numbers, table cells and unnumbered parts fall outside this search. Inactive targets retain their original status. The notes and substantive interpretations need human review.

## Four flags, one published change

The [May 12, 2026 snapshot](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2025/Z2500000245.md#L1517) of the Prevention of Offences Act points to paragraph 9 of Article 59 in three passages of Article 66(5). The first points to the whole paragraph, which exists. The other two point to items 2, 3, 5 and 1. Those items are missing there. Both paragraphs 2 and 8 contain all four numbers.

[Article 1(18) of Act 291-VIII](https://old.adilet.zan.kz/rus/docs/Z2600000291#z276) expressly replaces 9 with 8 in the three passages. [Article 2](https://old.adilet.zan.kz/rus/docs/Z2600000291#z281) gives this edit a special commencement date. The [two newspaper publications](https://old.adilet.zan.kz/rus/docs/Z2600000291/info) were on May 20, 2026, 42 days before the general July 1 start.

[Compare the dates](docs/index.html#revision). Applying the two replacement instructions to the three Russian passages reproduces the second archive and the [consolidated Russian text](https://old.adilet.zan.kz/rus/docs/Z2500000245#z750). The [Kazakh text](https://old.adilet.zan.kz/kaz/docs/Z2500000245#z750) has the same new reference numbers. The [change record](results/citation_edits.csv) leaves the earlier Kazakh passages blank because the pinned source lacks them.

The [five grounds in paragraph 8](https://old.adilet.zan.kz/rus/docs/Z2500000245#z655) are separate inputs to the model. Item 4 belongs to the general reference. The two more specific sentences cover items 2, 3 and 5, then item 1. Lean proves exactly when the general test passes and neither specific group matches. The result has no implication about procedures supplied elsewhere.

## Which owners count?

[Article 42(9) of the Housing Act](https://old.adilet.zan.kz/rus/docs/Z970000094_#z1931) names items 9 and 11 of paragraph 6. The same reference occurs in [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z970000094_#z1924) and in Act 207-VIII in [Russian](https://old.adilet.zan.kz/rus/docs/Z2500000207#z306) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2500000207#z303).

| Paragraph | Item 9 | Item 11 |
| --- | --- | --- |
| [5 · Agenda](https://old.adilet.zan.kz/rus/docs/Z970000094_#z1914) | Parking and storage maintenance contributions | Targeted parking and storage contributions |
| [6 · Notice](https://old.adilet.zan.kz/rus/docs/Z970000094_#z1928) | Absent | Absent |
| [14 · Minutes](https://old.adilet.zan.kz/rus/docs/Z970000094_#z1945) | Results of the vote | Annex to the minutes |

Paragraph 5 matches the subject. The [calculator](docs/index.html#housing) keeps that interpretation optional. The [proof](KzLaw/CitationCases.lean) returns no result for the parking question under the literal reference.

With ten apartment and non-residential owners, six voting and four in favour, the participation test passes. An ordinary item passes by four votes out of six. Item 7 fails by four votes out of ten. For item 9, compare the same paragraph 8 calculation with a separate parking and storage group of seven owners, five voting and four in favour. That count passes under the paragraph 5 hypothesis. These figures assume one vote per owner and everyone present voting. The two counts do not decide how the groups interact or establish a valid meeting.

The model also tests owner initiation, the special signature minimum, the five-day notice offset and a separate contribution for one entrance. It does not allocate ownership shares or decide the legal treatment of an earlier notice, a missing signature or a disputed vote.

## Reproduce

Run the [full build](README.md#reproduce). The [independent comparison](tools/check_citations.py) checks 70,576 cases, including invalid dates, impossible voting totals and every combination of seven factual inputs. The [source ledger](results/housing_sources.csv) compares 71 blocks of Article 42 in each language against the amendment. Four phrases about the digital system change in each language. The two disputed numbers remain unchanged.

The [source check](tools/citation_sources.py) runs offline using the two pinned repositories and [recorded digests](tools/citation_evidence.json). To repeat the additional comparison with Adilet, save the Russian and Kazakh HTML for Z970000094_, Z2500000207, Z2500000245 and Z2600000291 from `https://old.adilet.zan.kz/{language}/docs/{act}` as `{act}-{language}.html` using rus and kaz. Save the Russian publication record for Z2600000291 as `info.html`. Run `python3 tools/citation_sources.py "$LAW" "$LEX" "$PAGES"`. This rechecks 320 text blocks and the publication record. The raw pages remain outside the project.
