# Which age matters?

[Age tests](docs/index.html#ages) · [Young scientists](docs/index.html#scientist) · [Pension calendar](docs/index.html#pensions) · [Lean proofs](KzLaw/AgeCases.lean)

## When did 40 become 44?

In the archived Science Act, [Article 30(2)](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2024/Z2400000103.md#L899) and two passages in [Article 31](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2024/Z2400000103.md#L923) each include age 40. Another archive has none of those three phrases. An amendment explains the difference.

[Act 321-VIII, Article 1(16)](https://old.adilet.zan.kz/rus/docs/Z2600000321#z165) adds [a definition](https://old.adilet.zan.kz/rus/docs/Z2400000103#z665) covering qualifying people through age 44 and removes the three earlier age phrases. The [Kazakh definition](https://old.adilet.zan.kz/kaz/docs/Z2400000103#z670) is also available. Replaying the [six deletions](results/scientist_edits.csv) reproduces the corresponding consolidated passages in both languages. The first newspaper publications were on [June 25, 2026](https://old.adilet.zan.kz/rus/docs/Z2600000321/info). These edits fall under the [general 60-day delay](https://old.adilet.zan.kz/rus/docs/Z2600000321#z366). Counting from June 26 gives August 25 as the first day after the delay.

| Same facts under both texts | Earlier age condition | Amended definition |
| --- | --- | --- |
| Age 44, ten qualifying years | Fails | Passes |
| Age 40, ten qualifying years and one month | Passes | Fails |
| Same, with one eligible month excluded | Passes | Passes |

Assume the earlier status requirement and the new scientific activity, results and implementation conditions are established. Service inputs are exact whole months. The deduction is verified overlap with care before a child reached three. Eligibility for the listed category alone cannot establish a housing or scholarship award. Housing has an independent three-year work test and a primary employer condition. Article 31 also describes other recipient groups.

## One day apart

The [ordinary age table](https://old.adilet.zan.kz/rus/docs/K2300000224#z2650) increases the threshold for women by six months on January 1, 2028. A person born on December 31, 1966 meets the age test at 61 on December 31, 2027. The person born the next day reaches the new threshold on July 1, 2028. Testing the first person again on January 1 also returns false. The [retest theorem](KzLaw/AgeCases.lean) illustrates why a current numerical cutoff cannot decide the effect of a previously met condition.

The examples use completed anniversary months and the final day of a shorter target month. This convention is explicit. The code does not determine legal treatment of a disputed birthday, accrued rights, transitional cases or actual payment dates.

The model separates the ordinary age test from residence and family routes, judicial exclusions, the particular basic pension route in Article 205(2), and [application and refusal rules](https://old.adilet.zan.kz/rus/docs/K2300000224#z2564). The [basic pension percentage](https://old.adilet.zan.kz/rus/docs/K2300000224#z2625) uses full credited years supplied independently. For 2026 it reaches its 118% cap at 34 years. For 2027 it reaches 120% at 35 years. The [proof](KzLaw/AgeCases.lean) shows the two schedules give different results precisely from 35 years. No credited service or individual entitlement is inferred.

## Scope and checks

* The [register](results/ages.csv) contains 740 tests on 657 lines in 105 acts, including 554 distinct numbered positions. Source dates vary. The [review file](results/age_review.csv) lists 472 lines with no supported test and six with repeated addresses. These are candidate lines and can include durations unrelated to age.
* There are 578 tests with one exact line match in the matched second article, four with several, six with different wording and 152 without a matched article. Three of the six text differences reflect the science amendment. This is a line comparison. Matching numbers alone cannot verify an entire provision.
* Each [age expression](KzLaw/Kernel/Age.lean) applies to one supplied age. The surrounding subject, relevant event, exceptions, polarity and legal consequence require separate interpretation. For 106 unqualified ranges the calculator compares excluding the upper birthday with including the whole upper age year. When they differ, the combined answer is unknown. Explicitly inclusive endpoints and “older than” use completed years under this model.
* Of the 313 newly covered numbered positions in 70 acts, 303 receive only an age label and ten have a manual model. Twelve previously covered positions now have a manual model. These categories count partial coverage.
* The [pension source check](results/pension_sources.csv) matches 75 of 78 normalized lines to saved Adilet passages. Two Kazakh lines change the term for an information system and one replaces a Latin character with a Cyrillic one. Both numerical schedules match. The 39 Russian lines each match the second archive. The [evidence file](tools/age_evidence.json) preserves the 106 official passage digests and publication record.

Run the [full build](README.md#reproduce) to check the pinned sources. For an independent comparison of Lean and Python, run `python3 tools/check_ages.py`. To repeat the additional HTML checks, save the Russian and Kazakh pages from `https://old.adilet.zan.kz/{lang}/docs/{act}` for K2300000224, Z2400000103 and Z2600000321 as `{act}-{lang}.html` using rus and kaz. Save the amendment’s Russian publication record as `info.html`. Then run `python3 tools/age_sources.py "$LAW" "$LEX" "$PAGES"`. Substantive interpretation and extraction are outside Lean.
