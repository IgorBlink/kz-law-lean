# Authorities, dependencies and publication dates

## Two dates for the same newspaper issue

The official records of [Act 257](https://old.adilet.zan.kz/rus/docs/Z1400000257/info) and [Act 259](https://old.adilet.zan.kz/rus/docs/Z1400000259/info) refer to Egemen Qazaqstan issue 237 (28460). The first gives December 3, 2014. The second gives November 25, 2014, three days before the law’s date. The [Lean calculation](KzLaw/Kernel/Publication.lean) proves the eight-day difference and the impossibility of both being the single date of that issue. It does not establish the correct date.

The [imprint table](results/imprints.csv) has 5,495 mentions in 3,771 records. Of these, 5,369 mentions have one recognised valid date. The parser left 118 undated, seven with multiple candidates and one with an invalid day of 110 unresolved. Eight groups share an outlet, issue number and serial number but contain conflicting dates. [Review the groups](results/print_conflicts.csv).

For 802 instruments, the [general commencement clause](results/commencement.csv) and a recorded publication date permit a hypothetical calculation. For 357, the [result](results/publication.csv) depends on the publication chosen. The model keeps each source separate and checks the assumptions against the parsed fields. It cannot establish first official publication, editorial equivalence or the applicability of an exception.

## Which authority must act?

[The dependency register](results/dependencies.csv) has 22,620 matches in 9,770 articles across 299 acts. It identifies the start of a reference, the type of source or authority and the operation. The [model](KzLaw/Kernel/Powers.lean) requires separate evidence for scope, identity, legal basis or competence, and performance. There are nine tests and three input values for each of four facts, giving 729 combinations. A single supported dependency is insufficient to validate an entire act.

[Article 8 of the law on teachers](https://adilet.zan.kz/rus/docs/Z1900000293) separates approval by the education authority from consent by the labour authority. For temporary substitution at the main place of work, [Order 191, paragraph 9](https://adilet.zan.kz/rus/docs/V2000020622) distinguishes up to two consecutive months from a longer replacement. The latter invokes the general calculation from the first day. [Teachers.lean](KzLaw/Teachers.lean) models the boundary and selected monthly calculations.

The ordinary rebuild verifies the archived source ranges. For an additional comparison of the [pinned order passages](tools/power_hashes.json), save the two official language versions as `V2000020622-rus.html` and `V2000020622-kaz.html` in a separate directory. Pass its path as the second argument to `python3 tools/power_cases.py data/law /path/to/captures`. The original notes are [available separately](POWERS.ru.md).
