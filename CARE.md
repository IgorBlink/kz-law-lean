# Why the definition matters

Open the [English viewer](docs/index.html#care) locally to compare two conditions in Kazakhstan’s Children’s Rights Act. The model is a reading exercise. It cannot determine whether anyone should be appointed.

## The first exclusion leaves two cases open

The [definition in Article 1(8-2)](https://old.adilet.zan.kz/rus/docs/Z020000345_#z654) requires an adult citizen. The [first exclusion in Article 28-2(3)](https://old.adilet.zan.kz/rus/docs/Z020000345_#z425) joins two negative conditions with “and”. The [Kazakh definition](https://old.adilet.zan.kz/kaz/docs/Z020000345_#z391) and [archived Kazakh exclusion](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2002/Z020000345_.md#L702) give the same comparison.

| Adult | Citizen | Meets both attributes in the definition | First exclusion applies |
| --- | --- | --- | --- |
| Yes | Yes | Yes | No |
| Yes | No | No | No |
| No | Yes | No | No |
| No | No | No | Yes |

[Lean](KzLaw/Care.lean) proves that relying on this exclusion alone misses exactly the middle two cases. Applying both provisions preserves the two requirements in the definition. This is a risk when translating the text into a checklist. There is no logical contradiction between the provisions.

The model checks the standard agreement and unpaid service separately. For the recipient it tests age 10 through 17, a covered educational institution and either orphanhood or loss of parental care. It models orphanhood with a known count of one or two parents. Unknown or inconsistent counts produce no result. The comparison between the [Family Code](https://old.adilet.zan.kz/rus/docs/K1100000518) and the [Children’s Rights Act](https://old.adilet.zan.kz/rus/docs/Z020000345_) assumes a ground shared by both and treats need for protection as an independent condition. If that need follows automatically, the comparison cannot yield a difference. Other grounds and individual decisions are outside the model.

## Two captures with the same date show different editions

The [Russian archive](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2002/Z020000345_.md#L724-L748) and the [Kazakh archive](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2002/Z020000345_.md#L720-L730) both carry a capture date of 5 March 2026. The Russian copy still describes the edit as forthcoming. The Kazakh copy incorporates it. Both originals remain available. A capture date alone cannot establish which wording applied.

[Act 236-VIII, Article 1, point 7(2)](https://old.adilet.zan.kz/rus/docs/Z2500000236#z251) replaces items 10 and 12, removes item 13 and changes the cross-reference for spouses or co-residents. The [Kazakh amendment](https://old.adilet.zan.kz/kaz/docs/Z2500000236#z251) contains the corresponding edits. The [commencement provision](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2025/Z2500000236.md#L1141-L1149) singles out other subpoints of point 7. The model therefore uses the general delay of 60 full calendar days after first publication.

The [state register](https://www.zanorda.kz/ru/content/218154-z2500000236) records both newspaper editions on 5 December 2025. Counting from the following day gives 4 February 2026 as the start of the change. Using only the electronic publication on 8 December would shift the result to 7 February.

| Isolated change | Through 3 February | From 4 February |
| --- | --- | --- |
| Item numbers for a spouse or co-resident | 4, 5, 6, 10, 12, 13 | 4, 5, 6, 10, 12 |
| Wording of 10 and 12 | Earlier | Replaced |
| Item 13 | Present | Removed |

The new readings of 10 and 12 require their own evidence. Removing a numbered item does not establish that a restriction disappeared. This exercise replays one amendment. The general coverage map retains the source snapshot.

## How a phrase can change a definition

The [second pass](tools/restrictions.py) takes the 4,295 definitions deferred by the first subject extractor. It identifies [1,249 conditional readings](results/restrictions.csv) across 197 acts and leaves [3,046 for review](results/restriction_review.csv). There are 859 modifiers, 386 relative clauses and four exceptions. The parser links 54 phrases to a definition in the same act. It preserves the entire trailing phrase as one premise.

For 19 definitions the parser separates two alternatives. Suppose the first holds and the trailing condition fails. Applying that condition to both alternatives rejects the combination. Applying it only to the second leaves the first available. [Try an example](docs/index.html#restriction/2458). The formal comparison does not imply both readings are grammatically plausible.

The [Lean kernel](KzLaw/Kernel/Restrictions.lean) checks record alignment, fingerprints, bounds and local links. The [Python tests](tools/test_care.py) independently check the source spans, record partition and viewer data. A reader still has to confirm scope and interpretation. The evidence calculus distinguishes support, rejection, missing evidence and conflicting evidence.

## Reproduce the checks

After following the [build instructions](README.md#reproduce), run these from the repository root.

```sh
python3 tools/check_care.py
python3 tools/test.py
```

The first command compares Lean with Python for 66,760 cases. These include all 14-bit combinations of earlier item flags for each list and edition, with reversed evidence for the replaced items. The test varies evidence to detect stale lookups. It makes no assumption that real evidence reverses after an amendment.

The [75 source records](results/care_sources.csv) include 68 passages matched to Adilet, five commencement lines and two records for former item 13. [Recorded hashes and publication details](tools/care_evidence.json) let the normal rebuild check the pinned material offline. To compare independent saved copies, run `python3 tools/care_sources.py "$LAW" "$PAGES"`. The page directory needs `236-registry.html` and the Russian and Kazakh Adilet pages for K1100000518, Z020000345_ and Z2500000236 as `<id>-rus.html` and `<id>-kaz.html`. A newer edition or page layout can require a fresh review.
