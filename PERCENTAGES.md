# What changes at the threshold?

Seven pairs of archived clauses use different numbers or comparisons at matching addresses. On 12 December 2026 we checked those exact addresses in both languages on Adilet. Four tests agree in the later texts. The following three still give different answers.

Use [the offline comparison](docs/index.html#percent) after downloading the repository. Each example isolates a mathematical expression. Lean cannot decide which text governs a transaction, whether an amendment applies to a particular date, or what anyone actually paid.

## Can a holding retain exactly 75%?

Article 5-2(2) of the Railway Transport Act concerns a disposal of shares in the national railway company by the national managing holding. The number to test is the share **retained after the disposal**. Both texts describe a prohibition.

| Share retained | [Russian text](https://old.adilet.zan.kz/rus/docs/Z010000266_#z293), below 75% | [Kazakh text](https://old.adilet.zan.kz/kaz/docs/Z010000266_#z780), at least 75% |
| --- | --- | --- |
| 74 of 100 | Triggered | No |
| 75 of 100 | No | Triggered |
| 76 of 100 | No | Triggered |

The archives alone are misleading here. The Kazakh capture is from March and contains the older 90% wording plus a voting share. The Russian capture is from September. Point 12 of Act 350-VIII replaces the earlier wording. The [Russian amendment](https://old.adilet.zan.kz/rus/docs/Z2600000350#z380) retains the word meaning “less than” outside the replacement. The [Kazakh amendment](https://old.adilet.zan.kz/kaz/docs/Z2600000350#z382) supplies “кемінде” in the replacement. The two later texts both say 75% and disagree on direction. [Try the comparison](docs/index.html#percent/707).

## Does the share condition for an exception hold at 0.1%?

Article 14(7)(4) of the Gas and Gas Supply Act contains an exception to provisions about the state's priority right. For the specified transfer, test the resulting right to dispose directly or indirectly of a stake in the legal entity that owns the relevant gas supply asset.

The [Russian clause](https://old.adilet.zan.kz/rus/docs/Z1200000532#z213) has a strict upper bound. The [Kazakh clause](https://old.adilet.zan.kz/kaz/docs/Z1200000532#z210) has an inclusive lower bound. At 1 out of 1,000 the Russian comparison is false and the Kazakh one is true. At 1 out of 1,001 the answers reverse. No rounding is needed. [Change the denominator](docs/index.html#percent/1033).

For these two articles Lean proves that the two share comparisons have opposite truth values for **every positive denominator**. A zero denominator returns no result.

## Does a tenfold rate imply a tenfold fee?

Social Code Article 58(1) gives a monthly commission on the assets of the unified accumulative pension fund. Its [Russian text](https://old.adilet.zan.kz/rus/docs/K2300000224#z958) gives 0.008%. Its [Kazakh text](https://old.adilet.zan.kz/kaz/docs/K2300000224#z961) gives 0.08%. Both include a cap. Use 4% of the monthly calculation index in effect on 1 January of the financial year, multiplied by the number of qualifying individual accounts with savings from mandatory pension contributions at the fund on the first day of the month.

For assets A and cap C the exact model is `min(A / 12500, C)` versus `min(A / 1250, C)`. The two fees coincide if the assets are zero or the lower uncapped fee already reaches the cap.

| Illustrative assets | Russian formula | Kazakh formula |
| --- | ---: | ---: |
| ₸100,000 | ₸8 | ₸80 |
| ₸1,000,000 | ₸80 | ₸160 |
| ₸2,000,000 | ₸160 | ₸160 |

These examples assume one qualifying account and a hypothetical ₸4,000 index. [Test other values](docs/index.html#percent/306). The model does not establish the fund’s actual commission or a loss to depositors.

## Four comparisons that converge

| Provision | Earlier archived tests, Russian / Kazakh | Later test in both languages |
| --- | --- | --- |
| Land Code 92(4)(3) | <30% / <50% | [Russian](https://old.adilet.zan.kz/rus/docs/K030000442_#z103) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/K030000442_#z103) both <30% |
| Subsoil Code 28(2) | ≥50% / ≥70% | [Russian](https://old.adilet.zan.kz/rus/docs/K1700000125#z796) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/K1700000125#z460) both ≥70% |
| Subsoil Code 160(3) | >50% / >75% | [Russian](https://old.adilet.zan.kz/rus/docs/K1700000125#z2404) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/K1700000125#z2068) both >75% |
| Subsoil Code 162(3) | >50% / >70% | [Russian](https://old.adilet.zan.kz/rus/docs/K1700000125#z2410) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/K1700000125#z2074) both >70% |

Article 160 illustrates why checking the address matters. A similar sentence in point 4 still has 50%. The comparison concerns point 3. Agreement here means the tests coincide. Other wording and applicability may have changed.

## Scope and verification

The [extractor](tools/percentages.py) scanned the Russian parsed text for percentage words and signs, including words that also mean interest. It kept 1,330 [comparisons and rates](results/percentages.csv) in 138 acts and recorded 1,187 [deferred mentions](results/percentage_review.csv). Bare figures, unclear ranges and interest references are among the deferred cases. The first pass assigned this label to 307 positions. Three now have definition models and 14 more have list readings, leaving 290 positions labelled for percentage expressions alone. The [address pass](OCCURRENCES.md) recovered one additional test and assigned one earlier position to the manual affiliation model, leaving the total unchanged. It covers only an expression. The full condition, subject, direction of any surrounding negation, amount used as a base and different exceptions may require additional facts.

At unique numbered addresses with a single percentage expression on each line, 480 rows match the comparison and number and another 101 match the number without a comparison of both operators. Seven were flagged. The other 742 rows have multiple expressions, a counterpart the extractor could not read, or no secure alignment. The method cannot establish an absence of further discrepancies. The percentage candidates and the 75 flagged cross-references are separate reviews.

The [Lean kernel module](KzLaw/Kernel/Percent.lean) compares rational numbers by cross multiplication. Each generated row checks a live parsed position and the test exported to the checker. The [comparison proofs](KzLaw/Percentages.lean) connect the seven archived tests to the later [dated evidence](results/percentage_pairs.csv). Their linguistic interpretation and the correctness of the source captures remain outside Lean. The [independent checker](tools/check_percentages.py) uses Python fractions for 13,300 expression checks, 225 capped fee calculations and 11,117 pairs of share inputs. All inputs use whole units. Fees are compared without rounding.

The [offline rebuild](tools/rebuild.sh) uses a [small evidence file](tools/percentage_evidence.json) with anchor IDs, hashes and numeric phrases. To recheck the public text, save both language versions of each of the five acts plus Z2600000350 from `https://old.adilet.zan.kz/{language}/docs/{identifier}` into one directory as `{identifier}-{language}.html`, using `rus` and `kaz`. Run `python3 tools/percentage_sources.py PATH_TO_DIRECTORY`. The check requires an exact printed address, comparison, anchor and SHA-256 of the whitespace-normalized paragraph after markup removal. It also checks the four paragraphs of point 12 in each amending text. Changed official pages need fresh review.
