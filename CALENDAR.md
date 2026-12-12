# Working days, final pay and the 2026 calendar

The [published calendar](https://www.gov.kz/org/enbek/documents/details/932608?lang=ru) carries the Constitution Day holiday from Sunday, August 30 to Monday, August 31. The [amending law](https://adilet.zan.kz/rus/docs/Z2600000306), Article 1(26), adds March 15 and removes August 30. Its general effective date is July 1, 2026. The model applies each version only to dates during its own period. March 15 had already passed when the new rule took effect.

The distinction matters even if no one works on Sunday. In the scenario using the July change, August 30 is still a Sunday but no longer generates a substitute day off.

| Working days in 2026 | Published | With July change | Only day changing working status |
| --- | ---: | ---: | --- |
| Monday to Friday | 246 | 247 | August 31 |
| Monday to Saturday | 298 | 299 | August 31 |

[WorkCalendar.lean](KzLaw/Kernel/WorkCalendar.lean) proves all four counts, the unique day of difference and the rule for allocating days off. A weekday holiday consumes no substitute day. A holiday on a weekend creates one substitute day, used on the next available working day. This also handles multiple holidays in March. January 7 and May 27 are separate days off in the 2026 model. These assumptions describe two standard schedules. Shift work, local exceptions, retroactive changes and additional employer arrangements require separate information.

## Two different starting events

Under [Labour Code Articles 13, 61, 84 and 113](https://adilet.zan.kz/rus/docs/K1500000414), the model starts counting the next day. The final payment and the employee's copy of the employer act have separate clocks. Assume termination on August 26 and issue of the act on August 27.

| Five-day week | Counted working days after termination | Payment due | Copy delivered or dispatched by |
| --- | --- | --- | --- |
| Published plan | Aug 27, Aug 28, Sep 1 | Sep 1 | Sep 2 |
| July change | Aug 27, Aug 28, Aug 31 | Aug 31 | Sep 1 |

A September 1 payment in this example is one calendar day late under the second calculation and on time under the first. The example does not decide any person's entitlement. The model of ordinary monthly pay separately handles the contractual date, the limit in the first ten days of the next month and payment before a non-working day.

[Wages.lean](KzLaw/Wages.lean) also checks the required fields in a pay statement and the late-payment period from the day after the deadline through the payment day. Its illustrative fraction uses 1.25 times the base rate on the payment day. The caller supplies the rate in basis points and the annual denominator. No rounding method is inferred. A change in the amount outstanding requires separate intervals.

## What the sweep measures

[1,886 working-day upper bounds](results/work_windows.csv) in 167 acts have 26 distinct lengths. Each was tested from each day of 2026 for two schedules. The hypothetical comparison always starts counting the next day. For five-day schedules, 24,001 of the clause and start-date combinations have two known but different endpoints. For six-day schedules there are 20,057. Multiple clauses can encode the same duration. The model makes no claim that the Labour Code determines the calendar for other acts.

Each `outside` column counts cases where at least one endpoint requires data beyond the supplied year. Each `largest` column measures the biggest difference in calendar days among known endpoints. [Daily states](results/work_days.csv) include the most recent working day on or before each date, where available.

## Reproduction

The rebuild compares 1,460 daily states and 37,960 working-day endpoints exported by Lean with an independent Python calculation. [Source ranges](results/work_sources.csv) cover both language snapshots. [Production plan inputs](tools/production_plan.json) contain selected values and SHA-256 hashes of normalised paragraphs, indexed from zero with inclusive endpoints. The live page can change. To repeat the optional page comparison, supply a saved copy of that page as an extra argument.

```sh
python3 tools/work_days.py data/law /path/to/work-plan-2026.html
```
