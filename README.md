# Kazakhstan’s laws in Lean 4

**Can a computer tell when a law points to a provision that isn’t there?** This project checks citations, dates, amounts and selected legal rules against two archives of Kazakhstan’s legislation.

[Eight days in February](TREATIES.md) The Russian VAT ratification clause says 10 February. The Kazakh clause and both attached execution lines say 18 February. [Test what changes](docs/index.html#vatAgreement) or [browse 1,164 treaty records](docs/index.html#treaties).

[What if the whole article is in the heading?](docs/index.html#headingRules) Compare 35 standalone headings and [check the 1993 budget](docs/index.html#headingCase/22).

[Where did Article 15 go?](CLEMENCY.md) A 1996 amnesty law has five reduction articles. Its timing rule lists four. [Compare three laws](docs/index.html#clemency) and [see how one paragraph hid an entire article](docs/index.html#historicCase/109).

[Can one debtor owe the whole balance?](OBLIGATIONS.md) [Change the payments](docs/index.html#jointDebt) to compare the creditor’s claim and the paying debtor’s claim. [Explore 4,182 readings](docs/index.html#obligations) on liability, costs and conditions.

[Did changing 9 to 7 fix the reference?](TRIGGERS.md) Both versions name paragraph 7 after the amendment. [Compare the two destinations](docs/index.html#microfinance), then try the experience test.

[When does consent matter?](docs/index.html#consent) Compare five Labour Code provisions and [inspect 17,513 conditions](docs/index.html#triggers) in 288 acts.

[Why do three references lead to two removed articles?](GROUPED.md) The same amendment introduced the insurance list and removed two of its destinations. [Trace the 15 references](docs/index.html#citationGroup/6641), [browse 10,072 groups](docs/index.html#citationGroups) or [test a land code exception](docs/index.html#citationGroup/17).

[Do the same 13 provisions apply to trainees?](PROCEDURES.md) In Article 11(9) of the Law on Law Enforcement Service, the Russian text says yes and the Kazakh text says no. [Trace both versions](docs/index.html#trainees), [test seven limits](docs/index.html#verbLimits) or [explore 15,302 procedural readings](docs/index.html#procedures).

[Why does the recount rule still cite a deleted paragraph?](CARVEOUTS.md) Follow the [two editions of Article 43](docs/index.html#recount), [test a ballot](docs/index.html#ballotCheck) or [explore 3,281 exception readings](docs/index.html#carveouts).

[Can an amount be negative?](docs/index.html#signedVAT) Eight Tax Code passages share a phrase with a restriction on advance payments. Follow the amounts through the proportional VAT formula, including the case with no sales.

[Can a nonmember chair a mutual insurance society?](MODALITIES.md) Changing the position of one negative can change the answer. [Try the voting rule](docs/index.html#mutual), [compare three election limits](docs/index.html#rotation) or [explore 4,413 local readings](docs/index.html#modalities).

[Follow 21,460 amendments](INSERTIONS.md) across 243 acts. The Russian shipping amendment asks for item 1-1 and prints item 1. [Compare six cases](docs/index.html#numbering), [trace the passenger wording in the auditors’ law](docs/index.html#edit/19744) or [try a cargo sale](docs/index.html#cargo).

Start with [the 75 citations flagged for review](results/review_en.csv), [the coverage map](results/coverage_en.csv) or [the Labour Code questions](results/labour_en.csv). To use the interactive report, clone the repository and open [docs/index.html](docs/index.html) in a browser. No server or network connection is needed. English is the default. Source passages retain their original language.

[Why does the auditors’ insurance law mention passengers?](PARALLEL.md) In the Russian text, all three lines of Article 4(3) match the neighboring amendment for carriers. The Kazakh paragraph matches the auditors’ amendment. [Compare the objectives](docs/index.html#insurance) or [explore 483 shared passages](docs/index.html#sharedText).

[What does “and/or” change?](docs/index.html#conjunction) Test 1,321 pairs of terms in 148 acts, including [a crew appointment](docs/index.html#pairTest/630). Only 481 of those positions gain a first partial model.

[Two adjacent items start a year apart](STARTS.md). Article 44(4) of the Constitutional Court law assigns different start dates to items 6 and 7 through Article 67. Item 6 was later removed. [Check 458 date rules](docs/index.html#starts).

[Which item 7 disappeared?](EDITIONS.md) Three clauses drop a reference to one document. A second item 7 survives. A parser fix also recovers 41 references in nine acts. [Try the date comparison](docs/index.html#editions).

[Compare the bank reporting rules](PARENTS.md). The commencement clause of Order 718 is numbered 4 in Russian and 3 in Kazakh. Both give the same start date. [Test an amount](docs/index.html#reporting) or [explore 4,650 numbered lists](docs/index.html#parents).

[Try the vehicle fee calculator](MCI.md). All 118 special car numbers carry the same surcharge for identical letters. [Compare the 2022 index values](docs/index.html#indices/2022) and explore 3,128 source expressions.

[Trace two overlapping budget tables](TRANSFERS.md). Adding two minimums again would inflate a three-year plan by ₸297.8 billion. The printed totals reconcile. [Compare the annexes](docs/index.html#spending/2027/0) or [follow regional transfers](docs/index.html#transfers/2028) for 24 years.

[Check identity documents](FILINGS.md). A birth certificate has five express exceptions, while a separate clause still requires an identification number. Try [twelve document types](docs/index.html#identity) or [explore 114 lists](docs/index.html#filings) across 57 acts.

[Compare seven payment schedules](PAYMENTS.md). On the same ₸50,000 payment the priority order changes the allocation to an existing penalty by ₸8,000. [Try the amounts](docs/index.html#priority/newBank) or [look up the three repeal dates](docs/index.html#bank) for the former banking law. Coverage preserves historical positions.

[Follow the 75 flagged citations](CITATIONS.md). Four refer to text changed on May 20, 2026. Two others point to a housing provision with no numbered list. [Compare the dates](docs/index.html#revision) or [try the owners’ vote](docs/index.html#housing). The [review table](results/citation_review.csv) preserves the original flag numbers.

[Compare the financial ombudsman dates](OMBUDSMAN.md) to see how a later amendment resolved two overlapping start dates. Open the viewer at `#ombudsman` to check individual paragraph numbers or try a complaint scenario.

[Compare three bilingual percentage differences](PERCENTAGES.md). In the Railway Transport Act the two published conditions point in opposite directions at 75%. For the pension fund the two rates differ by a factor of ten, and a common cap can make the amounts equal. The [interactive examples](docs/index.html#percent) use exact arithmetic.

[Compare the mentoring provisions](CARE.md) to see why the definition and the exclusion list give different answers in isolation. The [interactive comparison](docs/index.html#care) also shows an amendment reflected in only one of two archive captures with the same date. Explore [1,249 more conditional definitions](docs/index.html#restrictions) and test how the scope of a phrase changes the result.

[Compare the VAT registration triggers](VAT.md). A transaction for ₸1 million can take annual turnover from ₸43 million to ₸44 million. Does the size of the transaction matter, or the total after it? Try the [VAT example](docs/index.html#vat) and explore [2,094 signed list items](docs/index.html#scopes).

[Which paragraph 2?](OCCURRENCES.md) Five passages cite Article 12-1 of the Partnerships Act. The list of affiliates and the definition of control both carry the same number. [Try the examples](docs/index.html#affiliates) or [search all 571 repeated addresses](docs/index.html#duplicates).

[Explore 740 age tests](AGES.md) across 105 acts. Try the [young scientist comparison](docs/index.html#scientist) and [pension age calendar](docs/index.html#pensions).

## Three results you can check

### Where is subpoint 3?

Article 510(3) of the [Tax Code](https://www.gov.kz/org/kgd-akmola/documents/details/1084149?lang=ru) points to subpoint 3 of Article 439(1). In the September 10, 2026 snapshot the target contains unnumbered paragraphs. Both articles are present. The numbered path is missing.

```lean
theorem tax510 :
    K2500000214.«a510».live "3" = true ∧
    K2500000214.«a439».live "1" = true ∧
    K2500000214.«a439».has "1/3" = false := by decide +kernel
```

[Read the proof](KzLaw/Checks.lean) and [check the archived text](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/kodeksy/K2500000214.md). That theorem establishes a fact about the parsed structure. A reader still needs to check the printed numbering and the applicable edition.

### Two budget figures differ by ₸400 billion

In the 2012 plan for the Ministry of Emergency Situations, the [Russian table](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/ru/zakony/2010/Z1000000357.md#L1264) gives ₸49,165,673,000. The [Kazakh table](https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/kk/zandar/2010/Z1000000357.md#L1282) gives ₸449,165,673,000. Nine programmes in each table sum to the lower amount. The group total gives the same answer when the other two ministries are subtracted.

This is a discrepancy between archived budget tables. Actual expenditure cannot be inferred from it. [Reproduce the calculation](BUDGETS.md).

### Does the deadline fall on Monday or Tuesday?

Suppose an employment contract ends on Wednesday, August 26, 2026. Article 113(4) allows three working days for final settlement. The [published work calendar](https://www.gov.kz/org/enbek/documents/details/932608?lang=ru) treats August 31 as a day off. Applying [Act 306](https://adilet.zan.kz/rus/docs/Z2600000306) from July 1 changes the result.

| Assumed schedule | Published calendar | Applying the July change |
| --- | --- | --- |
| Monday to Friday | September 1 | August 31 |
| Monday to Saturday | August 29 | August 29 |

[Lean checks](KzLaw/Kernel/WorkCalendar.lean) the two calendars over the whole year. [The wage model](KzLaw/Wages.lean) connects the example to the payment rule. A shift roster or special rule needs its own facts. [Inspect the assumptions and results](CALENDAR.md).

## What changes between Tax Code versions?

For 100 litres of pure alcohol equivalent in Article 537, row 8 gives ₸280,500 using the Russian text and ₸285,000 using the Kazakh text. In row 10 the direction reverses. The [table comparison](TAX.md) traces both figures and two other issues to their sources. Try the [English calculators](docs/index.html#tax) locally.

## Which votes count?

A nine-member land commission has six members present and four yes votes. That clears a majority of those present and falls one vote short of a majority of the whole commission. [Compare both readings of Article 43](VOTING.md) and try the [voting explorer](docs/index.html#votes) in a local copy.

The same report compares two voting bases in Article 73 of the Joint-Stock Companies Act. For a transaction involving an interested party, the outcome can go either way depending on whose votes count. The proof identifies when the arithmetic diverges. The legal interpretation remains open.

[247 threshold tests](results/ballot_rules.csv) cover portions of 227 passages in 57 acts. The [review file](results/ballot_sources.csv) also records the 73 search hits left without a threshold.

## When does an article stop counting?

Nine articles have matching end dates in both language snapshots. The old parser classified eight as active and missed the ninth. The new [source review](HISTORY.md) also traces 118 sentences stored as headings with no separate body. Try the [historical example](docs/index.html#amnesty) locally to see why the choice of measurement date matters.

## How much is formalised?

The archives have different capture dates. Neither the union of their identifiers nor the core set is a census of all law in force.

| Scope | Count | What the number means |
| --- | ---: | --- |
| Archive identifiers | 3,778 | Includes amendments, other versions and secondary-only records |
| Acts with article structures | 313 | Parsed article and provision addresses |
| Treaty records checked separately | 1,164 | 1,160 with a direction recognized in at least one language |
| Articles | 21,180 | Includes articles marked as excluded |
| Numbered positions | 148,713 | Of these, 5,499 are marked as excluded |
| Remaining positions | 143,214 | Denominator for direct coverage |
| With at least one partial model | 116,921 | Includes the narrower categories below |
| Repeated addresses | 1,233 | Each occurrence has its own index |
| Without a direct model | 25,060 | No direct rule in the current model |
| Definitions with conditions | 3,820 | Includes conditional readings of trailing clauses |
| Age condition only | 296 | Positions with a numerical age test as their main model |
| Percentage expression only | 289 | Additional positions with a comparison or rate |
| With a manual model of some part | 1,538 | Includes hand-checked fragments of provisions |

**A complete formalisation is still open.** A position may have a model for one condition, reference or amount while most of its meaning remains unresolved. The [coverage categories](results/coverage.json) assign one label per numbered position to avoid double counting. Unnumbered paragraphs have no separate place in this denominator.

[Review the new list rules](ENUMERATIONS.md) covering 18,522 items under 4,297 leads. Confirm each suggested interpretation against the linked text.

## Explore the evidence

| Question | Evidence |
| --- | --- |
| What happens when two employment rules apply together? | [340 questions and 770 rules](results/labour_en.csv), [Lean models](KzLaw/Labour) |
| Can the same newspaper issue have two publication dates? | [Eight conflicting groups](results/print_conflicts.csv), [how dates are checked](POWERS.md) |
| Which authority adopts a rule and whose consent is needed? | [22,626 dependencies](results/dependencies.csv), [teacher pay](KzLaw/Teachers.lean) |
| How do two versions of the Constitution affect an amendment? | [Transition and numbering](CONSTITUTION.md) |
| What happens at the personal bankruptcy threshold? | [A ₸200 discrepancy](GROUNDS.md) |
| Where are the rule conditions and exceptions? | [Conditions](results/gates.csv), [sanctions](results/sanctions.csv), [time limits](results/deadlines.csv) |
| Can an act be located in the second archive? | [Source index](results/source_index.csv), [address checks](KzLaw/Kernel/Addresses.lean) |

The 75 citation flags cover 41 articles. They include 31 possible hierarchy mismatches, 31 targets marked as excluded, 10 missing units, two missing articles and one numbering gap. A flag is a review request. In the Labour Code models, two combinations give conflicting outputs and three give gaps. Applicability, exceptions, edition choice and the translation of prose into predicates all matter.

## Reproduce

Use the Lean version in [lean-toolchain](lean-toolchain) and Python 3.10 or newer. The first command may download the pinned compiler through elan.

```sh
lake build
bash tools/audit.sh
python3 tools/test.py
python3 tools/standalone.py Kazakhstan-Law-in-Lean.html
```

The tests that need the source archives are skipped when their inputs are absent. The [audit](tools/audit.sh) checks for proof shortcuts and inspects the axiom dependencies of 4,564 theorems. The accepted standard axioms are `propext`, `Classical.choice` and `Quot.sound`. The language parsers, archive capture and legal interpretation remain outside the Lean kernel.

To regenerate the data in a clean checkout, use the exact source revisions below. The archives stay in the ignored `data/` directory. The optional external captures are documented separately in [CALENDAR.md](CALENDAR.md) and [POWERS.md](POWERS.md).

```sh
git clone https://github.com/LawCodex/kz data/law
git -C data/law checkout --detach 9f09e0847651bbee25e5ffb88db2cc112ab3c5d4
git clone https://github.com/lexifina/kazakhstan-law data/lex
git -C data/lex checkout --detach 2c50249bf73b75efd94902e7e641f8d0b2831c7b
bash tools/rebuild.sh data/law data/lex
git diff --exit-code
```

For browser checks, use Node with Playwright and Chromium. Run `node tools/check_english.cjs`. Set `CHROMIUM_PATH` if using a local Chrome executable. The original [Russian research notes](README.ru.md) and [Russian viewer](docs/ru.html) remain available, including additional specialist screens.

## Sources and use

This is independent research. Verify the official text, effective date and facts before relying on a result. [Adilet](https://adilet.zan.kz/eng) is the official legal information system. The two source snapshots are [LawCodex/kz](https://github.com/LawCodex/kz/tree/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4) and [lexifina/kazakhstan-law](https://github.com/lexifina/kazakhstan-law/tree/2c50249bf73b75efd94902e7e641f8d0b2831c7b). English labels are editorial aids. This project is neither an official publication nor legal advice.

Kazakhstan’s [Copyright Act, Article 8](https://www.gov.kz/org/adilet-bko/documents/details/477104?lang=ru) excludes official documents and their official translations from copyright protection. [Article 37 of the Law on Legal Acts](https://www.gov.kz/org/maslihat-karaganda-shahtinsk/documents/details/1066824?lang=ru) allows unofficial publication after official publication. Separate editorial materials and software can have their own rights.

`Logic/Kernel`, parts of `KzLaw/Kernel/Basic.lean` and `tools/audit.sh` are based on [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) under [CC0 1.0](https://github.com/lexifina/lean-us-law/blob/main/LICENSE). No new licence has been selected for original contributions.

To report an issue, include the act ID, article, paragraph, edition date and a reproducible example. Keep private information out of reports.
