# Can the amount be negative?

[Try a signed VAT amount](docs/index.html#signedVAT) · [Compare election limits](docs/index.html#rotation) · [Check a board vote](docs/index.html#mutual) · [Explore 4,413 readings](docs/index.html#modalities)

## Eight apparent clashes, eight different openings

The [Russian Tax Code, Article 350(4)](https://old.adilet.zan.kz/rus/docs/K2500000214#z6170) bars a negative post-declaration advance after the indicated adjustments. The [Kazakh passage](https://old.adilet.zan.kz/kaz/docs/K2500000214#z6172) gives the same sign restriction. The [VAT provision in Article 488](https://old.adilet.zan.kz/rus/docs/K2500000214#z8314) expressly allows negative amounts. This is why an automatic search for opposite instructions must preserve the subject.

Across the accepted Russian readings, the scanner compares each prohibition with each permission whose complete text after the modal verb is identical. The [eight pairs](results/modal_opposites.csv) all concern the same phrase about having a negative value. All eight openings differ. Some openings point back to a variable defined earlier on the same line. No pair has both an identical opening and an identical remainder. That narrow result cannot rule out conflicts expressed in other words.

The [follow-up check](tools/signed_vat.py) finds eight more definitions ending in a semicolon. These were deferred by the general sentence parser. The [52 bilingual passages](results/signed_vat_sources.csv) include 17 sign statements in each language, with the two languages agreeing on which amount is restricted. Sixteen allow a negative amount. Only the adjusted advance may not be negative in this set. The source check pins paragraph locations explicitly because several formula definitions repeat verbatim.

### Worked example under Article 488

Assume an adjusted VAT amount of −120, taxable turnover of 3 and exempt turnover of 1. For this example all required exclusions for separate accounting have already been made.

| Calculation | Result |
| --- | ---: |
| Taxable share of included turnover | 3/4 |
| Creditable VAT, −120 × 3/4 | −90 |
| Remaining VAT, −120 − (−90) | −30 |

Both components can be negative. [Paragraph 1](https://old.adilet.zan.kz/kaz/docs/K2500000214#z8316) provides a separate [no-sales rule](https://old.adilet.zan.kz/rus/docs/K2500000214#z8321). With no sales established and zero turnover the full −120 is credited and the remainder is zero. A zero denominator alone gives no result. The [difference formula](https://old.adilet.zan.kz/rus/docs/K2500000214#z8323) is checked using signed numerators and a common positive denominator. Lean proves that both parts sum to the input and that the second part is proportional to exempt turnover under the ordinary ratio.

The calculation covers nonnegative turnover components and exact arithmetic. The applicable method, excluded transactions, adjustments, currency rounding, downstream treatment and tax due are outside the test.

## When does the first election count?

[Compare the next election](docs/index.html#rotation) for the same person and office. Prior elections must be consecutive. The checker takes that history as an input. It leaves an unknown history open.

| Provision | What the example counts | First blocked election |
| --- | --- | ---: |
| Valuation Act, [12(2)](https://old.adilet.zan.kz/rus/docs/Z1800000133#z142) and [24(4)](https://old.adilet.zan.kz/rus/docs/Z1800000133#z326) | Two successive elections as chair are barred | Second |
| Public Councils Act, [9(5)](https://old.adilet.zan.kz/rus/docs/Z1500000383#z174) | At most two successive elections | Third |
| Science and Technology Policy Act, [15(21)](https://old.adilet.zan.kz/rus/docs/Z2400000103#z272) | At most two successive reelections, counting from the second election | Fourth |

The [Kazakh public council text](https://old.adilet.zan.kz/kaz/docs/Z1500000383#z222) and [Kazakh academy text](https://old.adilet.zan.kz/kaz/docs/Z2400000103#z263) express the caps as prohibitions on exceeding the count. The academy wording counts reelections. A superficial comparison of the positive Russian wording with the negative Kazakh wording could misclassify two equivalent caps. The [qualification commission](https://old.adilet.zan.kz/kaz/docs/Z1800000133#z328) also requires an appraiser who belongs to the commission. Passing the count alone leaves other eligibility requirements open.

## May omit or cannot do?

In the Mutual Insurance Act, [Article 19(2)](https://old.adilet.zan.kz/rus/docs/Z060000163_#z92) allows a chair to be a nonmember of the society. [Article 20(3)](https://old.adilet.zan.kz/rus/docs/Z060000163_#z99) excludes executive body members from the internal audit service. The committee roles and society membership are distinct. The example does not decide whether a sole executive is a member for this restriction. [Compare the source passages](results/modal_sources.csv).

Article 19 also assigns the elections to the general meeting. For the board the model checks a supplied finding about the charter term and size. The [board vote](docs/index.html#mutual) needs more than half the board present. With four of seven present and a two-to-two division, the chair’s preference determines the result. Count that vote once. The calculation withholds a tied result without a confirmed chair choice. Abstentions require further review.

## What the checker can establish

The [Russian scanner](tools/modalities.py) accounted for all 8,951 occurrences of the two selected forms of “can” in live numbered positions in the parsed archive, across 276 acts. The [review queue](results/modal_review.csv) contains 4,538 occurrences. They include dependent clauses, incomplete boundaries, restrictions, repeated locations and words with a likely factual reading. A review entry has no direct coverage effect.

[4,413 readings](results/modal_predicates.csv) in 4,156 positions across 252 acts pass the local grammar. There are 3,773 possible permissions to act, 627 possible bars on acting and 13 possible permissions to omit. For 3,185 readings the scanner links a unique Kazakh numbered line at the same printed location. This pairing is an aid to review. A word match does not resolve scope, translation or edition differences.

The [Lean model](KzLaw/Kernel/Modal.lean) tests three nonempty sets of permissible outcomes. An action alone may be allowed, both alternatives may be allowed, or omission alone may be allowed. A permission to omit is compatible with the last two states. A prohibition on acting admits only the last state. The interpreter returns a definite answer only if all surviving states agree. When no states survive, it reports an inconsistency in the assumptions.

Every reading depends on confirming its source key, legal force, scope and effective date. A joint test additionally needs the same facts and proposition. The English controls demonstrate these hypotheses. They do not issue a legal determination. Each [generated batch](KzLaw/Modalities.lean) checks the exact provision address and ordered text offsets. The [independent verifier](tools/check_modalities.py) checks archive hashes and offsets and compares 55,613 output rows with [Lean](tools/ExportModal.lean). The [worked proofs](KzLaw/ModalCases.lean) also check term limits, election prerequisites, quorum, role separation and the allocation identity.

Coverage increases by 2,341 positions across 219 acts. Each gets credit for a partial model only. No credit is added merely for a matching word in a second language.
