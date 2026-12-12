# When does a VAT registration trigger change?

[Try the English comparison](docs/index.html#vat) in a local copy. The example asks how to translate several sentences into tests. It cannot determine registration status or give a filing date for a particular taxpayer.

## A ₸1 million deal on top of ₸43 million

For 2026, [Article 99(4)](https://old.adilet.zan.kz/rus/docs/K2500000214#z1667) uses 10,000 times the monthly calculation index in force on 1 January. [Budget Act 239, Article 7](https://old.adilet.zan.kz/rus/docs/Z2500000239) sets the index at ₸4,325. That gives ₸43,250,000.

Suppose ordinary registration is in scope and no special basis applies. Prior qualifying turnover is ₸43 million. The new transaction adds its full amount to turnover. It is planned and its amount is known in advance.

| New transaction | Running total | Transaction alone exceeds threshold | Running total crosses threshold |
| ---: | ---: | :---: | :---: |
| ₸249,999 | ₸43,249,999 | No | No |
| ₸250,000 | ₸43,250,000 | No | No |
| ₸250,001 | ₸43,250,001 | No | Yes |
| ₸1,000,000 | ₸44,000,000 | No | Yes |
| ₸43,250,001 | ₸86,250,001 | Yes | Yes |

The [Russian text](https://old.adilet.zan.kz/rus/docs/K2500000214#z1685) and [Kazakh text](https://old.adilet.zan.kz/kaz/docs/K2500000214#z1685) of Article 101(4) refer to a transaction exceeding the threshold. A narrow reading compares the amount of the transaction itself. For the ₸1 million example, that leaves the five-working-day limit in [paragraph 3](https://old.adilet.zan.kz/rus/docs/K2500000214#z1684) as the trigger being tested.

The [Ulytau revenue department](https://www.gov.kz/org/kgd-ulytau/press/news/details/1313947?lang=ru) and [Kostanay revenue department](https://www.gov.kz/org/kgd-kostanay/press/news/details/1299692?lang=ru) discuss a planned transaction that causes an excess. On that reading, the ₸1 million example triggers advance filing. The statutory wording refers to turnover under the deal, while the guidance refers to the deal itself. Those dates could differ even when both numerical tests pass.

[Lean](KzLaw/VAT.lean) proves the exact difference for nonnegative whole amounts when prior turnover has not already exceeded the limit. The two numerical readings differ precisely when the new amount is at most the threshold and the running total is above it. The narrow size test cannot fire alone. The proof cannot settle how the sentence should be interpreted.

## Exactly at the threshold

[Article 100](https://old.adilet.zan.kz/rus/docs/K2500000214#z1676) describes voluntary registration before reaching the threshold. The turnover test in [Article 101(1)](https://old.adilet.zan.kz/rus/docs/K2500000214#z1678) requires a strict excess. At exactly ₸43,250,000 neither strict inequality holds. The viewer leaves that boundary visible. Other registration grounds and interpretations require separate review.

## What enters the calculation?

- [Article 99(3)](https://old.adilet.zan.kz/rus/docs/K2500000214#z1660) lists five exclusions. The model takes a separate finding on each. An established exclusion blocks the ordinary test. Missing or disputed evidence leaves the route unresolved unless another exclusion already applies. The caller must verify the capacity in which a person acts.
- [Article 101(2)](https://old.adilet.zan.kz/rus/docs/K2500000214#z1679) sets different starting points for a new entity, a newly registered entrepreneur, a transition to the general regime and other taxpayers. The model returns no result when several candidate starts are supplied. It counts from the selected day through the observation day, inclusive.
- Article 99(4) points to the first two categories of [Article 449(1)](https://old.adilet.zan.kz/rus/docs/K2500000214#z7529). The example uses qualifying sales and eligible purchases of services or work from nonresidents. It omits stock on deregistration. The caller supplies any exclusions and prior adjustments.
- Those categories mention a VAT payer. [Article 447(1)](https://old.adilet.zan.kz/rus/docs/K2500000214#z7519) lists registration and importation. The proof compares importing the activity description alone with also requiring existing payer status. For an unregistered non-importer above the threshold, importing the extra premise would suppress the very trigger being tested. This is a modelling hazard. The viewer uses the activity reading.
- The trustee example applies only when the special settlor or beneficiary condition is met. The [foreign platform route](https://old.adilet.zan.kz/rus/docs/K2500000214#z1691) starts with the first buyer payment. The confirmation letter has a one-month period. Lean requires a separately established month-end deadline. The ten-working-day calculation is for subsequent changes to register data.
- For the [Article 64](https://old.adilet.zan.kz/rus/docs/K2500000214#z1019) illustration, counting begins on the next day. With a Monday–Friday schedule, five working days after 24 August 2026 end on 31 August under the July change and on 1 September under the published plan. [Calendar assumptions](CALENDAR.md) matter. Dates outside the available year stay unresolved.

## How the list analysis works

The [extractor](tools/scope_lists.py) revisits 7,650 earlier candidates. It accepts 312 introductory clauses with a single predicate and 2,094 live items across 118 acts, including 344 items in the Tax Code. It leaves [7,338 candidates for review](results/scope_review.csv). The [lead register](results/scope_lists.csv) records the exact verb span and its polarity. The [item register](results/scope_items.csv) retains the entire listed phrase and the source line. The 103 explicit negatives include the VAT exclusions.

[Choose an item](docs/index.html#scopes) and confirm whether the text supports treating it independently in the relevant edition. The [Lean rules](KzLaw/Kernel/ScopeList.lean) test the remaining scope and all qualifications. A fully established case supports the stated predicate, or opposes its positive counterpart when the clause explicitly negates it. A positive statement granting an exemption is about relief. A missed condition supplies no contrary conclusion. A conflict requires two settled opposite results and an independently confirmed match of subject, target, facts and time. No count of legal contradictions follows from the number of negative clauses.

Before the VAT pass the index had 64,803 positions without a direct model. Of those, 1,897 now have a list reading and 24 have a manually checked VAT fragment. Others overlap earlier labels. That pass left 62,882 without a direct model, including 4,143 in the Tax Code. See the [current totals](README.md#how-much-is-formalised) after the address corrections. All readings remain partial.

## Verification

The [evidence register](results/vat_sources.csv) records 65 paragraphs per language from seven articles. Each Russian paragraph also matches the second source archive. The [fixture](tools/vat_evidence.json) holds Adilet paragraph hashes and the two guidance references. The computation uses the dated sources recorded here. Web pages can change.

After the [normal build](README.md#reproduce), run `python3 tools/check_vat.py` for 10,929 Lean and Python comparisons, including 2,920 date checks, then `python3 tools/test.py`. To check saved copies independently, run `python3 tools/vat_sources.py "$LAW" "$LEX" "$PAGES"` with `K2500000214-rus.html`, `K2500000214-kaz.html`, `ulytau.html` and `kostanay.html` in the page directory. The regular rebuild uses only the two pinned source repositories and the fixture.
