# Supplement and Rebuttal Drafter

An adjuster writes back: "why did you run dehumidifiers for five days", or cuts a line item. Give the skill
the job and the pushback. It pulls the dry log readings, equipment days, approved estimate, file names and
earlier emails from Albi, and writes the reply with the evidence laid out, one paragraph per disputed point,
with the file to attach. It saves the draft in your mailbox and logs a note on the job. You review, attach
and send.

## Why

The money is in the reply. Every cut line item that goes unanswered is revenue left on the table, and every
answer takes 45 minutes of pulling readings and dates out of Albi into an email. The evidence is already
there: daily readings, equipment in and out, the approved scope, the photos on file. This skill assembles it
in minutes, in a firm and factual tone, citing IICRC S500 and S520 by name where they apply.

## What it does

- Finds the job and reads the adjuster's pushback, from Albi, from your mailbox, or pasted.
- Lists each disputed point.
- Pulls only the evidence those points need: dry log readings, equipment days, the approved estimate's line
  items, the files on record, earlier emails.
- Writes the reply in the shape you chose at setup, one paragraph per point, naming the file to attach.
- Marks anything the tools did not return as `[NEEDS: …]` instead of guessing.
- Saves the draft to Gmail or Outlook after you approve what will be saved, or prints it.
- Logs one note on the job after a preview and a yes.
- Tracks the amount in dispute and whether the estimate rose after the draft.

## What it never does

- Send an email. Drafts only.
- State a reading, date or amount the tools did not return.
- Describe a photo. It names files to attach; it cannot read their contents.
- Quote a standard. It cites IICRC S500 and S520 by name only.
- Run with nobody present.

## Who it is for

Project managers and estimators who answer carriers.

## When it runs

On demand, once per pushback.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View all projects (`Permissions.Projects.ViewAllProjects`) for the job and dry log; View communications (`Permissions.Communications.View`) for the emails; View file manager (`Permissions.Projects.ViewFileManager`) for the file names; Manage financial (`Permissions.Projects.ManageFinancial`) for the estimate; View equipment (`Permissions.Equipment.View`) for the equipment days; write consent for the note |
| Mailbox | Gmail preferred, or Outlook, to read the adjuster's email and save the draft; without one you paste the email and it prints the draft |

A missing permission drops that evidence from the draft, and the draft says so. It never works around one.

## Setup asks you

- Which company, when your sign-in reaches several.
- The reply's shape: one paragraph per point, readings inline on drying disputes, an approved scope line.
- The title for the sign-off (default Project Manager), a sentence always in the reply (default none).
- Minutes a draft used to take by hand (default 45) and the hourly rate ($35); the average amount in dispute
  ($3,000), for the impact block.
- One real pushback to draft from, if you have one at hand.

## What a run looks like

```
Impact, this run
  Found: 3 disputed points; amount in dispute: not stated in the email
  Did:   1 draft saved to Gmail, 1 note logged
  Saved: 45 min ($26)

Impact since 2026-11-30 (14 drafts)
  Drafts: 14. Amount in dispute: $23,500 stated in 8 emails, plus about $18,000 estimated from your average
  for the 6 that named none (your own figure).
  Estimate higher than at draft time: 6 jobs, $17,400 more. Shown, not claimed as approval of the draft.
  Hours saved: 10.5 ($368)
```

## Against the standard

From *Restoration Millionaire*: the pushback's age against 48 business hours, the invoice's age against 30
days, touches so far against 7 to 15, and the documentation gaps the draft marks. The draft gains two lines you
can remove: an answer date inside one week, and "we get paid in thirty days". The logged note carries the next
touch, two business days out.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", then "draft a reply for the Jones job" with the adjuster's email.
