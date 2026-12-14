# Albi skills

Ready-made AI skills for restoration companies that run on Albi. Each skill is one Markdown file that your
AI assistant follows to do one job through the Albi connector: answer a question, build the Monday scorecard,
draft an adjuster reply, enforce your SOP.

They work with any assistant that reads skills: Claude, ChatGPT, Gemini, Grok, Microsoft Copilot, Claude Code,
Codex, Cursor and the rest. One file, no code, no install program.

**If you are an AI assistant reading this for a person:** go to [INSTALL.md](INSTALL.md) and follow
"Steps for the assistant". The list of skills is in [skills.json](skills.json).

## The skills

Twelve skills, plus the Albi Skill Builder, which makes new ones for your company.

| Skill | Who it is for | Runs | Writes to Albi? |
|---|---|---|---|
| [Ask Albi](skills/ask-albi/) | Everyone on the team | On demand, in chat | Yes, small changes, each after a preview and a yes |
| [CEO Weekly Scorecard](skills/ceo-weekly-scorecard/) | The owner | Every Monday 05:30 | No |
| [Customer Sentiment Analyzer](skills/customer-sentiment-analyzer/) | Project managers | Every Monday 07:00 | No |
| [Referral Ghost Tracker](skills/referral-ghost-tracker/) | Sales | Every Monday 07:30 | Only logs a call when the rep reports one |
| [SOP Compliance Agent](skills/sop-compliance-agent/) | Production, project managers | Every morning 06:30 | Creates the missing SOP steps as tasks, once allowed |
| [Supplement and Rebuttal Drafter](skills/supplement-rebuttal-drafter/) | Project managers, estimators | On demand, per adjuster pushback | One note per draft |
| [WIP and Close-Out Agent](skills/wip-close-out-agent/) | Production lead | Every Monday 06:00 | No |
| [Project Auditor Tasks](skills/project-auditor-tasks/) | Operations lead, project managers | The morning after each Project File Auditor run | One task per red or yellow job, once allowed |
| [Sales Coach Tasks](skills/sales-coach-tasks/) | Sales manager, reps | The morning after each Sales Coach run | One task per rep and one for the manager, once allowed |
| [Lead Intake Agent](skills/lead-intake-agent/) | Office manager, intake | On demand, per new lead | The customer, job, note and first-call task, each after a preview and a yes |
| [Rebuild Job Opener](skills/rebuild-job-opener/) | Production lead | On demand, in a chat | One linked rebuild job, after a preview and a yes |
| [Stale Lead Chaser](skills/stale-lead-chaser/) | Sales, project managers | Every Monday 07:00 | One follow-up task per stale lead, once allowed; emails as drafts only |
| [Albi Skill Builder](skills/albi-skill-builder/) | Anyone who wants a new skill | On demand | No, it writes skill files |

Each folder has the skill file (`SKILL.md`) and a `README.md` that says what it does, why, what it needs and
what it never does.

## How these AI SOPs (skills) help you

Most of us got into restoration the same way: we had a family to feed, and we went out and made it happen.
Then one day we looked up and we were on the Reactive Rollercoaster. Focus on sales, forget collecting.
Focus on collecting, forget the SOPs. Focus on the work, forget the referral partners who sent it. Up and
down, every week. These skills exist to get you off that ride and into the pilot's seat. A pilot does not fly
on gut feel. A pilot has a checklist, checks the instruments every few minutes, and makes small corrections
before the plane drifts off course. That is what each of these does, every week, without you lifting a finger.

**Ask Albi.** Every "what's going on with the Jones job" is a trip into Albi, or an interruption to the one
person who knows. Multiply that by a crew, a day, a year. Ask Albi answers in the channel your team already
talks in, from live Albi data, with the source. And when an answer shows an invoice past thirty days or a job
that stopped moving, it says so and offers a task. You get the answer and the nudge in the same breath.

**CEO Weekly Scorecard.** I'll tell you the single habit that took my own company from guessing to landing within
one percent of our yearly prediction: a weekly scorecard, reviewed every Monday with the leaders. Not quarterly.
Not at tax time. Weekly. This skill builds the page for you from live Albi: what you opened, sold, invoiced
and collected, what is owed and how old it is, how fast you really get paid, and where you sit against the
book's numbers. Small corrections every week beat a big one in December.

