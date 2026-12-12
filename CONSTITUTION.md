# Which text applies after a constitutional transition?

The two archive files are identified separately. The [new Constitution](https://adilet.zan.kz/rus/docs/K2600000000) supplies the July 1, 2026 transition under Article 94. The previous text has its own identifier and article numbers. The [Lean cases](KzLaw/Constitution.lean) follow topics across the two texts while keeping status, consent and applicability conditions separate.

A useful test involves [Article 3 of the Holidays Act](https://adilet.zan.kz/rus/docs/Z010000267_). [Act 306, Article 1(26)](https://adilet.zan.kz/rus/docs/Z2600000306) inserts a new fourth paragraph and removes the old ninth paragraph. Applying the insertion first and then deleting the new ninth paragraph would remove Capital Day on July 6. Resolving both addresses against the pre-edit list retains July 6 and replaces August 30 with March 15. The theorem `edits` demonstrates this failure mode in a naive amendment processor.

[Working-day calculations](CALENDAR.md) show the effect under two schedules. The [source ranges](results/constitution_sources.csv) and [original research notes](CONSTITUTION.ru.md) also document the split between archive file names and printed headings.
