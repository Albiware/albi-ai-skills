# Ask Albi

Ask a question about any job, person, date, balance or contact, and get the answer from live Albi data, with
a source line. Ask for a small change, see the preview, say yes, done.

## Why

Most questions in a restoration office are small: "what is going on with the Jones job", "did they pay",
"who is free tomorrow". Each one costs someone a trip into Albi, or an interruption to the person who knows.
Ask Albi answers where the team already talks, from the same data, and makes the small changes that follow a
question: a note, a task for Ben, a logged call, a date move.

## What it does

- Answers questions about jobs, people, schedule dates, money and contacts.
- Resolves every name through Albi search. It never guesses an id, and it shows both hits when two match.
- Makes small changes on request: a note, a task, a contact, a logged call, a date change, a staff change, a
  new job. Each change is previewed and saved only after a yes.
- Ends every answer with a source line and an impact block.

## What it never does

- Change a job status, close or reopen a job, delete anything.
- Touch an estimate, work order, invoice or payment. It says who does that in Albi and offers a task instead.
- Write to a customer or send an email.
- Save anything with nobody present.

## Who it is for

Everyone on the team. Each person sees and does exactly what they can in Albi.

## When it runs

On demand, in a chat channel where the team mentions it, or in your assistant's chat.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | Whatever you already hold. Money questions need Manage financial (`Permissions.Projects.ManageFinancial`). Changes need write consent on the connection. |
| Chat tool | Slack preferred; Microsoft Teams works with a confirmation per send; without either it answers in the assistant's chat |
| Accounting | QuickBooks or NetSuite to confirm a payment; without one it uses Albi's synced figures |
| Calendar | Google Calendar or Outlook to put a date on a calendar when asked; without one it tells you the date |

## Setup asks you

- Which company, when your sign-in reaches several. Whether the offices found are all of them.
- Your accounting system, only when Albi shows none.
- For each action with no tool connected: connect the preferred tool, or use the fallback.
- Minutes an answer saves you (default 4) and the office hourly rate (default $35), for the impact block.

## What a run looks like

```
You:  what is going on with the Jones job?
Albi: 412 Oak St, water, Drying since Nov 26. 3 air movers and 1 dehumidifier out. Last note Nov 29 by
      Ben: "readings down, pull Monday". Balance owed $4,120, invoice sent Nov 20.
      Source: Albi, project 2045, read 2026-12-01 09:12.
```

```
Impact, today
  Answered: 7 questions, 2 changes saved
  Saved: 7 × 4 min = 28 min ($16 at $35/h)
```

## Against the standard

When an answer touches a number outside the book's practice, Ask Albi adds one line and an offer: an invoice
past 30 days or untouched for 48 business hours, a completed job with no invoice after 2 business days, a
partner with no touch in 30 days, or a job idle past the stalled days you set. Company-wide questions go to
the CEO Weekly Scorecard.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", then just ask.
