# Eight days in February

[Try the two dates](docs/index.html#vatAgreement) · [Compare the record](docs/index.html#treaty/1067) · [Browse 1,164 instruments](docs/index.html#treaties)

Which day in February 1997 does Kazakhstan’s ratification law give for the VAT agreement with Kyrgyzstan? It depends on which passage you read.

| Passage | Russian | Kazakh |
| --- | --- | --- |
| Ratification instruction | [10 February](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/1998/Z980000271_.md#L21) | [18 February](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/1998/Z980000271_.md#L20) |
| Execution line of the attached agreement | [18 February](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/1998/Z980000271_.md#L85) | [18 February](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/1998/Z980000271_.md#L68) |

The four passages also match the [Russian Adilet page](https://old.adilet.zan.kz/rus/docs/Z980000271_) and the [Kazakh Adilet page](https://old.adilet.zan.kz/kaz/docs/Z980000271_). Both execution lines use the later date. The Russian instruction is the outlier. These dates describe the agreement. The ratifying law itself dates from July 1998.

## Why the difference could matter

Article 5(2) ties provisional application to signature. For a test on 14 February, assuming signature on the 10th puts the test after the threshold. Assuming the 18th puts it before. [Lean proves](KzLaw/TreatyCases.lean) the outcomes differ exactly from 10 through 17 February inclusive. This sensitivity test cannot determine when someone signed or what tax was due.

Article 5(1) separately ties entry into force to the exchange of ratification instruments. The attached note reports entry on 18 December 1998. An exchange date remains a separate input. The model cannot infer it from the domestic instruction. The agreement also has a language clause for interpretation. The example leaves the legal effect of the conflicting wording open.

| Clauses | Conditional reading | Limit |
| --- | --- | --- |
| 1–3 | Zero rate on a covered export. The importing country applies its legislation. | The customs collection branch concerns goods. No current rate is assumed. |
| 1 and 4 | Consultations and negotiations by the finance ministries for a covered dispute between the parties. | The model does not resolve disputes. |
| 5(3) | Written notice, at least six months in advance, and settlement of financial and other obligations. | The reader establishes timing and settlement. The model asserts no actual withdrawal. |

## Comparing the entire category

The [ledger](results/treaty_directions.csv) accounts for every primary archive record classified as ratification, accession or denunciation. The scanner recognized a direction in at least one language in 1,160 records, comprising 1,105 ratifications, 53 accessions and two denunciations. These are domestic directions. No treaty status follows automatically from the classification.

| Observation | Records |
| --- | ---: |
| Same dates and order | 859 |
| Same dates in a different order | 64 |
| One date per version, different values | 4 |
| Different date lists | 2 |
| Both directions found, incomplete date evidence | 7 |
| Direction found in one language only | 224 |
| Neither direction recognized | 4 |

The 936 pairs with both directions include six date differences. [The loan](docs/index.html#treaty/988) gives another internal check. The Kazakh direction names 27 April 1996 while a Kazakh loan heading names the 26th. [The employment convention](docs/index.html#treaty/1070) shows why comparison needs judgment. Its two descriptions use different verbs and may refer to different events.

The [two-city exchange of notes](docs/index.html#treaty/291) was a false alarm. Both dates share 2007. One language states the year before the first date and one after the second. That specific pattern has an explicit rule. The parser preserves duplicates, records endpoints of identified ranges and never assumes a general rule for omitted years. A recognized direction can still have qualifications and declarations outside the selected passage. The English viewer requires confirmation of scope and instrument before displaying a conclusion.

## What was verified

The [generator](tools/treaties.py) extracts source spans, date lists and direction markers. The [Lean kernel](KzLaw/Kernel/Treaty.lean) checks date validity, distinguishes missing evidence from an empty list, verifies the order comparison preserves multiplicity, and requires both a matching key and confirmed evidence. The [independent check](tools/check_treaties.py) validates the raw files, recorded spans, date encoding, comparison categories and 13,132 exported rows. It uses the same reviewed passages, so an extraction error could still survive.

The [source pins](results/treaty_sources.csv) include 41 passages from 14 public pages, covering all six differences, the two-city example and the VAT clauses. The standard rebuild verifies the pinned archive passages offline. To repeat the public comparison, save the relevant Adilet pages as `<act>-rus.html` and `<act>-kaz.html` in a separate directory. Run `python3 tools/treaty_sources.py /path/to/LawCodex/kz /path/to/pages`. The checker normalizes whitespace, case, basic markup and selected character variants. Each passage must match exactly once after normalization.

## Scope and article headings

Of 3,778 identifiers, 313 have full article address structures in the main model, 5 are classified as repealed, 2,616 are other primary records and 844 appear only in the second archive. The treaty set is part of the 2,616. These groups count identifiers, including document parts. They cannot measure the proportion of national law formalized.

The [heading readings](docs/index.html#headingRules) bring 35 standalone headings into the main model. Their [37 reviewed branches](results/heading_readings.csv) cover independence, rehabilitation, awards and the 1993 budget. [Article 1 of that budget](https://www.adilet.zan.kz/rus/docs/Z930005000_) gives the revenue, expenditure and deficit ceiling. [Lean checks](KzLaw/HeadingReadings.lean) that the difference equals both the ceiling and the Article 40 credit in thousands of rubles. Article 1 is one more modeled article. The 2000 amnesty law’s [merged Article 26](docs/index.html#start/458) now supplies a publication trigger in the general start index. None of these changes increase numbered coverage.
