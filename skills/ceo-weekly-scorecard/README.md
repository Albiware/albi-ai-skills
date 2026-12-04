# CEO Weekly Scorecard

One page every Monday morning for the owner: jobs opened, sold and lost, invoiced and collected against your
target, the balance owed by age, the stuck jobs, who carries the most open jobs, and equipment out.

## Why

Owners usually learn the week's numbers late, from several reports, after the chance to act has passed. The
cash questions matter most: did we invoice what we approved, did the money come in, what has been owed for
over 90 days, which jobs have not moved. This skill reads every money job in Albi and prints one page before
the Monday meeting, built from the jobs themselves, so every total says how many jobs it counted.

## What it does

- Counts jobs opened, sold and lost for the week just ended.
- Totals invoiced and collected and compares them with the weekly target you set.
- Splits the balance owed by age (current, 30, 60, over 90) and, if you choose, carriers against customers.
- Lists stuck jobs, project manager load and equipment out.
- Compares the first full week with this one, so trends appear after a few runs.
- Delivers the page to a Slack channel or the owner's mailbox, or prints it in chat.

## What it never does

- Write anything in Albi. It never invoices, never closes, never changes a status.
- Treat a missing number as zero. It prints "not established".
- Hide a partial read. When a cap or a narrowed list left jobs out, every affected number says "partial".
- Send anything to a customer.

## Who it is for

The owner or general manager.

## When it runs

Every Monday at 05:30 local, on a schedule. Without a scheduler, say "run" on Monday morning. On demand for
any week.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects (`Permissions.Projects.ViewAllProjects`); Manage financial (`Permissions.Projects.ManageFinancial`) with write consent for the money lines; View equipment (`Permissions.Equipment.View`) for the equipment line, skipped without it |
| Delivery | Slack (one channel) preferred; Gmail to the owner; otherwise it prints in chat |
| Cash collected | Albi payments synced from your accounting; or a QuickBooks or NetSuite tool when connected |

## Setup asks you

- Whether the offices found are all of them.
- The shape of the page: sections, age buckets, carriers against customers, new jobs by line of work. It
  proposes a shape from what it finds in your Albi.
- The sold, lost and waiting-on-money statuses (pre-picked from your vocabulary).
- Weekly targets: invoiced (default $96,000), collected ($96,000), new jobs (10).
- Where to deliver, and the manual hours a scorecard used to take (default 4 h at $75), for the impact block.

## What a run looks like

```
Impact, this run
  Found: invoiced 8% under target; $68k owed for over 90 days; 5 stuck jobs
  Did:   1 scorecard
  Saved: 4 h ($300)

Impact since 2026-11-30 (8 weeks)
  Scorecards: 8; hours saved: 32 ($2,400)
  Trends, first full week against this one: collection rate 76% → 81%; over-90 balance $94k → $68k
```

## Against the standard

Printed before the impact block, from *Restoration Millionaire*: turn on receivables (30 days), invoice lag
(2 business days), open invoices with no touch in 48 business hours, invoices over 30 days, net income (aim 15
to 20%, under 10% is struggling), CAC by source and blended (10 to 20%, aim 15%, 90 days for a new source),
TPA share of new work (80% is too much), year-over-year growth, and the stuck jobs to verify and close. Red
rows come with the book's practice as the next step.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", then schedule it or say "run" on Mondays.
