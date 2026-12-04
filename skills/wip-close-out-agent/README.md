# WIP and Close-Out Agent

Every Monday, three lists for the production lead: jobs with approved work not yet invoiced and how much,
jobs running under their margin, and jobs that cannot close and why. It is the list they walk into the
production meeting with.

## Why

Approved work that is not invoiced is cash sitting in the field. Jobs under margin are found at close-out,
when it is too late. Jobs that cannot close wait on a missing document, equipment still out, or an invoice
still owed, and nobody has one list of them. Albi has all of this per job. This skill reads every open job in
your work-in-progress statuses, sorts by dollars, and posts the three lists before the Monday meeting.

## What it does

- Reads every open job in the WIP statuses you chose, in full.
- Lists approved work not yet invoiced, above your thresholds (default $500 and 10%).
- Lists jobs running under your margin floor (default 30%).
- Lists jobs that cannot close, with the blocker: missing documents, equipment out, an invoice still owed.
- Confirms the largest open balances in QuickBooks or NetSuite when one is connected.
- Checks what moved on the jobs flagged last week: invoiced since, closed since.
- Posts the lists to Slack, emails the production lead, or prints them in chat.

## What it never does

- Invoice, close or change a status. The post says who does what in Albi.
- Treat a missing amount as zero. It prints "not established".
- Hide a partial read. When a cap or a narrowed list left jobs out, every total says "partial" and the post
  says how many jobs were read.
- Write anything in Albi, on a schedule or on demand.

## Who it is for

The production lead or operations manager.

## When it runs

Every Monday at 06:00 local, on a schedule. Without a scheduler, say "run" on Monday. On demand for an
office, a status or one job.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects (`Permissions.Projects.ViewAllProjects`); Manage project financial (`Permissions.Projects.ManageFinancial`) with write consent; View project file manager (`Permissions.Projects.ViewFileManager`) |
| Delivery | Slack preferred; Gmail to the production lead; otherwise it prints in chat |
| Accounting | QuickBooks or NetSuite to confirm a payment Albi has not synced yet; without one it uses Albi's synced figures |

Without the financial permission it posts only the close-blocker list and says why.

## Setup asks you

- Which company, when your sign-in reaches several. Whether the offices found are all of them.
- Your accounting system, only when Albi shows no QuickBooks or Xero link.
- The shape of the Monday post: "Owed by age" buckets, a reconstruction line, an office split, a "Moved since
  last week" section.
- The WIP statuses (pre-picked), whether to read all jobs or a cap, the unbilled thresholds, the margin floor.
- Where to post, and the impact figures: hours per week by hand (2 h at $75), cost of money (10% a year).

## What a run looks like

```
Impact, this run
  Found: $38,400 unbilled on 7 jobs; 3 jobs under margin; 5 jobs blocked
  Did:   1 post
  Saved: 2 h ($150)

Impact since 2026-11-30 (8 runs)
  Unbilled found: $212,000; invoiced after the flag: $147,000 of $212,000 (69%)
  Blocked jobs flagged: 31; closed after the flag: 19
  Hours saved: 16 ($1,200)
```

## Against the standard

From *Restoration Millionaire*: jobs completed but not invoiced after 2 business days, open invoices with no
touch in 48 business hours, invoices over 30 days, turn on receivables against 30 days, self-pay jobs that
started with no 10 to 25% deposit, and the stalled jobs past your own days-in-status line to verify and close.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", then schedule it or say "run" on Mondays.
