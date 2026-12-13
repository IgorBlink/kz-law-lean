# When does a provision start?

[Browse 459 date rules](docs/index.html#starts) · [Try the court schedule](docs/index.html#start/281) · [Compare two publication dates](docs/index.html#start/111)

## Two items in the same paragraph start a year apart

[Article 67](https://old.adilet.zan.kz/rus/docs/Z2200000153#z518) of the Constitutional Court law gives the general rule and two sets of exceptions. The [Kazakh text](https://old.adilet.zan.kz/kaz/docs/Z2200000153#z518) lists the exceptions before the general delay. The [publication record](https://old.adilet.zan.kz/rus/docs/Z2200000153/info) lists both newspapers and the electronic register on 7 November 2022. Using that date, 8 November is day one and 17 November is day ten.

| Rule | Example | Calculated start |
| --- | --- | --- |
| General delay of ten full calendar days | [General rule](docs/index.html#start/281) | 18 November 2022 |
| First set of exceptions | [Article 44(4), item 7](docs/index.html#start/305) | 1 January 2023 |
| Second set of exceptions | [Article 44(4), item 6](docs/index.html#start/335) | 1 January 2024 |

### Four later exclusions

[Act 305](https://old.adilet.zan.kz/rus/docs/Z2600000305#z617) removed items 5 and 6 of Article 44(4) on 1 July 2026. It also removed [item 4 of Article 47(2)](https://old.adilet.zan.kz/rus/docs/Z2600000305#z644) and [Article 47(3)](https://old.adilet.zan.kz/rus/docs/Z2600000305#z647). The [Kazakh text](https://old.adilet.zan.kz/kaz/docs/Z2600000305#z621) records the same change to Article 44. The [target ledger](results/court_targets.csv) locates all 55 special targets in both saved language versions. Four have explicit exclusion notices. The other 51 have a matching location, which alone cannot settle their legal status.

Try 30 June and 1 July 2026 for [item 6](docs/index.html#start/335). The calculator treats 1 July as the first excluded day. The comparison does not infer continued legal effect for item 7.

The [parser](tools/parse.py) used to carry the most recent chapter number through a section heading. That attached Articles 66 and 67 to Chapter 10. The [Russian](https://old.adilet.zan.kz/rus/docs/Z2200000153#z513) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2200000153#z513) versions both place them in Section 3. Chapter 10 stops at Article 65. The new parser clears the chapter when a new section begins. The [boundary ledger](results/section_resets.csv) records 188 changed labels across eight acts. This correction leaves all 200,578 body lines and their indices unchanged.

## Why one archive lacks Article 66(3)

The Russian archive captures the law on [13 November 2025](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/konstitutsionnye-zakony/Z2200000153.md#L961) and the Kazakh archive on [18 August 2026](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/konstitutsiyalyq-zandar/Z2200000153.md#L1073). [Act 305, Article 1(6)(30)](https://old.adilet.zan.kz/rus/docs/Z2600000305#z696) added paragraph 3. The [commencement clause](https://old.adilet.zan.kz/rus/docs/Z2600000305#z875) places the addition on 1 July 2026. Both [Russian](https://old.adilet.zan.kz/rus/docs/Z2200000153#z574) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2200000153#z557) texts on the saved Adilet pages contain the addition.

[Try the sequence test](docs/index.html#petition). The new paragraph concerns petitions pending on 1 July. It specifies consideration after the applicants bring them into conformity with the Constitution. The test takes the timing and alignment as facts. Missing evidence stays unresolved. The model leaves the substantive outcome open. This later paragraph is outside the Russian snapshot denominator.

## Publication evidence

[Article 12 of the renewable energy law](https://old.adilet.zan.kz/rus/docs/Z090000165_) gives a delay of ten full calendar days after first official publication. Both [Russian](https://old.adilet.zan.kz/rus/docs/Z090000165_/info) and [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z090000165_/info) records show Egemen Qazaqstan on 15 July 2009 and Kazakhstanskaya Pravda on 16 July. If 15 July is used, the calculation gives 26 July. If 16 July is used, it gives 27 July. Only the result for 26 July differs. Picking a legally controlling publication requires further evidence about historical rules and actual publication. Different newspaper dates alone establish no contradiction.

For [commodity exchanges](docs/index.html#start/110) and [mediation](docs/index.html#start/123), the text specifies months. The engine requires the last day of the period separately. It never turns six months into a fixed number of days.

## Another staggered start

[Tax Code Article 848](https://old.adilet.zan.kz/rus/docs/K2500000214#z13200) sets 1 January 2026 as the general start. The [Kazakh text](https://old.adilet.zan.kz/kaz/docs/K2500000214#z13205) gives the same three stages. [Article 189](docs/index.html#start/40) starts on 1 July 2026 under the special clause. [Article 92](docs/index.html#start/41) and Chapter 90, Articles 790 through 797, have a start of 1 January 2027. Further transitional clauses require separate checks.

## Scope and verification

The [inventory](results/start_inventory.csv) covers all 313 structured acts. The [rule ledger](results/starts.csv) binds 207 existing conditional checks to their source locations and adds thirteen starts from alternative wording, split lines or a [merged paragraph](CLEMENCY.md). Six acts use a different counting convention and 87 lack a match. Of the 220 general starts, 80 have qualifications. The parser links 239 explicit targets across 43 acts. The [review queue](results/start_review.csv) has 72 unresolved passages. A zero in that column only describes the extraction run.

The [Lean kernel](KzLaw/Kernel/Starts.lean) requires the correct rule key and a confirmed review of scope. The key identifies the rule. It does not authenticate a user or establish that the review was correct. [Generated checks](KzLaw/StartData.lean) verify the article identities, paths, statuses and links to the prior clauses. [Examples and proofs](KzLaw/StartCases.lean) check dates and the transition. Human interpretation, the extraction of chapter membership and factual evidence stay outside the theorem statements. No automatic fallback applies the general start to a provision absent from the special list.

The 459 records cover 253 unique source locations. Of these, 92 numbered positions and 105 article-level positions gain their first model, under the time-window category. A reference to the start of an article gives no credit to its substantive rules. Timing alone cannot establish present legal effect.

```sh
lake build KzLaw.StartCases
python3 tools/check_starts.py
python3 -m unittest discover -s tools -p test_starts.py
```

The [independent comparisons](tools/check_starts.py) check 28,138 output rows. These include 459 rule and input combinations, 14,688 date cases, 12,474 petition cases, 385 court date checks and 132 publication comparisons. The [rebuild](tools/rebuild.sh) checks the local source archives against [pinned evidence](tools/start_evidence.json). The [evidence register](results/start_sources.csv) includes 68 rows. Of the 31 comparisons against archive lines, 30 match after normalization and one Kazakh clause differs only in spacing.

For an independent Adilet comparison run `python3 tools/start_sources.py "$LAW" "$PAGES"` with both languages for the six acts in the register. Name the files like `Z2200000153-rus.html`, `Z2200000153-kaz.html` and `Z2200000153-kaz-info.html`. Publication records are used for the court and three newspaper examples. Raw pages remain outside the repository.
