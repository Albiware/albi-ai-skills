# Changelog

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
