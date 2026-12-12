# Why are passengers in the auditors’ insurance law?

[Compare the objectives](docs/index.html#insurance) · [See the twelve comparisons](results/insurance_comparison.csv) · [Check the Lean proof](KzLaw/ParallelCases.lean)

The Russian text of [the auditors’ insurance law, Article 4(3)](https://old.adilet.zan.kz/rus/docs/Z030000440_#z1897) describes a carrier and its passengers. The [Kazakh paragraph](https://old.adilet.zan.kz/kaz/docs/Z030000440_#z154) describes auditors and their clients. The two texts identify different people and losses in their statements of purpose.

## The neighboring amendment

On 30 June 2025, [Act 205-VIII, Article 1](https://old.adilet.zan.kz/rus/docs/Z2500000205#z797) included two adjacent amendments. Item 18 adds paragraph 3 to Article 4 of the auditors’ law. Item 19 adds a paragraph with the same number to the corresponding article of the carriers’ law. Each has a lead sentence followed by two numbered objectives. Here is how each consolidated paragraph compares with the insertions in its language.

| Adilet text | [Item 18](https://old.adilet.zan.kz/rus/docs/Z2500000205#z803) · auditors | [Item 19](https://old.adilet.zan.kz/rus/docs/Z2500000205#z812) · carriers |
| --- | ---: | ---: |
| [Auditors, Russian](https://old.adilet.zan.kz/rus/docs/Z030000440_#z1897) | 0 of 3 | **3 of 3** |
| [Auditors, Kazakh](https://old.adilet.zan.kz/kaz/docs/Z030000440_#z154) | 3 of 3 | 0 of 3 |
| [Carriers, Russian](https://old.adilet.zan.kz/rus/docs/Z030000444_#z1956) | 0 of 3 | 3 of 3 |
| [Carriers, Kazakh](https://old.adilet.zan.kz/kaz/docs/Z030000444_) | 0 of 3 | 3 of 3 |

[Check item 18 in Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2500000205#z803) and [item 19 in Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2500000205#z812). All three lines in the Russian auditors’ paragraph match the carrier amendment in order, including the numbering. They total 314 characters after whitespace normalization. The [archived auditors’ paragraph](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2003/Z030000440_.md#L98-L102) reproduces the [carriers’ paragraph](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2003/Z030000444_.md#L90-L94). Both can be checked against [the two adjacent instructions](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2025/Z2500000205.md#L1607-L1641).

For example, assume property damage to an audited client during an audit, with no passenger loss. The Kazakh paragraph and both versions of item 18 describe that situation. The displayed Russian paragraph in the auditors’ law describes a passenger loss instead. The checker compares only stated objectives. It cannot determine entitlement to compensation, choose a controlling text, or establish how the discrepancy arose.

## What a repeated passage tells us

The [scan](results/shared_passages.csv) found **483 pairs of passages in 133 acts**. Each side contains at least three consecutive live parsed lines in a single article, totaling at least 150 characters after spaces are normalized. Each pair extends as far as the lines match on both sides. The count includes standard language shared by many laws. A repeated passage alone gives no reason to conclude that either law is wrong.

The [viewer](docs/index.html#sharedText) links both archives at their original line ranges. The ledger records the exact physical lines, since intervening footnotes or blank lines can be omitted from parsed text. The scan covers the Russian snapshots. It does not compare every passage to its amendment history.

## When one alternative is enough

The Russian [Administrative Procedure and Justice Code, Article 11(2)](https://old.adilet.zan.kz/rus/docs/K2000000350#z127) uses “and/or” for adopting an administrative act and performing an administrative action. The [Kazakh page](https://old.adilet.zan.kz/kaz/docs/K2000000350#z91) prints “and (and)”. The same wording appears in the [official Kazakh PDF of 1 July 2024](https://law.gov.kz/api/documents/144260/kaz/01.07.2024/download/pdf#page=15). The model leaves that wording unresolved. The [interactive comparison](docs/index.html#conjunction) shows when the inclusive and joint readings differ. It cannot decide whether an exercise of discretion served its proper purpose.

Article 47(2), item 5 uses “and/or” for central and local executive authorities in [Russian](https://old.adilet.zan.kz/rus/docs/K2000000350#z484) and “and” in [Kazakh](https://old.adilet.zan.kz/kaz/docs/K2000000350#z270). A collective description of authorities may have the same practical effect under either wording.

The [connector survey](results/connectives.csv) found 16,164 explicit Russian occurrences across 12,601 live lines in 266 acts. It starts from Russian text, so it cannot count a connector found only in Kazakh.

| Treatment | Lines |
| --- | ---: |
| One recognized connector at the same unique printed address in each language | 6,972 |
| Several on both sides, with equal counts | 1,799 |
| Counts differ | 227 |
| Continuation or no unique match to the Russian opening line | 2,914 |
| No unique Kazakh address | 617 |
| Repeated Russian number | 72 |

Only 1,321 positions across 148 acts met the additional [paired phrase tests](results/paired_terms.csv). The [extractor](tools/parallel.py) recognizes 31 pairs of terms, including inflected forms. Matching numbers and terms do not guarantee equivalent clauses. Only 15 of the accepted pairs have identical archive capture dates. A different connector count can reflect a sentence continuing after a list, different word order, or a change of edition. No missing word is automatically treated as a negative answer.

[Try a crew appointment](docs/index.html#pairTest/630). When the owner acts alone, the inclusive alternative can hold, but the additional test requires the captain’s agreement. [Try a filmed performance](docs/index.html#pairTest/1101). The positive media test accepts cinema, television or both. A separate fact confirms that a stage production was adapted for the screen.

The [Lean semantics](KzLaw/Kernel/Parallel.lean) require confirmation of scope and the correct rule identifier. Missing facts are tested against all possible Boolean completions. A definite answer requires agreement across every completion. A positive phrase inside a prohibition or exception still needs its surrounding rule. Of the 1,321 paired terms, 481 in 98 acts give a numbered position its first partial model. The duplicate scan and unmatched connectors earn no coverage credit.

## Verification

The [evidence ledger](results/parallel_sources.csv) binds 56 normalized Adilet blocks to pinned archive lines. The comparison strips markup, normalizes whitespace and removes outer quotation marks and the instruction’s closing punctuation from each inserted paragraph. The [Lean data](KzLaw/ParallelData.lean) use SHA-256 values computed outside Lean. The proofs compare those inputs. They do not certify translation, source authenticity or completeness.

Run these commands from the project root after the [full rebuild](README.md#reproduce) has prepared the parsed lines, indices and coverage ledger.

```sh
python3 tools/parallel.py data/law
lake build KzLaw.ParallelCases
python3 -m unittest discover -s tools -p test_parallel.py
```

After the parser and coverage steps of [the rebuild](tools/rebuild.sh), run `python3 tools/check_parallel.py` to recheck all 483 passages and 13,316 outputs. The second scan uses a two-line index and extends each hit in both directions. It compares the complete result with the three-line scan.

To repeat the HTML check, pass a directory of saved Adilet pages as the second argument to `tools/parallel.py`. Use Russian and Kazakh pages for `Z2500000205`, `Z030000440_`, `Z030000444_`, `K2000000350`, `Z040000574_` and `Z1900000212`, named like `Z2500000205-rus.html` and `Z2500000205-kaz.html`. The pages stay outside Git. New wording or changed anchors require a fresh comparison.
