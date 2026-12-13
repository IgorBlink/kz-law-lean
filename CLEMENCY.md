# Where did Article 15 go?

[Compare the laws](docs/index.html#clemency) · [Test Article 15](docs/index.html#historicCase/21) · [Inspect the six lists](results/clemency_timing.csv)

Kazakhstan’s 1996 amnesty law includes five articles that reduce the unserved portion of a sentence. Its timing rule names four. Both the [Russian text](https://old.adilet.zan.kz/rus/docs/Z960000027_) and the [Kazakh text](https://old.adilet.zan.kz/kaz/docs/Z960000027_) have this pattern.

Article 15 halves the unserved portion for a specified group of people convicted of offences committed through negligence and outside Articles 1 and 10. Article 34 describes which unserved portion to use at commencement. It names Articles 12–14 and 17. How the date should be determined for Article 15 remains a legal question. The omission alone proves neither a contradiction nor an entitlement.

| Law | Reduction articles | Articles named in the rule for the unserved portion | Difference |
| --- | --- | --- | --- |
| 1996 · [RU](https://old.adilet.zan.kz/rus/docs/Z960000027_) · [KK](https://old.adilet.zan.kz/kaz/docs/Z960000027_) | 12, 13, 14, 15, 17 | Article 34 names 12, 13, 14, 17 | Article 15 |
| 1999 · [RU](https://old.adilet.zan.kz/rus/docs/Z990000415_) · [KK](https://old.adilet.zan.kz/kaz/docs/Z990000415_) | 11, 12, 13, 14, 15 | Article 30 names 11–15 | None |
| 2000 · [RU](https://old.adilet.zan.kz/rus/docs/Z000000134_) · [KK](https://old.adilet.zan.kz/kaz/docs/Z000000134_) | 8 | Article 17 names 8 | None |

The [source checker](tools/clemency_sources.py) matches the opening text of every article in each law and 29 selected numbered items per language. The [generator](tools/clemency.py) identifies the eleven reduction articles in the Russian openings, compares their fractions with the reviewed rules and independently expands the timing references in each language. The lists for measuring time served have a different purpose. The model keeps them separate.

## Two examples

[1999 Article 14](docs/index.html#historicCase/64) · Suppose the conditions of this branch hold, including exclusion of Articles 1 and 9. If 50 months remain at commencement, a two-thirds reduction removes 100/3 months and leaves 50/3. The model uses exact ratios. It does not specify an administrative rounding convention.

[2000 Article 4](docs/index.html#historicCase/88) · Can a person be listed in Article 1 and still fall outside it? Membership in one of its categories and the offence condition are separate predicates. Lean supplies an example with category membership, a failed offence condition, Articles 1–3 ruled out and half the sentence served. If Article 1 itself applies, the Article 4 branch cannot pass. The example tests one interpretation of “listed”.

## A boundary hidden inside one paragraph

The 2000 Russian text places three passages together on [line 202](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2000/Z000000134_.md#L202). A second Russian conversion also groups them in its Article 25 file. The [Kazakh text](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2000/Z000000134_.md#L202-L206) has three separate lines.

| Logical provision | Russian character range | Kazakh line | Topic |
| --- | --- | ---: | --- |
| [25(2)](docs/index.html#historicCase/107) | [0, 199) | 202 | Supervision or placement of minors |
| [25(3)](docs/index.html#historicCase/108) | [200, 308) | 204 | Monitoring continued treatment |
| [26](docs/index.html#historicCase/109) | [309, 377) | 206 | Commencement on publication |

Ranges use normalized text with markup removed. They start at zero and exclude the end. The new index gives each passage its own key and both source hashes. The main corpus still counts the single original position at 25(2). The [general commencement inventory](docs/index.html#start/458) now recognizes Article 26 at that address. The recovered article establishes a trigger in this model, without supplying a publication date.

## Verification and limits

The [110 local readings](results/clemency_rules.csv) comprise 74 standalone articles previously stored only as headings, six other openings, 29 items and Article 26. They cover 108 physical addresses. Of the 28 numbered addresses, 19 previously had no partial model. Seven age tests and two other fragments now have a manual reading as well.

[Lean](KzLaw/Kernel/Clemency.lean) checks the four evidence states, earlier-article exclusions, inclusive time thresholds, strict remaining-time limits and conservation of the original unserved amount. The [witnesses](KzLaw/ClemencyCases.lean) use the [generated terms](KzLaw/Historical.lean). The [independent calculator](tools/check_clemency.py) compares 23,086 records and outcomes with Lean. This checks the implementation of the [chosen readings](tools/clemency_rules.py). It cannot establish their legal correctness.

The examples are historical and partial. Users supply external categories, the applicability of earlier articles, scope, exceptions and disputed interpretations. For clauses saying half has been served without an explicit comparator, the reading remains a separate input. Multiple grounds can overlap. No priority between them is inferred. Confirm the official sources before relying on any legal conclusion.

The standard rebuild checks the [pinned spans](results/clemency_sources.csv) offline. To repeat the page comparison, save the six linked Adilet pages in a directory as `<act>-rus.html` and `<act>-kaz.html`, where the act is the identifier at the end of each URL. Run `python3 tools/clemency_sources.py /path/to/LawCodex/kz /path/to/lexifina /path/to/pages`. Whitespace, basic Markdown escaping and Latin i versus Cyrillic і are normalized for matching. A different edition or page layout can cause a mismatch.
