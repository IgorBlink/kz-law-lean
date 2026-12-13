# Do the same 13 provisions apply to trainees?

[Follow the citations](docs/index.html#trainees) · [Test seven limits](docs/index.html#verbLimits) · [Explore the procedures](docs/index.html#procedures)

## Two answers in Article 11(9)

The Law on Law Enforcement Service lists provisions that concern people undergoing initial professional training. The [Russian sentence](https://old.adilet.zan.kz/rus/docs/Z1100000380#z966) extends their application to that group. The [Kazakh sentence](https://old.adilet.zan.kz/kaz/docs/Z1100000380#z925) says they do not apply. Both sentences list the same 13 destinations.

| What the text identifies | Russian | Kazakh |
| --- | --- | --- |
| Act 292 of 27 December 2019, Article 1, item 14 | [Law being changed](https://old.adilet.zan.kz/rus/docs/Z1900000292#z1179) | [Law being changed](https://old.adilet.zan.kz/kaz/docs/Z1900000292#z895) |
| Item 14(5) | [Replace Article 11](https://old.adilet.zan.kz/rus/docs/Z1900000292#z1207) | [Replace Article 11](https://old.adilet.zan.kz/kaz/docs/Z1900000292#z917) |
| Last paragraph of the replacement | [Applies](https://old.adilet.zan.kz/rus/docs/Z1900000292#z1225) | [Does not apply](https://old.adilet.zan.kz/kaz/docs/Z1900000292#z927) |
| Article 11(9) in the consolidated law | [Applies](https://old.adilet.zan.kz/rus/docs/Z1100000380#z966) | [Does not apply](https://old.adilet.zan.kz/kaz/docs/Z1100000380#z925) |

The source archives carry different dates. Comparing the two copies of the original replacement shows that this particular difference was already present in the amendment. The [source check](tools/procedure_sources.py) compares each replacement with its consolidated paragraph after removing the quotation terminator.

[Article 16(1)](https://old.adilet.zan.kz/rus/docs/Z1100000380#z150) contributes items 1, 5, 8 and 11 through 15. [Article 17(1)](https://old.adilet.zan.kz/rus/docs/Z1100000380#z174) contributes items 5 through 8. [Article 17(3)](https://old.adilet.zan.kz/rus/docs/Z1100000380#z181) is the last destination. The general citation parser found only that last reference. A separate parser checks the exact two sentences, extracts both lists and verifies each [destination](results/trainee_targets.csv) at its numbered position. The general review queue remains unchanged.

The [Lean proof](KzLaw/ProcedureCases.lean) shows that, for a listed provision, a confirmed trainee and the compared edition, the two readings cannot give one common Boolean answer. If a provision is absent from this list, the model withholds an answer. The comparison does not select a controlling language, determine an individual’s rights or rule out a separate legal basis.

## Seven apparent differences have the same numerical boundary

A negative verb can express a limit on time or frequency. Compare “the meeting takes place no earlier than day 14” with “the meeting does not take place before day 14”. Both allow day 14 under this condition. The [comparison table](results/procedure_pairs.csv) records all eight opposite verb signs returned by the specified matching rules.

| Test | Bound in both readings | Russian | Kazakh |
| --- | --- | --- | --- |
| Renewal application, Subsoil Code 211(3) | At most four years left until expiry | [Text](https://old.adilet.zan.kz/rus/docs/K1700000125#z3089) | [Text](https://old.adilet.zan.kz/kaz/docs/K1700000125#z2753) |
| Opening date, Subsoil Code 278(6) | At least two months after the relevant approval or change | [Text](https://old.adilet.zan.kz/rus/docs/K1700000125#z3819) | [Text](https://old.adilet.zan.kz/kaz/docs/K1700000125#z3486) |
| Repeat meeting, Investment and Venture Funds 32(3) | At least 14 calendar days after the failed meeting with the same agenda | [Article 32](https://old.adilet.zan.kz/rus/docs/Z040000576_) | [Text](https://old.adilet.zan.kz/kaz/docs/Z040000576_#z200) |
| Consumer Protection 6-2(10) | At most one preventive check without a visit per half year | [Text](https://old.adilet.zan.kz/rus/docs/Z100000274_#z1610) | [Text](https://old.adilet.zan.kz/kaz/docs/Z100000274_#z289) |
| Geodesy and Cartography 29(6) | At most two such checks per year | [Text](https://old.adilet.zan.kz/rus/docs/Z2200000166#z293) | [Text](https://old.adilet.zan.kz/kaz/docs/Z2200000166#z291) |
| Science and Technology Policy 29(5) | Research leave at most once in ten years | [Text](https://old.adilet.zan.kz/rus/docs/Z2400000103#z430) | [Text](https://old.adilet.zan.kz/kaz/docs/Z2400000103#z422) |
| Thermal Energy 11(10) | At most two such checks per year | [Text](https://old.adilet.zan.kz/rus/docs/Z2400000120#z175) | [Text](https://old.adilet.zan.kz/kaz/docs/Z2400000120#z179) |

The checker uses exact ratios in the indicated unit and whole counts within a supplied period. It rejects a zero denominator, unconfirmed context, a mismatched period and fractional event counts. The proof compares each non-strict inequality with the complement of the strict inequality on the opposite side. Dates, period boundaries, eligibility and the applicability of historical or transitional provisions require independent review.

## What the scan covers

The [parser](tools/procedures.py) looked for 40 groups of Russian verbs in numbered positions. It found 33,464 occurrences in 284 acts. Of those, [15,302 readings](results/procedures.csv) cover 13,401 positions in 281 acts, and [18,162](results/procedure_review.csv) remain for review. This adds a first partial model for 4,517 positions.

The [procedure model](KzLaw/Kernel/Procedure.lean) separates applicability, obligation and permission. A waiver alone cannot establish either permission or prohibition. Each interpretation requires the exact entry key, confirmation of the reading and established scope. An explicit condition needs positive evidence. An exception must be ruled out. Unknown or disputed facts cannot support a definite conclusion. Remaining qualifications stay with the original phrase. Automated readings are hypotheses and require review before use.

The archive has a matching numbered line in Kazakh for 10,135 readings. The finite verb dictionary matched a single candidate in 6,515 pairs. This is a search heuristic. It misses synonyms and complex sentences. Matching verb signs do not establish translation accuracy. The [source ledger](results/procedure_sources.csv) contains 50 locations in 16 captured Adilet pages. The comparison normalizes whitespace and the Latin letter i used for Cyrillic і in some Kazakh archive lines. Both hashes are retained.

The offline build compares the pinned archives against the stored evidence. With saved Adilet pages named `<act>-rus.html` and `<act>-kaz.html`, run `python3 tools/procedure_sources.py "$LAW" "$PAGES"` to repeat the page check. The [independent verifier](tools/check_procedures.py) checks the full marker inventory, raw lines and offsets, and compares Lean outputs for every generated rule, all 13 listed targets, three negative controls and seven numerical tests.
