# Whose votes count?

Open [Voting](docs/index.html#votes) in a local checkout to try three examples. All results depend on the reading and edition indicated. The calculations isolate vote counts. A legal decision can also depend on notice, eligibility, special rules, a charter, voting rights and binding interpretations.

## Four votes out of six

[Land Code Article 43(2)](https://www.gov.kz/org/aktobe-zher/documents/details/1071650?lang=ru) first refers to members attending the meeting. The adoption clause then refers to members of the commission. Does the attendance qualification carry over? Compare the [Russian passage](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/kodeksy/K030000442_.md#L1799) with the [Kazakh passage](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/kodekster/K030000442_.md#L1778).

Take a nine-member commission. Five represent the listed groups. Six members attend, including three of those five. No substitutes attend, the secretary does not vote and voting is open. The numerical composition and attendance tests pass.

| Yes votes | Majority of six present | Majority of all nine |
| ---: | --- | --- |
| 3 | Fails | Fails |
| 4 | Passes | Fails |
| 5 | Passes | Passes |

[Lean proves](KzLaw/Meetings.lean) that, subject to those checks, the two readings disagree exactly when twice the yes count exceeds attendance but does not exceed membership. At least two members must be absent. Seven present and four yes votes also produce a split, provided the representation condition is met. If the clauses impose cumulative tests, the higher threshold controls in this model.

[Try a different attendance count](docs/index.html#commission) or inspect [799 ranges](results/commission_ranges.csv) for odd commission sizes from 9 through 101. Each row gives the range of yes votes that separates the two tests for that attendance. The separate representation and procedure requirements still apply.

## One meeting, four thresholds

Under the ordinary first-meeting assumptions in the [Joint-Stock Companies Act](https://www.gov.kz/org/ardfm/documents/details/8740?lang=ru), take 100 eligible shares, 60 represented, 55 voting on the item and 29 in favour. The first meeting clears the attendance threshold of 50. Keep the four counts fixed while changing the motion.

| Motion | Base | Votes needed | Result with 29 |
| --- | --- | ---: | --- |
| Ordinary charter amendment, no overriding rule | 55 voting on the item | 28 | Pass |
| Approve the agenda | 60 represented | 31 | 2 short |
| Perpetual bonds | 100 voting shares | 51 | 22 short |
| Voluntary reorganisation | 100 voting shares | 75 | 46 short |

[Try the comparison](docs/index.html#company). The [model](KzLaw/Meetings.lean) also separates a repeat meeting from the first. For the ordinary repeat route the default is 40%. A charter reduction to 15% requires at least 10,000 shareholders. A separate branch for a reorganised and re-registered investment privatisation fund counts 500 holders. An absentee-only meeting without quorum has no repeat under the model. The model uses fractions for charter thresholds. It treats a missing special threshold as the ordinary default only when the user has established that no reduction applies.

The voting register and the total shareholder count are separate inputs. With 9,999 voting holders and 10,000 shareholders overall, 1,500 represented shares out of 10,000 meet a 15% charter threshold but fall short at 15.1%. The preference-share calculation separately tracks shares placed less repurchases. For a rights restriction, a positive overall vote alone is insufficient. Cumulative director elections and exceptions requiring other voting weights are left for separate treatment.

## What if the board cannot reach a decision?

Compare [Article 73 in Russian](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2003/Z030000415_.md#L2095) and [in Kazakh](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2003/Z030000415_.md#L2102). Read the lack of sufficient board votes as an independent trigger in both paragraphs 2 and 3. The first test uses disinterested votes and the second uses all voting shares. The model applies a strict majority to each group. Other readings of the conditions or priority between provisions could resolve the overlap.

Assume a transaction with an interested party, several holders, full attendance and one ordinary share per person. All cast their votes. Assume no major transaction, board-approved standard terms or applicable holding-group exception. Of 100 shares, 40 belong to disinterested voters.

| Yes from disinterested group | Yes from other group | Paragraph 2 | Paragraph 3 |
| ---: | ---: | --- | --- |
| 25 | 0 | 25 of 40 passes | 25 of 100 fails |
| 19 | 35 | 19 of 40 fails | 54 of 100 passes |

[Try either example](docs/index.html#deal). The [proof of can_diverge](KzLaw/DealVotes.lean) establishes that a separating ballot allocation exists exactly when both groups are nonempty. It is a statement about two arithmetic tests. The model does not conclude that a particular real transaction is invalid.

Articles 68, 70, 71, 73 and 74 inform the scope checks. The size screen uses 25% thresholds for property and for certain securities transactions with different denominators. The 50% asset rule does not transfer to the securities count. The caller must establish the valuation, appropriate aggregation, affiliation and legal exceptions before applying the tests. Major transactions with an interest and single-owner decisions return separate routes.

## How to reproduce the checks

The [300 source passages](results/ballot_sources.csv) come from a case-insensitive search for three Russian word stems in parsed text across the core acts. [The mapping](tools/ballot_map.txt) gives separate, manually selected thresholds and denominators. The generator rejects changes to the ordered source stream until the mapping is reviewed. Source hashes apply to parsed text after removing markup. Original files and physical line numbers are included.

- [247 threshold tests](results/ballot_rules.csv) come from 227 passages across 57 acts. The other 73 hits include 26 procedural references, 19 contextual mentions, 17 unresolved voting bases and 11 definitions or cross-references. This search misses rules expressed without the three stems.
- [66 worked-example sites](results/meeting_sites.csv) are separately anchored in Lean. The [28 article ranges](results/meeting_sources.csv) identify the Russian and Kazakh snapshots of 14 articles. The snapshots have different dates.
- [The ballot kernel](KzLaw/Kernel/Ballots.lean) proves the integer thresholds and checks the supplied denominator type. It leaves the translation from text to predicates open for review. In particular a majority test alone does not implement any casting vote or tie rule.
- [The comparison](results/ballot_checks.json) checks 212,692 synthetic rows, including invalid inputs. Case counts measure the test grid. They cannot estimate how often a legal ambiguity occurs.

After following the [build instructions](README.md#reproduce), run `python3 tools/vote_cases.py` to export fresh Lean results and compare them with independent Python calculations. The complete regeneration includes both archives and checks the five Land Code passages against the second Russian archive. Individual browser calculators use JavaScript, with regression tests against the model examples.
