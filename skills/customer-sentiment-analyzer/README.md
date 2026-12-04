# Customer Sentiment Analyzer

Every Monday it reads the emails and call summaries on jobs with news in the last 30 days, scores how each
customer sounds, and lists the five jobs trending negative with the exact words that worried it, so the
project manager calls before the customer posts the review.

## Why

Bad reviews rarely come without warning. The warning is in the customer's own emails and calls: "still
waiting", "nobody called me back", "I want to speak to the owner". Nobody has time to reread every thread on
every open job. This skill does, once a week, and hands each project manager the five customers to call
first, with the quote and the date, and whether a call task already exists.

## What it does

- Lists the open jobs with news in the look-back window (default 30 days).
- Reads each job's inbound emails and call summaries and scores only what came from the customer.
- Ranks the jobs and reports the top five with the words that drove each mark and the date.
- Says on how many jobs Albi holds any inbound email or call. Texts and cell phone calls are not in Albi, so a
  quiet job is reported as "not captured", never as happy.
- Over 100 open jobs, it reads 100 a run and the rest on the next runs, last week's flagged jobs first.
- Says whether an open call task already exists on the job.
- Checks last week's flags for a follow-up (an outbound call or email within two days).
- Posts the list to a Slack channel, DMs each project manager, emails it, or prints it in chat.

## What it never does

- Write a note or a task in Albi, or contact a customer. It reads only.
- Paraphrase a customer into something stronger. It quotes one sentence, with the date.
- Score staff emails, adjuster emails or internal notes. They are context only.
- Count Albi's own emails (invites, signature requests, no-reply notices) as a touch from your team.
- Claim it prevented a review. That line stays "not measured" until a reviews source exists.

## Who it is for

Project managers and whoever owns customer experience.

## When it runs

Every Monday at 07:00 local, on a schedule. Without a scheduler, say "run" on Monday. Also on demand, for a
period, an office or one project manager's jobs.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects (`Permissions.Projects.ViewAllProjects`); View communications (`Permissions.Communications.View`); View tasks (`Permissions.Tasks.View`), only for the "open call task" line |
| Delivery | Slack preferred; Gmail; otherwise it prints in chat |

## Setup asks you

- Whether the offices found are all of them.
- The shape of the post: a call list of five, a split by project manager, an unanswered section, a praise
  line.
- The job stages to watch (pre-picked from your vocabulary).
- Where to deliver.
- The words that always mean trouble (it comes with a default list).
- Hours per week this used to take (default 2 h at $35), for the impact block.

## What a run looks like

```
Impact, this run
  Found: 5 jobs trending negative, 2 with red flags
  Did:   1 post
  Saved: 2 h ($70)

Impact since 2026-11-30 (8 runs)
  Jobs flagged: 31; followed up within 2 days: 22 (an outbound call or email after the flag)
  Reviews prevented: not measured (no reviews source)
  Hours saved: 16 ($560)
```

## Against the standard

From *Restoration Millionaire*: open jobs with no outbound touch in 48 business hours, customer emails
unanswered for 48 business hours, agent-referred jobs trending negative (a bad claims experience is why
policyholders leave, so the agent hears first), and praise where the loop was never closed with the partner.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", then schedule it or say "run" on Mondays.
