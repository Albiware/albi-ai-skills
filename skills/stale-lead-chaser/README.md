# Stale Lead Chaser

Finds the leads stuck too long in your follow-up statuses (waiting to schedule, estimate sent, waiting on
approval) and gets each one moving: a follow-up task to its owner, a customer email saved as a draft, and a
text ready to copy.

## Why

Most lost jobs are not lost to a competitor. They are lost to silence: the estimate went out, nobody called,
and the customer picked whoever called first. This skill reads how long each lead has waited against your own
Albi thresholds and puts the call on the right person's list with the words ready.

## What it does

- Reads the jobs in your chase statuses and finds the ones past the status's red threshold in Albi.
- For each one: the owner (project manager, salesperson or a role you pick), the last touch by a person (call
  or email, when and who), the estimate amount when you can see financials, and whether the customer wrote last.
- Creates one follow-up task per lead for its owner, saves a short customer email as a draft in your mailbox,
  and prints a text to copy. Each creation is previewed. It creates on its own only when you allowed that after
  a draft run.
- Posts the list by owner, oldest first, and tracks how many flagged leads were won or lost afterwards.

## What it never does

- Send an email or a text to a customer. Drafts and copy only.
- Change a job's status, staff or dates.
- Create a repeat. A lead with an open chase task gets no new task and no new draft.
- Work around a missing permission.

## Who it is for

Sales managers and office managers who own the lead pipeline, and the project managers and salespeople who
make the calls.

## When it runs

Every Monday at 07:00, on a schedule. Without a scheduler, say "run" on Monday. On demand any time.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects; View communications; View all tasks; Create tasks with write consent on the connection; View staff at setup; Manage project financial for the estimate amounts (optional) |
| Mailbox | Gmail or Outlook for the drafts; otherwise the email prints in chat |
| Delivery | Slack preferred; Teams or Gmail; otherwise it prints in chat |

## Setup asks you

- The chase statuses (pre-picked from your workflow) and how long a lead may sit where Albi has no threshold.
- Who owns a lead, the task type, due in how many business days (1), and when to chase again (7 days).
- The list's shape, the email's tone, and the impact figures (10 minutes a lead, $35 an hour).
- After the draft run: may the scheduled run create the tasks or save the drafts on its own? Default no.

## What a run looks like

```
Impact, this run
  Found: 12 stale leads, $61,300 in estimates waiting (3 with no estimate visible)
  Did:   12 tasks created, 10 email drafts saved, 12 texts ready
  Saved: 2.0 hours ($70)
```

Every task it creates starts with `[Albi AI: stale-lead-chaser]`, so you can find them in Albi.

## Against the standard

From *Restoration Millionaire*: the weekly review of leads by source, and the closing rate by source. The book
gives no number for these, so they print as advice. How long a lead may wait is your own Albi setting, and the
email, text and call on every stale lead are this skill's own practice.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", check the draft run, then schedule it for Monday morning.
