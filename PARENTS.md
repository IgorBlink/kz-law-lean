# What an internal heading can hide

[Compare the bank reporting criteria](docs/index.html#reporting) · [View all 25 numbered bank duties](docs/index.html#bound/1360) · [Search 4,650 lists](docs/index.html#parents)

## Check the edition first

[Compare the 28 repaired lists](EDITIONS.md). One paragraph has been replaced and four have different wording in the compared text. The viewer labels these tests as historical.

## A list that resumes after an exception

In [Tax Code Article 55(2)](https://old.adilet.zan.kz/rus/docs/K2500000214#z799), the first numbered item addresses notification of account changes. A short unnumbered heading introduces six paragraphs of exceptions. Item 2 resumes the numbered list. The previous extraction stopped at the internal heading and returned one of 25 items. The new model checks the numbered run through 25, with the additional prose visible in source order. The [Kazakh version](https://old.adilet.zan.kz/kaz/docs/K2500000214#z799) has the same numbered sequence.

For example, the third exception paragraph under item 1 concerns designated accounts for certain benefits and social payments. An applicable exception can excuse that notice. The [Lean test](KzLaw/ParentCases.lean) keeps item 24 separate. That item describes reporting of amounts for accounts with specified indicators. Whether an account actually qualifies requires further evidence.

## What changed in 2026?

The [original Annex 5 of Order 698](https://old.adilet.zan.kz/rus/archive/docs/V2500037396/12.11.2025#z242) and [amendment in Order 718](https://old.adilet.zan.kz/rus/docs/V2600040244#z185) both refer to one individual, qualifying personal accounts, and at least 100 different senders in each of three consecutive calendar months. Repeated payments from a sender within one month count once for that month's sender count. The total over the period must strictly exceed the relevant amount. The [2026 budget](https://old.adilet.zan.kz/rus/docs/Z2500000239#z33) supplies the January 1 rates.

| Test for 2026 | Original | Amended |
| --- | ---: | ---: |
| Multiplier | 12 minimum wages | 360 monthly calculation indices |
| Base | ₸85,000 | ₸4,325 |
| Amount must exceed | ₸1,020,000 | ₸1,557,000 |
| 100, 100 and 100 senders with ₸1,200,000 total | Pass | Fail |
| 100, 100 and 100 with ₸1,557,000 total | Pass | Fail |
| 100, 100 and 100 with ₸1,557,001 total | Pass | Pass |
| 100, 99 and 101 with ₸1,557,001 total | Fail | Fail |

The proof of `difference` applies to arbitrary natural numbers of senders and whole tenge. The old test alone succeeds exactly when each monthly count reaches 100 and the amount lies in (₸1,020,000, ₸1,557,000]. The two editions differ by ₸537,000. The [original Ministry explanation](https://www.gov.kz/org/minfin/activities/38410?lang=ru) and [updated revenue authority explanation](https://www.gov.kz/org/kgd-ulytau/press/news/details/1328648?lang=ru) provide context for the figures.

## Different labels, same effective date

The [Russian text](https://old.adilet.zan.kz/rus/docs/V2600040244#z22) numbers the main provisions of Order 718 as 1, 2 and 4. The [Kazakh text](https://old.adilet.zan.kz/kaz/docs/V2600040244#z23) has 1, 2 and 3. Both commencement clauses allow ten full calendar days after the [first official publication on October 30, 2026](https://old.adilet.zan.kz/rus/docs/V2600040244/info). October 31 is day one. November 9 is day ten. The calculated start is November 10. The difference concerns numbering. The two calendar calculations agree.

The viewer compares equations for a hypothetical window. The caller must establish the applicable edition and decide how any period spanning a change is treated. The quarterly example computes the nominal 15th day of the following month before other adjustments. The calculations make no finding about tax liability, account status, business income, detection or violations.

## Checking a whole paragraph

The [parent ledger](results/parents.csv) starts with 4,967 numbered paragraphs from four existing list extractors. It models 4,650 of them across 274 acts. It conservatively defers [317 internal leads](results/parent_review.csv). One separately checked internal lead belongs to Tax Code Article 335(12). For the notarial law a chapter heading after Article 33(2) ends the captured range. The [repair ledger](results/parent_repairs.csv) records 28 interrupted runs with 184 previously attached items, 148 additional active items and nine excluded items.

[Source positions](results/parent_items.csv) include 27,385 active entries and 1,044 excluded ones. [Additional context](results/parent_context.csv) preserves intervening paragraphs in source order. Text between two subpoints stays available next to the earlier one for inspection. The parser does not determine which neighboring conditions the text governs. Confirm these conditions before supplying a fact.

The [Lean kernel](KzLaw/Kernel/Parent.lean) derives the mode and preceding item indices from original Lean declarations. It checks consecutive labels and statuses in the article, verifies that the next location is outside the child run and filters out excluded positions. A scope key and ordered index vector bind each answer to the checked list. Reordered, truncated, extra, unconfirmed and incorrectly keyed inputs receive no result. The key is a content identifier, not authentication.

| Parent question | Groups | Meaning of a positive answer |
| --- | ---: | --- |
| Every applicable item | 930 | Every applicable requirement or condition is satisfied |
| At least one | 129 | One supported alternative suffices |
| Exactly one | 47 | Only one option is selected under this reading |
| Prohibited acts | 140 | A reported act matches a prohibition in the confirmed scope |
| Listed basis | 3,229 | At least one item supports the specified relation, such as a ground, function or category |
| Exception or negative rule | 175 | A listed item supports an exception or negative premise |

An all-excused list is outside the test. A dispute takes priority. Unknown evidence remains unresolved when it can change the answer. A matching ground alone cannot decide a case, and the lack of a listed match leaves other grounds open. The original extraction, assignment of legal roles and evidence about actual facts remain outside the proof.

The additional tests give a first partial model to 2,656 parent positions and 111 recovered children. The other recovered children already had at least one labeled fragment. The two ministry orders are external sources and add no positions to this count.

## Reproduction

The [full rebuild](tools/rebuild.sh) uses the pinned repositories. The following commands check the committed data.

```sh
lake build KzLaw.ParentCases
python3 tools/check_parents.py
python3 -m unittest discover -s tools -p test_parents.py
```

The [independent checker](tools/check_parents.py) compares 12,028 output rows. These cover 3,906 evidence combinations across six modes, all 4,650 plans under eleven input variations, 1,386 dates, 2,000 monetary examples, 80 month sequences and six quarter inputs.

The [source register](results/parent_sources.csv) includes 172 bilingual records. The [pins](tools/parent_evidence.json) include normalized hashes of 76 Tax Code lines per language, two budget lines per language, the two editions of Order 698, Order 718 and its publication record. Each rebuild rechecks local archive lines and the 28 repaired ranges. To independently verify the web matches, run `python3 tools/parent_sources.py "$LAW" "$PAGES"` with both language versions of each HTML document saved locally. Use names such as `K2500000214-rus.html`, `Z2500000239-kaz.html`, `V2500037396-old-rus.html`, `V2500037396-rus.html`, `V2600040244-kaz.html` and `V2600040244-rus-info.html`. The HTML pages remain outside the repository.
