# Why the list ends at 17 in one copy

[Compare the two readings](docs/index.html#oilClause) · [Inspect the 18,522 new items](docs/index.html#enumerations) · [Check the proof](KzLaw/EnumerationCases.lean)

Kazakhstan’s currency regulation law gives an example of an apparent discrepancy that disappears when the editions are aligned. Article 6(1) starts with a prohibition and lists exceptions. The older Kazakh file ends the list at item 17. In that file a note immediately before paragraph 2 points to Act 259-VIII. Both languages of the amendment add item 18. Both versions on the [Adilet comparison page](https://old.adilet.zan.kz/rus/docs/Z1800000167/compare/kaz) contain the new item.

| Evidence | Dated archive text | Section 47 of Act 259-VIII |
| --- | --- | --- |
| Kazakh | [5 March 2026 · item 17 and note](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2018/Z1800000167.md#L345-L351) | [Insertion](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2026/Z2600000259.md#L6303-L6309) |
| Russian | [7 September 2026 · item 18](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2018/Z1800000167.md#L317-L321) | [Insertion](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2026/Z2600000259.md#L6303-L6305) |

The controlled comparison holds the first 17 facts fixed. Item 18 concerns mutual settlements between shippers under the statutory product quality bank mechanism for trunk oil pipeline transport. The Lean proof shows that the additional exception changes this single test exactly when the opening conditions hold, all the earlier exceptions fail and item 18 matches. Each earlier exception is an independent input incorporating all its qualifications. The example establishes neither the controlling date nor the legality of an actual transaction.

The [source check](tools/check_enumerations.py) verifies 49 archive passages. With a saved copy of the comparison page it also checks the added text in both languages, applies the three Kazakh substitutions to items 15–17 and tests the remaining passages except item 4. Item 4 differs in both archived copies from the retrieved text. It stays outside this comparison. Run `python3 tools/check_enumerations.py /path/to/LawCodex/kz /path/to/compare.html` after building. The ordinary rebuild works offline without that last argument.

## What the new layer checks

The [generator](tools/enumerations.py) starts with all 29,505 nested numbered positions that lacked a direct model in the preceding layers. It locates an opening clause and the numbered item in one contiguous normalized source passage. It assigns a candidate role from 14 families. The [ledger](results/enumerations.csv) preserves hashes of the opening sentence, the item and both operands. For definitions the operands identify the term and defining text. The remaining 10,983 positions have [explicit reasons for review](results/enumeration_review.csv).

There are 18,522 accepted items across 277 acts, using 4,297 distinct opening positions. Of these openings, 1,953 numbered ones also gain a first model and 501 are newly covered unnumbered leads. This adds 20,475 to numbered coverage. Only the relationship between the clause and the item is modeled. The classifier can misread the attachment of a verb. A matching source hash establishes no legal interpretation.

The [Lean rules](KzLaw/Kernel/Enumeration.lean) check both addresses against the act. A query requires confirmation of the reading and the correct key, role and operands. Evidence for and against a fact can arrive independently. With scope established, evidence that a required step was omitted supports an omission. Missing evidence alone provides no such support. A confirmed exception defeats one basis. A remaining prohibition requires a closed list and negative evidence for each exception.

The independent comparison checks 16 combinations of scope and item evidence and five refused queries per item. It also checks 512 combinations of list evidence and 2,304 transaction cases. The checks verify the calculations, bindings and recorded inputs. They cannot validate every assignment of a legal role.
