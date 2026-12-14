# Rebuild Job Opener

Opens the reconstruction job for a mitigation job that converted, in one step. Ask in a chat, and it also lists
the converted mitigation jobs that still have no rebuild job.

## Why

The rebuild job is where most of the revenue is, and it starts with retyping: the customer, the address, the
claim, the referrer, the number. Or it does not start at all, because nobody remembered. This skill copies
what carries over, adds the rebuild team, links the two jobs, and shows what is waiting whenever you ask.

## What it does

- For one mitigation job: checks it has no linked rebuild job, reads it, checks it converted (by its status),
  and shows the rebuild job it would open: same customer, address, insurance, referrer and salesperson, the
  rebuild project manager at that office, the mitigation job's number with MIT swapped for REB (25-0417-MIT
  becomes 25-0417-REB), and the link back. It opens it after your yes.
- When you ask: lists the converted mitigation jobs with no rebuild job, by office, oldest first, and the
  rebuild jobs at the same address that are not linked. It offers to open each one.
- Names what Albi's job create cannot copy, such as the adjuster and other contacts, so you add them by hand.

## What it never does

- Open a job without your yes. It never runs on its own.
- Open a second rebuild job: it reads the links right before the preview, and again after your yes.
- Change the mitigation job.
- Guess whether the loss is covered: it copies the mitigation job's answer and asks you to confirm.

## Who it is for

The production lead or office manager who hands mitigation work to the rebuild team.

## When it runs

In a chat, when you ask: for one job, or for the waiting list.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects; View staff to pick the rebuild team; Create projects with write consent on the connection |

## What it asks you

No setup. At the first ask in each chat, it reads your company live from Albi and picks by name the
mitigation job types, the rebuild type, and the status from which a job counts as converted. It says them in
one line, and you can change any of them for that chat.

- Which company, only when your sign-in reaches several. Once per chat.
- The rebuild type or the converted status, only when no name fits.
- Which job, when Albi search finds two that fit.
- Which waiting jobs to open. "No rebuild for this one" takes a job off the list.
- Before it opens a job, one screen: covered as on the mitigation job, right? The number, or Albi's next one.
  The team. Copy the salesperson and the referral source? Open it?
- A value Albi needs that the mitigation job lacks: the property type, the office or the referral source.

The impact block counts 20 minutes a job at $35 an hour.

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

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). There is no setup. After installing,
name a converted job to open its rebuild, or ask which ones are waiting.