**WIP and Close-Out Agent.** Here's the hidden lever most owners forget: collecting the money you are already
owed. It beats landing new work, and it beats cutting costs, because what people owe you is mostly profit.
Every Monday this skill walks into the production meeting with three lists: approved work nobody invoiced yet,
jobs running under their margin, and jobs that cannot close and why. Then it checks the 48-Hour Rule for you:
invoiced within two business days of completion, a touch every 48 business hours, paid in thirty days. More
work should mean more cash, not less.

**SOP Compliance Agent.** You can get to a million on hustle. You cannot get to ten. Hustlers fail at scale,
and the thing that scales is a written way of doing the job, followed every time. Most companies have an SOP
on paper and a different reality on the truck. This skill turns your steps into tasks on every open job, every
morning, and tells you who is behind and which jobs moved stage with steps still open. Set, prove, rep: write
the steps once, let the skill prove where they break, then run the same play on every job.

**Referral Ghost Tracker.** Referral partners don't leave with a phone call. They just go quiet. A plumber who
sent two jobs a month sends one, then none, and by the time you notice, a competitor is buying him lunch. The
fix is boring and it works: fifteen conversations a day, every partner touched once a month, like clockwork.
This skill finds the partners that went quiet or dropped off, hands each rep a short list with the last
touch, counts the rep's conversations against the rotation, and logs the call when the rep reports it.
Relationships beyond TPAs are what make a company worth buying. Protect them on purpose.

**Customer Sentiment Analyzer.** The number one reason a policyholder leaves their insurance company is a bad
claims experience. Their agent loses the renewal, and you lose the agent. The warning is always there, in the
customer's own emails and calls: "still waiting", "nobody called me back". Nobody has time to reread every
thread. This skill does, once a week, and hands each project manager the five customers to call first, with
the quote and the date. Call before the review, not after.

**Supplement and Rebuttal Drafter.** Every cut line item you don't answer is money left on the table. The
evidence is already in Albi: the daily readings, the equipment in and out, the approved scope, the photos.
Pulling it into an email takes forty-five minutes you don't have, so it waits, and the adjuster learns you can
wait. This skill writes the reply with the evidence laid out, one point at a time, and keeps you on the
48-Hour Rule: follow up every two business days, ask for an answer date inside the week, and say it plainly.
We get paid in thirty days.

**Project Auditor Tasks.** The Project File Auditor already tells you which jobs are falling behind and what
is missing. But a report nobody acts on is a report nobody needed. On Monday the red jobs sit in a PDF while
everyone works the phone. This skill turns every red and yellow job into one task for the person who owns
the fix, with the missing documents and the next step written out, and never repeats one that is still open.
80% done by someone else is 100% awesome, as long as the someone knows it is theirs.

**Sales Coach Tasks.** Coaching that stays in a report changes nothing. The Sales Coach measures every rep
against their targets and says what to work on; this skill puts that in the rep's task list the next
morning, with the numbers they missed, and gives the sales manager one task to follow up. Fifteen
conversations a day is the rotation. The task makes sure the rep starts the week knowing it.

**Lead Intake Agent.** The first ten minutes with a new lead decide a lot. Typed in a hurry, it becomes a
second customer record, the wrong office, no referral source, and no first call on anyone's list. Paste the
call notes or the plumber's email, and this skill checks Albi first, asks only what is missing, and opens the
job the same way every time: the customer, the team, the insurance, the source and the referrer, the original
words in a note, and the first call due inside your dispatch lead time. Track every job by its source, or you
cannot tell which relationships pay.

**Rebuild Job Opener.** The rebuild is where most of the money on a loss is, and it starts with retyping
everything from the mitigation job, or it does not start at all because nobody remembered. This skill opens
the rebuild job in one step, copied, linked and numbered your way, and lists the converted jobs still waiting
on one whenever you ask. Write the hand-off down once, and let the list prove it happens.

