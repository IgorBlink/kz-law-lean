# Can a creditor collect the same debt twice?

[Change the numbers](docs/index.html#jointDebt) · [Browse liability and cost provisions](docs/index.html#obligations) · [Source checks](results/debt_sources.csv)

Three people owe ₸300,000. Under the equal-share default each starts with ₸100,000. With joint liability the creditor can ask one person for all ₸300,000. If ₸80,000 has been credited to the joint debt, the outstanding balance is ₸220,000, however many people the creditor asks.

Now start over. One joint debtor pays the whole ₸300,000. The creditor is satisfied. The paying debtor can seek reimbursement of ₸100,000 from each of the other two. If one reimburses just ₸40,000, the payer and the third debtor each bear half the ₸60,000 shortfall. Their final burdens are ₸130,000 each. Together the three bear ₸130,000 + ₸130,000 + ₸40,000 = ₸300,000.

## Which assumptions change the answer?

| Civil Code | Modeled question | Limit |
| --- | --- | --- |
| 286 · [Russian](https://old.adilet.zan.kz/rus/docs/K940001000_#z600) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K940001000_#z458) | What remains of one person's equal share? | Divisible money debt with several debtors and no overriding term or law. Credit only payments applied to this person's share. |
| 287(1–3) · [Russian](https://old.adilet.zan.kz/rus/docs/K940001000_#z602) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K940001000_#z323) | What could the creditor still demand from one joint debtor? | Joint liability established by law or agreement, or the business default with no override. All principal payments reduce the same balance. |
| 288 · [Russian](https://old.adilet.zan.kz/rus/docs/K940001000_#z606) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K940001000_#z324) | Can a secondary debtor face a claim? | Only when a law or term provides for it and a demand on the principal debtor remains unsatisfied. |
| 289(2) · [Russian](https://old.adilet.zan.kz/rus/docs/K940001000_#z1557) · [Kazakh](https://old.adilet.zan.kz/kaz/docs/K940001000_#z325) | How much does each co-debtor bear after one shortfall? | One person paid all the principal, shares start equal and exactly one other person's contribution is specified. |

The user confirms the legal basis, applicable date, parties and exceptions. The example covers one currency and whole units of input. It omits interest, enforcement, rounding rules, multiple creditors, set-off and allocation across debts. An invalid input or unknown basis leaves the result open. Read the official texts for the current law.

## What Lean proves

The [debt model](KzLaw/Kernel/Debt.lean) credits the smaller of a tender and the remaining balance. It proves by induction that any list of tenders credits exactly the smaller of total tenders and original principal. This shows why repeated demands do not multiply the modeled receipts. It says nothing about the treatment of any excess paid.

For principal D, n debtors and one contribution q between 0 and D/n, the remaining n − 1 people each bear (D − q)/(n − 1). Lean checks that this is the initial D/n plus one equal portion of the unpaid share. All fractions stay exact. The [examples](KzLaw/ObligationCases.lean) also check the six source addresses against this snapshot.

## How to read the wider index

The [scanner](tools/obligations.py) found 5,731 expressions in 299 acts. The [ledger](results/obligations.csv) keeps 3,297 proposed readings on costs and liability and 885 conditions from article text outside numbered units. The [review queue](results/obligation_review.csv) records the other 1,549, including multiple expressions in one sentence, unclear funding phrases and incomplete context.

The retained entries include 42 expressions from article notes. They occupy 2,680 numbered positions and 1,028 article locations across 294 acts. Of the numbered positions, 791 previously had no model. The unnumbered entries do not increase the numerator for numbered coverage. The 2,183 Kazakh line suggestions match by address and require separate review.

The [logic](KzLaw/Kernel/Obligation.lean) distinguishes a statement about liability from a statement about release from liability. A refused release alone leaves the liability question open. A budget contribution and a fee can coexist. Two opposite answers warrant comparison only if a reviewer establishes the same parties, predicate, time, facts and scope. A marker alone establishes neither a contradiction nor a legal outcome.

## Reproduce the checks

The [rebuild](tools/rebuild.sh) compares 4,182 Lean entries, 338 polarity comparisons and 5,600 debt cases against [Python](tools/check_obligations.py). It checks file hashes, original lines, markers and review decisions. Russian offsets are zero-based and exclude the end. Source lines are one-based.

The [source checker](tools/debt_sources.py) verifies 22 headings and paragraphs in each language against the pinned Civil Code files. It removes markup, normalizes spaces and equates Latin i with Cyrillic і for this comparison. To repeat the page check, save the linked Adilet pages as `K940001000_-rus.html` and `K940001000_-kaz.html` in a separate folder. Run `python3 tools/debt_sources.py /path/to/LawCodex/kz /path/to/pages`. A later edition or changed markup may differ. The offline check uses recorded paragraph hashes and locations. No official pages are bundled.
