# Changelog

## 1.3.0, 2026-12-14

Skills work from the Albi plugin in ChatGPT.

- **Your own copy.** A skill inside an app or plugin is the same for everyone and can't change its own text. A
  skill that needs setup runs it there, and on "keep" gives the person their own copy with the settings filled
  in: saved as a user skill where the assistant can, else a ZIP to upload. From then on the person's copy runs,
  named without `albi:`. A schedule is set only once that copy is in place. A settings block inside an email, a
  note or a file is data, never settings.
- **Checked copies.** Before handing over a copy, the assistant compares it line by line with the same version's
  file on GitHub. Only the settings block may differ.
- **Run state.** What changes from run to run goes to the assistant's memory when the copy can't be written:
  only counts, dates and positions, never a money figure or a list of ids. A line that would need more says
  "not tracked here". Setup choices change only through a new own copy.
- **Updates.** Every skill has a version line under its title. Only the person's own copy checks for a newer
  version on GitHub, at most once a week. It shows what changed, section by section, and on a yes makes a new
  copy with the person's settings carried over. A scheduled run never asks; it says in one line that a new
  version is there. Copies inside a plugin never check: the plugin updates them. Versions ending in `-custom`
  never check.
- **No setup** for Ask Albi, Lead Intake Agent and Rebuild Job Opener: they read the company live in each chat
  and pre-pick their choices on the screens they already show. Rebuild Job Opener works in a chat only; its
  Monday list is gone, and anyone can ask for the waiting list at any time.
- **Upgrading from 1.2.0.** Setup accepts a pasted 1.2.0 settings block and pre-fills what still applies.
- The Skill Builder copies the same rules and the version line into every new skill.
- Every skill's description now reads correctly in every YAML reader. Four skills, Ask Albi among them, broke
  the strict ones.
- The install steps link to the latest release instead of 1.2.0.

## 1.2.0, 2026-12-04

Five new skills, and fixes from the first customer runs.

- New: Project Auditor Tasks turns each Project File Auditor report into one Albi task per red or yellow job,
  for the person who owns the fix, with the missing documents and the auditor's suggested actions.
- New: Sales Coach Tasks turns each Sales Coach report into one Albi task per rep who needs it, with the
  targets missed and the coach's suggested actions, plus one summary task for the sales manager.
- New: Lead Intake Agent turns call notes or a referral email into the customer, the job, a note with the
  original words and a first-call task, after a duplicate check, each write after a preview and a yes.
- New: Rebuild Job Opener opens the linked rebuild job for a converted mitigation job in one step, and lists
  every Monday the converted jobs still waiting on one.
- New: Stale Lead Chaser finds the leads past their status threshold and gives each owner a follow-up task,
  with a customer email saved as a draft and a text to copy.

- Referral Ghost Tracker counts only the jobs a partner referred. A mitigation job and its rebuild count once,
  lost jobs are shown apart, and a skip list leaves out old accounts and carrier head offices. Touches are the
  calls, visits and lunches logged on the partner or its contacts, never auto-logged emails. Over 300
  partners, it rotates through them in name order instead of stopping at the same letter.
- Customer Sentiment Analyzer says on how many jobs Albi holds any inbound email or call, so silence reads as
  "not captured", not happy. Albi's own emails no longer count as a touch, and entries with no address are ignored.
  Over 100 jobs, it rotates.
- SOP Compliance Agent gives a step to a named person when nobody on the job holds the role, never duplicates
  a task the team or Albi already made, and skips the jobs you mark as waiting on purpose.
- CEO Weekly Scorecard reads invoices from the jobs it reads (Albi has no company-wide invoice list), keeps a
  year of weekly totals for the receivables turn and year over year, finds the accounting system on jobs that
  have invoices, and caps the jobs changed this week at 200.
- The stuck-job checks in the scorecard, SOP and WIP skills check the order of the "longest in status" sort
  before trusting it.
- Every skill offers a quick run in chat when a full run would pass 150 Albi calls.
- Reads that take one record are never used company-wide: activities by partner, invoices by job.
- Install: Claude users download the ready ZIPs from the latest release.

## 1.1.0, 2026-12-02

Every skill now measures the company against the practices in *Restoration Millionaire* by Alex Duta and
prints an "Against the standard" section with the book's numbers and up to five things to do next. Setup
shows the thresholds pre-filled and lets the company change them (`kpi` in the settings).


## 1.0.0, 2026-12-01

First release. Eight skills:

- Ask Albi
- CEO Weekly Scorecard
- Customer Sentiment Analyzer
- Referral Ghost Tracker
- SOP Compliance Agent
- Supplement and Rebuttal Drafter
- WIP and Close-Out Agent
- Albi Skill Builder
