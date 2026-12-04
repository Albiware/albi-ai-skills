# Referral Ghost Tracker

Finds the referral partners (plumbers, agents, adjusters, property managers) that have gone quiet or are
sending fewer jobs, tells the salesperson who owns each one with the last logged touch, and logs the call
when the rep reports it.

## Why

Referral partners drift away quietly. A plumber who sent two jobs a month starts sending one, then none, and
nobody notices until the quarter is short. The data to catch it is already in Albi: every job carries its
referral source, and every touch is logged. This skill compares the last 90 days with the 90 days before,
flags the drop, and gives each rep a short list with the last time anyone reached out.

## What it does

- Lists the referral partners that are companies in Albi, by the partner types you chose.
- Counts the jobs each one referred in the last 90 days against the 90 days before. Only jobs where the
  partner is the referrer count, not jobs where it is the carrier, adjuster, customer or a subcontractor. A
  mitigation job and its rebuild at one address count once, and lost jobs are shown apart.
- Skips the partners on your skip list (old accounts, "do not use" records, carrier head offices).
- Flags the quiet ones (none now, some before) and the dropping ones (down by half or more, your threshold).
- Reads the last call, visit or lunch logged on the partner or any of its contacts. Auto-logged emails do not
  count as a touch.
- Over 300 partners, it checks 300 a run in name order and the rest on the next runs, with last week's flagged
  partners every time, and says which part it read.
- Sends one message per salesperson, through Slack DM, Gmail or in chat, with a fallback owner for partners
  nobody owns.
- On "log: called Mike at ABC Plumbing", logs that activity in Albi after a preview and a yes.
- Tracks which flagged partners sent a new job after the flag, and the revenue of those jobs when the
  financial permission is held.

## What it never does

- Email or text a referral partner. The rep does that.
- Log anything on a scheduled run. Logging happens only when a rep reports a touch, with a person present.
- Guess between two partners with the same name. It shows both.
- Watch a partner stored only as a person with no company. It says so in the post.

## Who it is for

Sales reps and the sales manager.

## When it runs

Every Monday at 07:30 local, on a schedule. Without a scheduler, say "run" on Monday. On demand any time.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | View organizations (`Permissions.Organizations.View`); View communications (`Permissions.Communications.View`) to read the touches; Edit activities (`Permissions.Activities.Edit`) with write consent, to log the call |
| Delivery | Slack DM preferred; Gmail, one email per rep; otherwise it prints in chat |

## Setup asks you

- Which company, when your sign-in reaches several. Whether the offices found are all of them.
- The shape of the rep's message: a line per partner type, dollars each partner sent, oldest touch first.
- The referral partner types to watch (pre-picked from your vocabulary).
- How many partners to check (default all), the drop threshold (default half or more), the fallback owner.
- The impact figures: revenue per referred job (default $8,000), margin (40%), hours per week (1.5 h at $35).

## What a run looks like

```
Impact, this run
  Found: 4 of 212 partners quiet or dropping. Their last 90 active days sent 12 jobs: about $96,000 a year at
         that pace (12 × $8,000, your own figure). A reference, not revenue lost.
  Did:   3 messages sent, 0 touches logged yet
  Saved: 1.5 h ($53)
```

## Against the standard

From *Restoration Millionaire*: touches per salesperson per week against the CIRCLS rotation (15 partners a
day, 75 a week, every partner once a month), partners not touched in 30 days, TPA share of new work (80% is
too much), and referral CAC (10 to 20%, aim 15%) when you give it the monthly spend. Quiet partners get the
CIRCLS advice: identify what they care about, relieve one pain point, close the loop.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", then schedule it or say "run" on Mondays.
