# Which paragraph 2?

[Try six examples](docs/index.html#affiliates) · [Browse repeated addresses](docs/index.html#duplicates) · [Check the 13 citations](results/occurrence_refs.csv)

Article 12-1 of Kazakhstan’s law on limited and additional liability partnerships contains two paragraphs numbered 2. The [first](https://old.adilet.zan.kz/rus/docs/Z980000220_#z149) introduces eleven categories of affiliates. The [second](https://old.adilet.zan.kz/rus/docs/Z980000220_#z161) defines control. Both numbers also appear in [Kazakh](https://old.adilet.zan.kz/kaz/docs/Z980000220_#z79) [at the corresponding places](https://old.adilet.zan.kz/kaz/docs/Z980000220_#z91) and in the [first](https://old.adilet.zan.kz/rus/docs/Z1100000524#z1265) and [second](https://old.adilet.zan.kz/rus/docs/Z1100000524#z1277) occurrences in the original amendment.

[Microfinance Article 7](https://old.adilet.zan.kz/rus/docs/Z1200000056#z3206) cites the number twice. [Debt collection Article 4](https://old.adilet.zan.kz/rus/docs/Z1700000062#z551) cites it three times inside one point. This gives [five physical mentions](results/affiliate_mentions.csv) in three distinct reference records. The reference register identifies a repeated number. The intended meaning still needs interpretation.

## Test the distinction

Suppose all you know is that someone is a participant. Item 1 supports a listed affiliation. The supplied facts say nothing about the ability to determine decisions. Conversely, a person able to determine decisions satisfies the second definition, but that fact alone supplies no specific listed role in this example. Point 1 provides a further general definition. The [Lean model](KzLaw/Affiliates.lean) tests all three independently. A negative answer means the supplied facts did not establish the condition.

The examples assume natural persons for kinship and officers. Each supplied relationship concerns a qualifying person or entity in the stated category. Item 10 takes a verified combined holding in one entity. Of 1,000 voting units, 99 fall short and 100 meet the numerical test. The entity must fall within one of the eight specified categories. Inputs about other persons, indirect rights, public supervision and other laws require independent evidence. No ownership graph is inferred. The model makes no determination about a real person.

## What repeats in the index?

| Address pattern | Groups |
| --- | ---: |
| Different introductory lines | 562 |
| Shared introduction | 6 |
| Incomplete context | 2 |
| Repeated point number | 1 |
| Total | 571 |

There are [1,233 occurrences](results/occurrences.csv) in 169 articles of 78 acts. Most come from lists that restart their numbering. A separate archive yielded one exact line in the matched article for 817 occurrences and several matches for 71. There were 31 without an exact match in the matched article and 314 for which no counterpart article was located. The archive comparison covers individual lines.

The [kernel](KzLaw/Kernel/Occurrences.lean) enumerates every live index at a supplied path within the indexed article. The [generated certificates](KzLaw/OccurrenceData) compare the candidate lists against that enumeration. A suggestion requires exactly one surviving candidate. Without a cue, an ambiguous address stays open.

* Tax Code Articles 303 and 757 explicitly name row 13 of a table. Only [one candidate](docs/index.html#duplicate/224) has that row in the immediately following table.
* Article 16-1 of Act Z950002198_ explicitly refers to the first part of Article 16. Only [one candidate](docs/index.html#duplicate/259) belongs to the opening list.

These three suggestions depend on the supplied source interpretation. Ten references have no suggestion. All thirteen keep their original status, separate from the 75 citation flags. No number here counts legal contradictions.

## Audit trail

The parser recovered Civil Code Article 147 and Constitutional Court Articles 23 and 29 from combined chapter headings. It distinguished numbered notes, a quoted provision and a wrapped reference. The text of all 200,578 parsed lines is unchanged. Position assignments changed for 52 lines. Two false positions disappeared and 46 other positions left the repeated category. Existing proof input order was preserved and newly recovered matches appended.

The corrected index contains 21,180 article records and 148,713 numbered positions. Of 143,214 positions without an exclusion marker, 80,083 have at least one partial model, 61,898 have none and 1,233 have repeated addresses. The twelve manually modelled positions in Article 12-1 include six that previously had a different partial model. Both paragraphs numbered 2 remain in the repeated category.

The [offline rebuild](tools/rebuild.sh) checks [86 passage digests](tools/occurrence_evidence.json). To repeat the live-source comparison, save the HTML for each recorded act and language from https://old.adilet.zan.kz/{language}/docs/{act} as {act}-{language}.html, then run the following commands from the repository.

```sh
python3 tools/occurrence_sources.py "$LAW" --pages "$PAGES"
python3 tools/check_occurrences.py
```

The first command checks the normalized text after removing markup and collapsing whitespace. The second compares Lean and Python for 936 holdings, 6,656 sets of facts and 45 selector cases. Text alignment, the legal reading of each cue and the currency of the source editions remain external to Lean.
