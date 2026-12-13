# Three references inside one insurance amendment

[Lean proof](KzLaw/InsuranceReferences.lean) · [Bilingual source check](tools/insurance_references.py) · [15 destinations](results/insurance_targets.csv) · [50 source locations](results/insurance_sources.csv)

In the second paragraph of Article 48(7-1) of the Law on Insurance Activity, both the [Russian text](https://old.adilet.zan.kz/rus/docs/Z000000126_#z9005) and the [Kazakh text](https://old.adilet.zan.kz/kaz/docs/Z000000126_#z1848) identify 15 provisions in connection with set-off and close-out netting. Twelve destinations have a numbered position marked in force in the parsed edition. Three belong to two articles marked as removed.

| Destination | Where the text refers to it | Where Act 138 removes the article |
| --- | --- | --- |
| Article 55-1(1) | [Russian](https://old.adilet.zan.kz/rus/docs/Z2200000138#z940) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2200000138#z941) | Item 48 in [Russian](https://old.adilet.zan.kz/rus/docs/Z2200000138#z1054) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2200000138#z1055) |
| Article 55-4(1), subpoint 4 | Same clause | Item 50 in [Russian](https://old.adilet.zan.kz/rus/docs/Z2200000138#z1060) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2200000138#z1061) |
| Article 55-4(2), subpoint 7 | Same clause | Same item 50 |

All three addresses occur in the paragraph inserted by the [Article 48 instruction](https://old.adilet.zan.kz/rus/docs/Z2200000138#z932) of Act 138 of 12 July 2022. The two removals occur later in the same amendment to the [same law](https://old.adilet.zan.kz/rus/docs/Z2200000138#z409). The consolidated text carries removal notes at [Article 55-1](https://old.adilet.zan.kz/rus/docs/Z000000126_#z376) and [Article 55-4](https://old.adilet.zan.kz/rus/docs/Z000000126_#z392).

The verification compares each inserted line with its consolidated counterpart, checks the whole sequence of numbers in each language and matches both resulting lists to the Lean output. The 12 remaining addresses were checked in both languages. Four Lean theorems establish the source position, the exact list and counts, the absence of live targets in the two removed articles, and the failure of the all-live test.

This is an observation about the reviewed text. The test cannot establish when each instruction took practical effect, whether an earlier version governs a particular transaction, what a court would conclude, or whether netting is valid in any case.

## How the list reader works

[Follow the insurance list](docs/index.html#citationGroup/6641) · [Browse the groups](docs/index.html#citationGroups) · [Try the Land Code example](docs/index.html#citationGroup/17)

The [reader](tools/grouped.py) starts at a Russian phrase such as “of this Law” and works backwards through consecutive numbered citations. Each subpoint needs an identifiable parent. One article can govern several earlier points. The [previous parser](tools/refs.py) can consume later references while looking for an act name. Its 75 original review rows remain unchanged.

The reader accounts for 21,304 occurrences of a fixed set of scope phrases on included lines in 293 acts. It accepts 10,072 [groups](results/grouped.csv) across 268 acts, including 2,640 with more than one destination. The [remaining occurrences](results/grouped_review.csv) include 2,791 single references already recorded, along with phrases without a numeric tail, ordinals, uncertain parentage and other unsupported forms. A parallel Kazakh line number is a navigation aid. Only the two selected examples have an independently checked bilingual list here.

Of 15,938 [destinations](results/grouped_targets.csv), 15,841 resolve in the snapshot. The other 97 occurrences include 46 unmatched paths, 35 excluded units, 13 references to removed articles and three repeated numbers. They occur in 67 groups. A path such as 0/3 indicates a subpoint under an unnumbered lead. A missing parent number or parser error can explain an unmatched path.

Counting each source position and destination once gives 2,070 links missing from the baseline. The [earlier supplement](results/series.csv) covers 41, leaving 2,029 additional links. Of the 27 additional unresolved links, 17 first appear in passages with possible timing or transition language. The other ten occur in eight groups. This is a review queue. Effective dates, source editions, ambiguous numbering and the scope of each amendment still require separate checks.

## What Lean establishes

The [kernel](KzLaw/Kernel/Grouped.lean) checks each indexed source and destination against its declared article. The [case proofs](KzLaw/GroupedCases.lean) bind the insurance and [trainee](PROCEDURES.md) lists to the two independent transcriptions. The [independent checker](tools/check_grouped.py) reconciles every scope marker, physical line, hash and address, then compares 26,025 rows exported by Lean. These checks cannot prove that the parser read the law correctly.

Only 3,028 groups offer a conditional reading. Recognition of a reference or a descriptive modifier alone never adds coverage. Unresolved lists and possible transitions are withheld. The other groups require the correct source key, a confirmed interpretation and exactly one item of evidence per target in order. The two supported interpretations require either all members or at least one. Leave mixed or uncertain scopes unconfirmed. Facts may be supported, contradicted, disputed or unknown.

For example, if one of four listed exceptions applies and the other three are ruled out, the ordinary branch fails under an “any one” interpretation. Requiring all four reverses the result. Lean proves both statements conditional on these choices. Only 204 numbered positions gain a first partial model.

## Reproduce

Run the [rebuild](tools/rebuild.sh) with the two pinned archives. The offline [insurance check](tools/insurance_references.py) verifies the normalized archive text against 50 recorded hashes. To validate page numbers and anchors again, pass a directory of four saved Adilet HTML pages as the second argument to that script. Use the names Z000000126_-rus.html, Z000000126_-kaz.html, Z2200000138-rus.html and Z2200000138-kaz.html. Saved pages are excluded from the repository.
