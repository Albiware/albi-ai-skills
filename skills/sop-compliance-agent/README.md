# SOP Compliance Agent

Tell it your steps once: which task every job needs at each stage. Every morning it checks every open job,
creates the steps that are missing as Albi tasks (once you allow it), and posts what is overdue by person,
which jobs moved stage with steps still open, and which jobs sit too long in one stage.

## Why

Every restoration company has a standard operating procedure. Most of it lives in a document or in the
owner's head, and it holds until the week gets busy. Then the moisture map is skipped, the customer
walkthrough is never scheduled, and the job moves to Production with the scope unsigned. Project managers
spend an hour a day chasing. This skill turns the SOP into tasks on every job, every morning, and reports who
is behind, without a meeting.

## What it does

- Reads every open job in the stages you chose and their tasks.
- Finds the steps missing for each job's current stage, per your SOP table.
- Creates the missing steps as Albi tasks, assigned by role, with a due date. When nobody on the job holds
  that role, the step goes to the person you named at setup, or is listed for you. Each creation is previewed.
  It creates on its own only when you allowed that at setup, after seeing a draft run.
- Builds the morning report: overdue steps by person, jobs that moved stage with steps still open, jobs
  sitting past your red line in one stage.
- Posts the report to Slack, emails each person, or prints it in chat.
- Tracks how many steps were done on time since the first run.

## What it never does

- Change a stage, a date or staff. Close anything.
- Create a duplicate. An open task of the same type on the job, made by anyone or by Albi's own workflow,
  counts as done. At setup it shows which steps your team already makes, so you can drop them.
- Touch the jobs you mark as waiting on purpose (a payment plan, waiting on the mortgage company). They get no
  steps and are not reported as stuck.
- Create tasks on a job it cannot fully see. It skips the job and says so.
- Work around a missing permission. Without Create tasks it runs in report-only mode and says so.

## Who it is for

Production managers and project managers.

## When it runs

Every day at 06:30 local, on a schedule. Without a scheduler, say "run" each morning. On demand for one
stage or one job.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects (`Permissions.Projects.ViewAllProjects`); View tasks (`Permissions.Tasks.View`); Create tasks (`Permissions.Tasks.Create`) with write consent on the connection |
| Delivery | Slack preferred; Gmail to each person; otherwise it prints in chat |

## Setup asks you

- Whether the offices found are all of them.
- The report shape: an office split, a reconstruction section, the three longest-sitting jobs with the red
  line.
- The steps per stage: task type, the role it goes to, due days (default 1). Which job types are covered
  (default all).
- The due date for a late step (default tomorrow 09:00) or the original.
- Where to post, and the impact figures: hours a project manager spends chasing (1 h a day), the cost of a
  missed step ($1,500), the hourly rate ($35).
- After the draft run: may the morning run create these tasks on its own? Default no.

## What a run looks like

```
Impact, this run
  Found: 6 missing steps, 5 overdue steps, 3 jobs sitting too long
  Did:   6 steps created
  Saved: 3 PMs × 1 h = 3 h ($105)

Impact since 2026-11-30 (20 runs on 20 days)
  Steps created: 118; done on time: 91 (77%)
  Jobs that moved with no open step: 46 of 58 (79%)
  Hours saved: 60 ($2,100)
```

Every task it creates starts with `[Albi AI: sop-compliance-agent]`, so you can find them in Albi.

## Against the standard

From *Restoration Millionaire*: SOP steps done on time, company-wide and per person, against the book's 80%;
jobs sitting too long to verify and close; two default SOP rows at completion (send the invoice within 2
business days; follow up every 48 business hours until paid); and, at setup, the book's note that its own
water SOP checks moisture on day 3 or 4, not daily.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", answer the SOP table, check the draft run, then schedule it or say "run" each morning.
