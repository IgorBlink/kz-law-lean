# A recount rule points to a deleted paragraph

[Compare the editions](docs/index.html#recount) · [Try a ballot](docs/index.html#ballotCheck) · [Explore exceptions](docs/index.html#carveouts)

## What changed on 1 July 2026

The election law directs the reader from Article 43(7-1) to paragraphs 1 and 2 for the timing of a recount. On 11 June, paragraph 2 still described a separate Senate procedure. On 1 July, the reference survived the deletion of the paragraph. Both languages show the same change.

| Source | Russian | Kazakh |
| --- | --- | --- |
| Article 43 on 11 June | [Before](https://old.adilet.zan.kz/rus/archive/docs/Z950002464_/11.06.2026) | [Before](https://old.adilet.zan.kz/kaz/archive/docs/Z950002464_/11.06.2026) |
| Act 305, Article 1, group 1, item 35 | [Delete paragraph 2](https://old.adilet.zan.kz/rus/docs/Z2600000305#z184) | [Delete paragraph 2](https://old.adilet.zan.kz/kaz/docs/Z2600000305#z185) |
| Same item | [Edit paragraph 7-1](https://old.adilet.zan.kz/rus/docs/Z2600000305#z190) | [Edit paragraph 7-1](https://old.adilet.zan.kz/kaz/docs/Z2600000305#z191) |
| Act 305, Article 2 | [Effective date](https://old.adilet.zan.kz/rus/docs/Z2600000305#z875) | [Effective date](https://old.adilet.zan.kz/kaz/docs/Z2600000305#z879) |
| Article 43 on 1 July | [Recount](https://old.adilet.zan.kz/rus/archive/docs/Z950002464_/01.07.2026#z1048) | [Recount](https://old.adilet.zan.kz/kaz/archive/docs/Z950002464_/01.07.2026#z414) |
| Article 43 in the later capture | [Removal](https://old.adilet.zan.kz/rus/docs/Z950002464_#z1024) · [Recount](https://old.adilet.zan.kz/rus/docs/Z950002464_#z1048) | [Removal](https://old.adilet.zan.kz/kaz/docs/Z950002464_#z690) · [Recount](https://old.adilet.zan.kz/kaz/docs/Z950002464_#z414) |

Act 305 removed the parenthetical about the Senate from the recount clause. The precise deletion leaves both paragraph numbers in place. The [source check](tools/recount_sources.py) reconstructs the change in both languages and checks [flag 33](results/citation_review.csv). This establishes a broken citation. Its legal effect remains open.

The archived Russian text already contains the change. The archived Kazakh text predates it. Comparing those undated lines in isolation would suggest a difference between languages. The [edit record](results/recount_edits.csv) compares the same two dates instead.

## What the examples decide

The [Lean model](KzLaw/ElectionCases.lean) covers selected conditions at 24 numbered positions. It assumes the facts and applicable edition have been independently established.

* [Article 43(1)](https://old.adilet.zan.kz/rus/docs/Z950002464_#z1023) starts the ordinary count at 20:00 local time. A valid change of schedule supplies a different closing time. Twelve hours from the ordinary start takes the count to 08:00 the next day. This calculation leaves the filing deadline open. The model tests a representative’s written request and the one-recount limit separately. Competence and timing are external inputs.
* Article 43(3-1) deals with excess standard ballots in a portable box. Given an excess, June covers all the ballots in the box. July specifies the relevant election. The [first replacement](https://old.adilet.zan.kz/rus/docs/Z2600000305#z186) and [second replacement](https://old.adilet.zan.kz/rus/docs/Z2600000305#z187) also explain the description of papers in the written record. The comparison set and the affected election must be supplied.
* In [Article 43(5)(3)](https://old.adilet.zan.kz/rus/docs/Z950002464_#z1043), several candidate marks can trigger invalidity. Elections to other local self-government bodies have an exception. Maslikhats fall outside it. Independent grounds include a missing commission signature, pencil marks and unclear voter intent. A separate [ban on corrections](https://old.adilet.zan.kz/rus/docs/Z950002464_#z1021) leaves the classification of a particular correction open.
* A [disputed ballot decision](https://old.adilet.zan.kz/rus/docs/Z950002464_#z1047) needs more than half the full commission. Four of eight votes fall short. Five suffice for this threshold.
* A single-contest worksheet assumes one paper per voter. Ten extracted papers with one invalid paper leave nine participants for the example. With two votes against all, totals of five and six candidate marks can pass the simplified multi-choice checks. The same totals fail a single-choice check. These checks omit reconciliation across contests, spoiled papers, seat limits and the voter roll.

## How far the automated check reaches

The [parser](tools/carveouts.py) found 6,229 occurrences of three Russian exception markers in numbered positions across 263 acts. It recorded [3,281 proposed readings](results/carveouts.csv) at 3,065 positions in 237 acts and set aside [2,948 markers](results/carveout_review.csv). The inner marker in the ballot example is also recorded as a deferred independent reading. Matching numbered Kazakh lines exist for 2,653 readings. An address match does not establish equivalence.

The [kernel](KzLaw/Kernel/Carveout.lean) takes evidence for and against each input separately. A basis survives when it is established and the exception is ruled out. For a nested exception, the same operation applies to the outer exception first. Missing and conflicting facts remain distinct. The interpreter checks the entry key and requires confirmation of scope. Each generated proof checks its position against the parsed act. Human interpretation, parsing, source capture and effective dates remain outside those proofs.

[Independent checks](tools/check_carveouts.py) compare normalized Unicode offsets, hashes and all marker locations. Each reading has 64 evidence combinations. For each combination the checker also tests an unconfirmed scope and a mismatched key. The [test suite](tools/test_carveouts.py) covers held cases, edits and coverage.

The [source ledger](results/recount_sources.csv) contains 150 locations across the two languages and several editions. The offline build checks the pinned archive and reuses recorded hashes for web-only material. To check saved Adilet pages again, run `python3 tools/recount_sources.py "$LAW" "$PAGES"` with each page named `<edition>-<language>.html`. Use the two act identifiers and the two dates in the ledger as editions and `rus` or `kaz` as the language. No raw pages ship with the project.