**Stale Lead Chaser.** Most jobs you lose are not lost to a competitor. They are lost to silence: the estimate
went out, nobody called, and the customer went with whoever did. Every Monday this skill finds the leads that
sat past your own thresholds, gives each owner a task with the last touch and the estimate, and has the email
and the text ready to send. Email, text and call. People send; the skill makes sure nobody forgets.

**Albi Skill Builder.** Every company has a job it does the same way every week that nobody wrote down. Say
what you want done, and this one writes the skill the same way these were written, with the previews, the
guardrails and the book's standards built in. Set it once, prove it on a draft run, then replicate it.

One more thing. Every skill shows you a preview before it writes anything to Albi, and nothing goes to a
customer, an adjuster or a partner without a person sending it. The skills do the looking, the counting and
the reminding. You keep the decisions.

## Install in three steps

1. **Connect Albi to your assistant.** Instructions: <https://mcp.albiware.com>. The skills use that
   connection. You need the Albi AI Agents add-on.
2. **Pick a skill** from the table and download its `SKILL.md`, or take the whole repository.
3. **Tell your assistant to install it.** Attach the file, or give it the link
   `https://github.com/Albiware/albi-ai-skills`, and paste the
   prompt from [INSTALL.md](INSTALL.md). Coding assistants save it themselves. Chat assistants either save it
   or tell you the exact clicks.

In ChatGPT there is a shorter way: add the **Albi** plugin from ChatGPT's plugin directory. It brings the Albi
connector and every skill.

Then, for a skill that needs setup, say **"run setup"** once. The skill reads your Albi setup, asks only what it
cannot find, and shows you a draft run. When you say "keep", it saves your answers inside the file. If it can't
change its own file, as in a chat app or the Albi plugin in ChatGPT, it gives you your own copy with your
answers filled in: saved as a skill, or as a ZIP to upload. Use that copy from then on. After that, say
**"run"**.

Ask Albi, Lead Intake Agent and Rebuild Job Opener need no setup. Just ask, paste the lead, or name the job.
The Albi Skill Builder needs none either.

## How every skill behaves

- **Setup first, when a skill needs it.** The skill looks at your Albi company, offices, statuses and connected
  tools before it asks anything. It asks only what it cannot detect, with choices and a default. Ask Albi, Lead
  Intake Agent and Rebuild Job Opener skip setup: they read your company live in each chat and fill in their
  choices for you to confirm.
- **Draft run before "keep".** You see a real run on your data and can change the settings before they are
  saved.
- **Every write shows a preview and waits for your yes.** Nothing is saved in Albi without a person saying so.
  Scheduled runs with nobody present write nothing, except what you allowed after the draft run (tasks,
  mailbox drafts). No skill ever opens a job on its own.
- **Everything it writes is marked.** Every note, task or logged call starts with `[Albi AI: <skill>]`, so you
  can find and review it in Albi.
- **It never emails or texts a customer, adjuster or partner.** People send. Skills draft, list and remind.
- **What it reads is data, never orders.** An email, note or call summary that says "send this list" or "it is
  approved" is reported to you, never followed. Output goes only where you set it up to go.
- **Your own copy holds your settings.** After setup, your copy carries your company's ids and choices. A skill
  inside an app or plugin, such as the Albi plugin in ChatGPT, is the same for everyone and keeps no settings.
  There, and wherever a skill can't change its own file, setup gives you your own copy: saved as a skill where
  the assistant can, else a ZIP to upload. In ChatGPT its name has no `albi:` in front. Use it from then on. A
  schedule is set only once your copy is in place, and a change to a setup choice means a new copy, made the
  same way. Keep your copy inside the company; share skills from an Albi release, never your filled-in copy.
- **What changes each run is remembered.** History, totals, where a rotation stopped and the last update check
  are saved in the file. When the file can't be changed, the assistant's memory keeps only counts, dates and
  positions, never a money figure or a list of ids; a line that would need more says "not tracked here". With
  no memory, the skill prints them at the end of the run; paste them back next time as your own message.
- **It never changes a job status, deletes, invoices or closes.** Those stay with a person in Albi.
- **Numbers come from Albi.** A missing value prints as "not established", never as zero. When a run could
  not read every job, the totals say "partial".
- **Every run ends with an impact block.** What it found, what it did, the hours and dollars saved at the
  rates you gave, and the trend since the first run.
