# Why two paragraphs had two start dates

The September 2026 archive of Act 259-VIII lists paragraphs 78 and 136 of Article 1(25)(19) under both 1 July 2026 and 1 January 2027. The later amendment leaves both on the July list. [Compare all 222 lines](results/ombudsman.csv) or open the [offline explorer](docs/index.html#ombudsman).

| Evidence | July list in this subpoint | January list | In both |
| --- | --- | --- | --- |
| [Kazakh capture, 4 July](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2026/Z2600000259.md#L7397-L7403) | 5, 13–28, 78 | 40–220 | 78 |
| [Russian capture, 7 September](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2026/Z2600000259.md#L7393-L7403) | 5, 13–28, 78, 136 | 40–220 | 78, 136 |
| [After the second edit, 21 October](https://adilet.zan.kz/rus/docs/Z2600000352) | 5, 13–28, 78, 136 | 40–77, 79–135, 137–220 | None |

## What changed

[Act 352-VIII](https://adilet.zan.kz/kaz/docs/Z2600000352) made two edits in Article 1, point 31. Its third paragraph adds 136 to the early list. Article 2 assigns that edit a date of 30 June 2026, earlier than publication. Its fourth paragraph replaces the January range. The ordinary start for this edit is 21 October, after 60 full calendar days following 21 August, the first newspaper publication recorded in both languages. See [publication evidence](results/publication.csv) and [the date proof](KzLaw/VersionCases.lean).

These are two snapshots taken at different times. Their difference alone cannot establish a translation error or tell us which wording a reader could have known in June.

## What the numbers refer to

Count the introductory line and the chapter and article headings in [the insertion](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2026/Z2600000259.md#L2641-L3083). The line numbers and hashes in the CSV identify both language versions. A hash covers the exact UTF-8 Markdown line without its line ending.

* Paragraph 78 is the second paragraph of Article 15-29(5)(4). It mentions bank resolution within a longer test for candidates.
* Paragraph 136 is the fourth part of Article 15-30(5). It assigns the rules for operating the debt settlement platform to the regulator.
* Article 15-34 occupies paragraphs 221 and 222, beyond the January range. The model assigns the general rule to the 24 positions outside both lists. It computes 19 March 2026 from the recorded publication date of 17 January.

The [June Kazakh note](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2003/Z030000474_.md#L2378-L2388) mentions 1 June for Article 15-29. The [September Russian text](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2003/Z030000474_.md#L2480-L2498) specifies 1 July for the exception. Both later Adilet editions checked on 12 December 2026 give 1 July for the two individual exceptions and 1 January for the respective articles. See the [Kazakh text](https://adilet.zan.kz/kaz/docs/Z030000474_) and [Russian text](https://adilet.zan.kz/rus/docs/Z030000474_). An editorial note alone cannot establish a start date.

## Complaint scenarios

The [Lean model](KzLaw/Ombudsman.lean) uses the text inserted by Act 259. The September structural index has no numbered nodes for these rules. The separate model leaves the main coverage denominator unchanged.

Article 15-33(5) lists four reasons to decline review. New circumstances remove the repeat-filing ground. Another ground can still apply, such as the absence of written proof of prior contact. Article 15-33(12) separately lists eight reasons to terminate an ongoing review. For a supported decision the model gives a two-working-day notice period. Ground 3 expressly permits a new submission with the necessary materials. Grounds 5 and 6 permit a recommendation to the provider. Each permission depends on the ground cited in the decision.

The model assumes the user has assessed each factual condition, including jurisdiction and the meaning of new circumstances. It does not calculate the calendar date of notice or decide whether a complaint succeeds. This is a limited research model of the inserted text scheduled for January 2027.

## Verification

The normal [rebuild](tools/rebuild.sh) reads both pinned repositories. The secondary archive stores point 31 inside a file named `статья-019-5.md`. The [source checker](tools/ombudsman.py) verifies the heading, target, exact edits and commencement exception. The [independent checker](tools/check_ombudsman.py) compares Lean with all three date lists for positions 0 through 223, all 128 intake combinations, and all 256 review combinations with ten choices of ground including two invalid numbers.

For an optional online comparison, save the six public HTML pages at `https://old.adilet.zan.kz/{language}/docs/{identifier}` as `omb-{language}-{identifier}.html` in a local directory. Use `rus` and `kaz` for each of `Z2600000259`, `Z2600000352`, and `Z030000474_`. Run `python3 tools/ombudsman.py "$LAW" "$LEX" "$directory"`. It checks all 222 consecutive lines in each language after removing markup, whitespace, formatting characters and Markdown escapes. It also checks both edits, both start lists and both specific notes in each language. The public pages can change. No captures are needed for the offline build.
