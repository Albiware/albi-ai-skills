# Lead Intake Agent

Turns a new lead into a job in Albi. Paste the call notes, a voicemail summary or the referral email from a
plumber, agent or adjuster. It checks Albi for the job and the people first, asks only what is missing, then
creates the customer, the job, a note with the original words and a first-call task, each after a preview.

## Why

A lead typed in a hurry is where the trouble starts: a second customer record, the wrong office, no referral
source, no first call on anyone's list. This skill opens the job the same way every time, in a few minutes,
and never twice.

## What it does

- Reads the lead and says it back: who called, the loss, the address, who sent them, the carrier and claim.
- Checks Albi first: open jobs at the address or for the customer, contacts by phone and email, the referrer.
  A possible match is shown, and you pick.
- Asks, on one screen, what the notes do not say. "Covered by insurance?" is asked every time.
- Creates what is new: the customer, the referrer if you want it added, the job (type by kind of loss, office
  by state or zip, the office's team, the referral source, the insurance), a note with the original words, and
  the first-call task to the project manager. Each one after its preview and your yes.
- Names what Albi's job create cannot take, such as the adjuster, so you add it by hand.

## What it never does

- Open a job, or create anything, without your yes. It never runs on its own.
- Pick between two possible matches, or guess whether the loss is covered.
- Write to the customer, send an email or a text.
- Work around a missing permission.

## Who it is for

Whoever takes the call or reads the referral email: the office manager, the intake coordinator, the owner
after hours.

## When it runs

On demand, for each new lead.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects; View contacts; View organizations; Create projects; Create contacts; Create organizations; View all tasks; Create tasks; View staff at setup; with write consent on the connection |
| Optional | Gmail or Outlook to read the referral email; Slack or Teams to tell the team |

## Setup asks you

- Whether the offices found are all of them, and which states or zip codes each takes.
- Which job type each kind of loss opens, and who goes on a new job in each office.
- The relationship types for a new customer and for each kind of referrer, the TPA sources, the first-call
  task and how many hours until it is due (2).
- The summary's shape, and the impact figures (15 minutes an intake, $35 an hour).

## What a run looks like

```
Impact, this run
  Found: no duplicate job; 1 look-alike contact shown and not used
  Did:   1 contact, 1 job, 1 note, 1 task created
  Saved: 15 min ($9)
```

Every note and task it creates starts with `[Albi AI: lead-intake-agent]`, so you can find them in Albi.

## Against the standard

From *Restoration Millionaire*: a referral source and referrer on every job (CAC and closing rate by source
depend on it), relationships beyond TPAs, and the first call inside your dispatch lead time. The book gives no
number this skill can check, so these print as advice.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", try it on one real lead, then use it for every new one.