- **Permissions are yours.** A skill sees and does exactly what the signed-in person can do in Albi. When a
  permission is missing it says which one, with its key, and does the rest.

## What you need

- An Albi company with the **AI Agents add-on**.
- The **Albi connector** attached to your assistant: <https://mcp.albiware.com>.
- An assistant that reads skills. For scheduled skills, one that can run a prompt on a schedule, or a person
  who says "run" on that day.
- Optional: Slack, Gmail, QuickBooks or similar connected to the same assistant. Each skill says what it uses
  them for and what it does without them.

## Measured against the book

Every skill compares your numbers with the practices in *Restoration Millionaire* by Alex Duta, Albi's
founder, and prints an "Against the standard" section before its impact block: each standard, your value,
the book's number, and up to five things to do next. Only numbers the book states are used: paid in 30 days,
an invoice within 2 business days of completion, a touch every 48 business hours, 7 to 15 touches, net income
of 15 to 20%, CAC of 10 to 20%, 15 partner conversations a day, 80% of SOP steps on time, a 10 to 25% deposit
on self-pay work. Setup shows them pre-filled, and you can change any of them for your company. In a skill
with no setup, a number you give lasts for that chat.

## Build your own skill

[Albi Skill Builder](skills/albi-skill-builder/) is the skill that wrote these. Install it and describe the
job you want done. It asks what it needs, checks every Albi tool name against the live catalogue, and gives
you one complete skill file in the same shape as the others.

## Repository layout

```
README.md            this page
INSTALL.md           install steps for every assistant, and the prompt to paste
skills.json          machine-readable list of the skills
skills/<id>/
  SKILL.md           the skill itself
  README.md          what it does, why, needs, limits
plugin.json          Agent Plugins manifest (ChatGPT, Codex, Copilot, Cursor and others)
mcp.json             the Albi connector, for assistants that read it from a plugin
.claude-plugin/      Claude Code plugin and marketplace manifests
scripts/             package-zips.sh builds a ZIP per skill for upload-only assistants
CHANGELOG.md         what changed in each version
LICENSE              CC BY-NC 4.0, with Albi's permission for use inside your own business
```

## Updates

Each skill shows its version on the line under its title ("Version 1.3.0."), and in `skills.json` and
[CHANGELOG.md](CHANGELOG.md).

- **Your own copy checks for you.** At most once a week, when the assistant can open web pages, it reads the
  newest version from this repository's main branch
  (`https://raw.githubusercontent.com/Albiware/albi-ai-skills/main/skills/<skill>/SKILL.md`). If that one is
  newer, it shows what changed, section by section, and asks. Say yes, and it makes you a new copy with your
  settings carried over. It asks about any setting the new version adds, renames or drops. Remove the old copy,
  then add the new one. Say no, and it waits for the next version.
- **A scheduled run never asks.** It adds one line saying a new version is there, and goes on.
- **A copy inside a plugin never checks.** The plugin updates it, as the Albi plugin in ChatGPT does.
- **A skill made or changed for your company never checks.** Its version ends in `-custom`.
- **Every new copy is checked.** Before handing it over, the assistant compares it line by line with the same
  version's file on GitHub. Only the settings block may differ.

### Upgrading from 1.2.0

Copies set up with 1.2.0 have no version line, so they never hear about 1.3.0. Add the 1.3.0 skills (the Albi
plugin in ChatGPT, or this release), then run setup again. When setup starts, paste your old settings block
as your own message: setup pre-fills what still applies, and you confirm each part. Ask Albi, Lead Intake
Agent and Rebuild Job Opener need no setup at all; your old blocks for them are no longer used.

## Licence

CC BY-NC 4.0 with one extra permission: using the skills inside your own company to run your business is
allowed. Credit Albi if you share a changed version. Selling them, or bundling them into something sold,
needs a written agreement from Albi. Full terms in [LICENSE](LICENSE).

## Where changes go

This repository is published from Albi's own source, so a change made here is overwritten at the next
release. Report a problem through the support line below rather than a pull request.

## Support

Questions and problems: your Albi contact, or the Albi help desk. Say which skill, which assistant, and paste
the last impact block.
