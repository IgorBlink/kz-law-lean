# Which number did the amendment mean?

[Compare six warnings](docs/index.html#numbering) · [Search the amendment index](docs/index.html#changes) · [Try a cargo sale](docs/index.html#cargo)

The Russian [shipping amendment](https://old.adilet.zan.kz/rus/docs/Z1900000249#z194) asks for item 1-1. Its [quotation](https://old.adilet.zan.kz/rus/docs/Z1900000249#z195) starts with 1. In the [Kazakh version](https://old.adilet.zan.kz/kaz/docs/Z1900000249#z190) the request and quotation both use 1-1. The two archived versions of the Merchant Shipping Act place the new definition at 1-1, after the existing definition of a shipping accident at 1. In each language the definition matches the quotation once the item number is removed.

## Six groups held for review

These six groups reached a recognized instruction and then failed the number check. They are a subset of all skipped quotations. The scanner preserves the original wording and leaves every affected group unapplied.

| Subject | What the comparison shows | Evidence from Adilet |
| --- | --- | --- |
| Electricity | The instruction lists 16 through 22. A later act deletes paragraphs 6, 9 and 10. Counting from the original directive, those are items 17, 20 and 21. The remaining numbers agree. | [Instruction](https://old.adilet.zan.kz/rus/docs/Z1200000025#z122), [deletion](https://old.adilet.zan.kz/rus/docs/Z1500000394#z81), [Kazakh deletion](https://old.adilet.zan.kz/kaz/docs/Z1500000394#z406) |
| Trade | The dated rule explains the gap at point 2-3. The example retains original paragraphs 21–23 from January 2018 through December 2025 and paragraphs 24–26 beginning January 2026. Earlier dates return no result. | [Date rule](https://old.adilet.zan.kz/rus/docs/Z1500000364#z92), [notice](https://old.adilet.zan.kz/rus/docs/Z1500000364#z122), [Kazakh notice](https://old.adilet.zan.kz/kaz/docs/Z1500000364#z193) |
| Doctoral students | The Russian request says 19-2 and its quotation says 19-1. Both Kazakh numbers are 19-1. The later definition at 28 has changed wording. | [Russian](https://old.adilet.zan.kz/rus/docs/Z1500000398#z413), [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z1500000398#z374) |
| Administrative offences | Both versions request 64 and print 65 in Article 804(1). The role appears at 65 in the archive with changed wording. | [Russian](https://old.adilet.zan.kz/rus/docs/Z1700000127#z1485), [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z1700000127#z1423) |
| Shipping | Only the Russian quotation repeats 1. The archived definitions use 1-1 in both languages. | [Russian definitions](https://old.adilet.zan.kz/rus/docs/Z020000284_#z1004), [Kazakh definitions](https://old.adilet.zan.kz/kaz/docs/Z020000284_#z1069) |
| Insurance | Both requests list 18-4 and 22. Both quotations print 18-3 and 22. The first definition matches the one archived at 18-3. | [Russian](https://old.adilet.zan.kz/rus/docs/Z2200000138#z419), [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z2200000138#z420), [destination](https://old.adilet.zan.kz/rus/docs/Z000000126_#z463) |

[Number checks](results/number_checks.csv) record the first mismatch per group. [Bilingual labels](results/insertion_labels.csv) show the requested and printed sequences. [Source locations](results/insertion_sources.csv) bind 156 normalized lines to the LawCodex snapshot and the corresponding Adilet passages. The reviewer checks both languages against the saved pages when recording the evidence. The offline rebuild compares the archive to those recorded hashes. A discrepancy in published wording does not establish its cause, validity or legal effect.

## How far does the scan reach?

The [inventory](results/amendment_inventory.csv) covers 1,384 acts classified as amendments in the project. The [scanner](tools/insertions.py) finds 42,093 numbered quotation openings in their Russian files. Of these, 17,180 belong to accepted groups. A quotation can contain several explicitly named items. This yields [21,460 operations](results/insertions.csv) from 612 amending acts, comprising 10,129 additions and 11,331 replacements at 18,811 addresses across 243 target acts.

The [24,913 deferred openings](results/insertion_hold.csv) include 18,375 without an identified target, 4,697 without a supported instruction and 1,697 outside the recognized section. The other reasons are unclear boundaries (109), compound text (17), incomplete groups (12) and number mismatches (6). The scan omits other forms of amendment, such as word substitutions without a numbered quotation. The counts measure this grammar in this archive.

| Result | Edits |
| --- | ---: |
| Complete normalized block matches | 11,326 |
| Different opening | 5,327 |
| Same opening, later lines diverge | 338 |
| Archived block is a shorter prefix | 246 |
| Archived block extends the quotation | 91 |
| Item or article missing | 2,226 |
| Item or article marked inactive | 1,896 |
| Multiple candidate items | 10 |

The comparison normalizes whitespace, Markdown escapes and quotation marks. It preserves the order of lines and subordinate items. A snapshot can contain later changes. For 1,667 edits, a later dated amendment to the same address supplies an exact match. The date ordering alone cannot establish when a change took effect.

One different-act match meets all of the following conditions. The assigned quotation differs, another group in the same amending act targets the same article and item in a different act, and that other quotation matches the whole observed block. [Edit 19744](docs/index.html#edit/19744) targets auditors. Its destination matches [edit 19745](docs/index.html#edit/19745) for carriers. [Compare the three lines in each language](PARALLEL.md). The search uses the same test for every row.

## What Lean checks

The [transition rules](KzLaw/Kernel/Insert.lean) require review of the specific instruction, an inclusive start and any exclusive end. Missing evidence withholds the change. An addition requires an absent item. A replacement requires a present one. The model treats addresses as independent entries, so changes at distinct addresses commute in this representation. It does not model renumbering descendants, priorities between acts or all interactions between dates.

The [generated batches](KzLaw/Insertions.lean) check structural validity. The [source checker](tools/check_insertions.py) rereads quotation ranges, reconstructs destination blocks from parsed lines and independently compares full strings across candidate acts. It compares 48,207 output rows with the [Lean export](tools/ExportInsertions.lean), including nine scenarios for each edit. The compiler cannot determine whether a legal interpretation is correct.

## A cargo sale with uncovered expenses

[Article 95 in Russian](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2002/Z020000284_.md#L2387-L2401) and [in Kazakh](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2002/Z020000284_.md#L2290-L2304) supply a separate worked example. The [Lean model](KzLaw/InsertionCases.lean) covers selected conditions for charges, security, warehouse notice, loss of a claim after delivery and recovery from cargo value. The applicable procedure, supporting documents and facts remain external inputs.

With proceeds of ₸105,000, charges of ₸100,000 and sale expenses of ₸10,000, the recipient receives zero. Gross proceeds cover the charges. The remaining ₸5,000 expense gap does not enter the charge shortfall in this reading of paragraph 5. The model leaves responsibility for those expenses unresolved. Its balance and shortfall properties hold over nonnegative whole amounts.

Only the five manually modeled paragraphs of Article 95 receive direct coverage here. Four already had narrower models. One gains its first model. Comparing an amendment with its destination gives that destination no automatic coverage credit.
