# When does a missing fact change the answer?

[Compare five Labour Code cases](docs/index.html#consent) · [Inspect conditional readings](docs/index.html#triggers) · [Test experience requirements](docs/index.html#microfinance)

## The difference between a waiver and absence

Suppose an employee did not consent to a transfer. For an ordinary transfer covered by [Article 38](https://old.adilet.zan.kz/rus/docs/K1500000414#z394), consent is a condition. For a qualifying temporary transfer during downtime under [Article 42](https://old.adilet.zan.kz/rus/docs/K1500000414#z406), that condition is waived. The worker’s health can still prevent that transfer. Lack of information about consent establishes neither consent nor its absence.

The [five reviewed branches](KzLaw/TriggerCases.lean) assume their other requirements have been checked. For each example, enter the evidence for the remaining facts separately. A failed test rules out only this reading of this branch. It cannot determine whether the entire arrangement is valid.

| Labour Code provision | Test | Adilet |
| --- | --- | --- |
| 38(2–3) | Consent plus the medical condition, with the ordinary scope, documentation and exceptions checked separately | [Russian](https://old.adilet.zan.kz/rus/docs/K1500000414#z394) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K1500000414#z589) |
| 40(4) | Written consent of the parties for secondment. Confirm the supplemental agreement separately. | [Russian](https://old.adilet.zan.kz/rus/docs/K1500000414#z1031) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K1500000414#z1665) |
| 42(1–2) | Transfer within the period of downtime, with no medical contraindication. Pay is a separate question. | [Russian](https://old.adilet.zan.kz/rus/docs/K1500000414#z406) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K1500000414#z603) |
| 45(1) | Qualifying workplace or equipment change within the specified scope, preserving pay and its conditions | [Russian](https://old.adilet.zan.kz/rus/docs/K1500000414#z410) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K1500000414#z607) |
| 45(2) | Qualifying renaming or structural change that leaves employment conditions unchanged | [Russian](https://old.adilet.zan.kz/rus/docs/K1500000414#z411) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K1500000414#z608) |

## Did changing 9 to 7 fix the reference?

The two versions of Article 14(5) of the Microfinance Act can point to different places even if the paragraph numbers agree.

* Act 259 of 16 January 2026 replaced Article 14. In the second paragraph of point 5, the [Russian version](https://old.adilet.zan.kz/rus/docs/Z2600000259#z2105) refers to paragraph 9 of “this article”. Article 14 ends at paragraph 8 in the pinned archive. The [Kazakh version](https://old.adilet.zan.kz/kaz/docs/Z2600000259#z2105) expressly names paragraph 9 of Article 9-4 of the financial supervision law.
* Item 20(8) of Act 352 of 23 July 2026 changes the number to 7 in [Russian](https://old.adilet.zan.kz/rus/docs/Z2600000352#z283) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2600000352#z286). The two edits reproduce the saved consolidated paragraphs after normalization. The [archived finding](docs/index.html#citationGroup/8304) keeps the original 9.
* Read locally, the [Russian text](https://old.adilet.zan.kz/rus/docs/Z1200000056#z3659) points to [Article 14(7)](https://old.adilet.zan.kz/rus/docs/Z1200000056#z3672) on experience. The [Kazakh text under point 5](https://old.adilet.zan.kz/kaz/docs/Z1200000056#z672) names [Article 9-4(7)](https://old.adilet.zan.kz/kaz/docs/Z030000474_#z2623) on a waiting period for reappointment. Both addresses exist.

The [address proof](KzLaw/GroupReview.lean) compares two literal readings. It cannot settle interpretation, legal priority, effective dates or application to an individual. The accompanying local test checks only [experience under paragraph 7](https://old.adilet.zan.kz/kaz/docs/Z1200000056#z674). A head with three completed years passes that threshold with at least one year in management. Members of the listed bodies and the chief accountant have a two-year test. Credit partnerships and pawnshops have an exemption for this requirement.

## What the parser and prover check

The [reader](tools/triggers.py) accounts for 21,107 phrases from a finite Russian dictionary on live numbered lines. It binds 17,513 [conditional readings](results/triggers.csv) to 14,796 numbered positions in 288 acts. It [defers 3,594](results/trigger_review.csv), including incomplete sentences, uncertain boundaries, embedded phrases and repeated addresses. The 13,095 automatically paired Kazakh lines are navigation aids. A number match cannot establish equivalence.

Each reading records the source sentence, cue, following context, form, kind of evidence and sign. The end of a context window may extend past a syntactic object. Confirm the object, attachment, scope, date and remaining facts before evaluation. For a phrase meaning “without”, the user must specifically choose between absence and waiver. The [kernel](KzLaw/Kernel/Trigger.lean) rejects an incompatible choice, a mismatched key, the wrong evidence type and unconfirmed readings. Evidence for and against a fact is tracked separately so that uncertainty differs from disagreement.

The [rebuild](tools/rebuild.sh) compares 17,513 rule outputs and all 10,240 combinations in the five labour examples with an [independent evaluator](tools/check_triggers.py). The [bilingual check](tools/trigger_sources.py) verifies the [82 recorded locations](results/trigger_sources.csv), [27 follow-up links](results/grouped_followup.csv) and 2,178 input combinations for experience. Offline verification uses archive files, explicit amendment operations and pinned hashes. To recheck the public pages, pass a directory of saved Adilet HTML files as a second argument to that script, using the act identifier followed by -rus.html or -kaz.html. Raw pages are excluded from the repository.
