# Which documents count?

[English viewer](docs/index.html#identity) · [Search 114 lists](docs/index.html#filings) · [Proofs](KzLaw/FilingCases.lean) · [Source matches](results/filing_sources.csv)

## A birth certificate has five explicit exceptions

Select a birth certificate in the [identity document comparison](docs/index.html#identity). The model uses the twelve ordinary document types in Article 6(1) of Act 73-V. It leaves out the additional criminal procedure cases mentioned after that list.

Under the model of Article 7(1), five items have an express exception for the birth certificate. They cover sex, citizenship, photograph, the group of issue date, number and validity, and the holder’s signature. Name, including a patronymic if any, birth details and the issuing authority remain. Article 7(2) separately includes the birth certificate in the identification number rule. That makes four required groups in this example. An exception leaves open whether another provision requires a field.

Change the type to a citizen passport. Ethnic affiliation depends on the holder’s request. Fingerprints depend on another law. Leave that question unknown to see a conditional result. For Article 7(3) the example gives the two specific language clauses priority over the general one. A request for Russian changes the citizen passport result to Russian and English. A diplomatic passport retains Kazakh and English under this reading.

[Adilet in Russian](https://old.adilet.zan.kz/rus/docs/Z1300000073#z54) · [Adilet in Kazakh](https://old.adilet.zan.kz/kaz/docs/Z1300000073#z54)

## Article 19 skips number 5

The [grounds for issuance](docs/index.html#filing/83) have printed labels 1–4 and 6–11. The Russian archive records the deletion at [line 341](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2013/Z1300000073.md#L341). Both [Russian](https://old.adilet.zan.kz/rus/docs/Z1300000073#z124) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z1300000073#z125) versions continue with the certificate of return at number 6. The gap is explained. Treating the fifth surviving entry as the fifth printed number would misidentify it.

Lean checks every subset of the eleven printed numbers against a separate Python reference. Only the empty subset and number 5 alone have no listed basis. A witness establishes the presence of a listed ground under the stated assumptions. The test leaves admissibility, sufficiency, authenticity and the issuance decision open.

## What the broader pass covers

The [extractor](tools/filings.py) processes the 7,338 lists remaining after the [scope pass](VAT.md). It records [114 headers](results/filings.csv), [623 items](results/filing_items.csv) and [7,224 deferred headers](results/filing_review.csv). Ten excluded source positions have no evidence slot. The 57 acts include codes, individual statutes and historical material. English names are editorial search aids keyed to hashes of the original text.

| Reading | Lists | Assumptions |
| --- | ---: | --- |
| All applicable items | 109 | Confirm that the list is cumulative within the selected scope. Check each entire item and its qualifications. |
| A listed alternative | 5 | One established alternative supplies a witness. Exclusivity is outside the test. |

The [Lean model](KzLaw/Kernel/Filing.lean) checks item labels and order. With unconfirmed scope or mismatched labels it returns no result. A dispute takes priority. An all-excused list gives no positive result. In a cumulative list a confirmed omission establishes a gap. In an alternative list a single confirmed witness settles the test. Unknown evidence otherwise keeps the answer open.

The parser verifies source positions and the Lean proofs check their addresses in the edition. Whether a header really expresses the chosen rule remains a question for readers. The 623 items generally treat each full condition as a premise supplied by the reader. The identity document example separately models part of the text itself.

Counting each numbered position once adds 574 first list models and 33 first manual models. Three existing dependency models now have a manual interpretation as well. Coverage includes historical material and partial readings.

## Reproduce the checks

Run the [offline build](tools/rebuild.sh) with the pinned repositories. The [comparison](tools/check_filings.py) checks 7,812 evidence vectors, 144 document profiles and 2,048 possible sets of grounds against Lean. The [tests](tools/test_filings.py) also check the source ledger, the excluded position and the English viewer data.

The [evidence file](tools/filing_evidence.json) contains anchors and hashes for 43 passages in each language. All 43 Russian passages also matched the second archive. To repeat the external comparison, save the two Adilet pages as `Z1300000073-rus.html` and `Z1300000073-kaz.html` in a local directory and run the command below. This checks the saved pages against the pinned text and leaves the evidence file intact.

```sh
python3 tools/filing_sources.py "$law" "$lex" "$pages"
```

Source credit goes to Adilet (НЦПС «Әділет»). This independent research concerns a particular edition. Use the official publications for legal practice.
