# Rebuild Job Opener

Opens the reconstruction job for a mitigation job that converted, in one step, and lists every Monday the
converted mitigation jobs that still have no rebuild job.

## Why

The rebuild job is where most of the revenue is, and it starts with retyping: the customer, the address, the
claim, the referrer, the number. Or it does not start at all, because nobody remembered. This skill copies
what carries over, adds the rebuild team, links the two jobs, and keeps a Monday list of what is waiting.

## What it does

- For one mitigation job: checks it has no linked rebuild job, reads it, checks it converted (your status, or
  a signed reconstruction contract), and shows the rebuild job it would open: same customer, address,
  insurance, referrer and salesperson, the rebuild team for that office, your job number pattern
  (25-0417-MIT becomes 25-0417-REB), and the link back. It opens it after your yes.
- Every Monday: lists the converted mitigation jobs with no rebuild job, by office, oldest first, and the
  rebuild jobs at the same address that are not linked. In a chat it offers to open each one.
- Names what Albi's job create cannot copy, such as the adjuster and other contacts, so you add them by hand.

## What it never does

- Open a job without your yes. A scheduled run only lists.
- Open a second rebuild job: it reads the links right before the preview.
- Change the mitigation job.
- Guess whether the loss is covered: it copies the mitigation job's answer and asks you to confirm.

## Who it is for

The production lead or office manager who hands mitigation work to the rebuild team.

## When it runs

On demand for one job. The waiting list every Monday 06:30; without a scheduler, say "run" on Monday.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects; View project file manager (for the signed-contract rule); View staff at setup; Create projects with write consent on the connection |
| Delivery | Slack preferred; Teams or Gmail; otherwise it prints in chat |

## Setup asks you

- The mitigation job types and the rebuild type; what "converted" means (a status, a signed contract, or either).
- The rebuild team per office; whether to copy the salesperson and the referral source; labels.
- Your job number pattern (it finds one from your linked jobs and asks); whether the list includes closed
  mitigation jobs (no).
- The list's shape, and the impact figures (20 minutes a job, $35 an hour).

## What a run looks like

```
Impact, this run
  Found: 4 converted mitigation jobs with no rebuild job; 1 rebuild job not linked
  Did:   2 rebuild jobs opened and linked
  Saved: 40 min ($23)
```

## Against the standard

From *Restoration Millionaire*: the hand-off from mitigation to rebuild as a written job-flow step, and
reconstruction work in progress on the weekly scorecard. The book gives no number here, so these print as advice.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", check the draft run, then schedule the Monday list.
