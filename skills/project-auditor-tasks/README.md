# Project Auditor Tasks

Turns the Project File Auditor report into Albi tasks. After each auditor run it reads the auditor's grade for
every open job and gives each red or yellow job to the person responsible for it as one task, with what is
missing and what the auditor suggests, then posts who got what.

## Why

The Project File Auditor tells you which jobs are falling behind and why. A report only helps when someone acts
on it, and on a busy Monday nobody turns 30 findings into 30 to-dos. This skill does that step: each project
manager finds their red and yellow jobs in their own Albi task list, with the fix spelled out.

## What it does

- Reads the auditor's newest grade for every open job in the stages it audits.
- Keeps the red and yellow jobs (your choice) from a report it has not acted on yet.
- Finds who owns the fix: the Project Manager on the job, or another role you set per stage. When nobody holds
  that role, the task goes to the person you named at setup, or is listed for you.
- Creates one task per job with the missing documents, the auditor's suggested actions and the due date by
  grade. Each creation is previewed. It creates on its own only when you allowed that after a draft run.
- Posts who got what, by person, red first.
- Tracks how many tasks were done on time, and how many jobs were better on the next report.

## What it never does

- Change a job, its stage, its staff, its files or a date.
- Add a fix of its own or change the auditor's grade. Hidden reasoning stays hidden.
- Create a repeat. A job with an open task from an earlier report gets no new one; a report already acted on is
  never acted on again.
- Work around a missing permission. Without Create tasks it shows the tasks and creates none.

## Who it is for

Operations leads and project managers in companies that run the Project File Auditor.

## When it runs

The morning after each auditor run, on a schedule. Without a scheduler, say "run" that morning. On demand any
time; after a scheduled run that waited for a yes, say "create them".

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on with the Project File Auditor turned on, and the Albi connector attached to your assistant |
| Permissions | View all projects (`Permissions.Projects.ViewAllProjects`); View tasks (`Permissions.Tasks.View`); Create tasks (`Permissions.Tasks.Create`) with write consent on the connection |
| Delivery | Slack preferred; Gmail; otherwise it prints in chat |

## Setup asks you

- Whether the offices found are all of them.
- The post's shape: by person, red first, the "already open" line.
- The stages to cover (the ones the auditor grades), the grades (red and yellow), who owns the fix (Project
  Manager, or a role per stage), who gets a job nobody owns, the task type, the due days (red 1, yellow 3).
- The run time, the morning after the auditor, and the impact figures (5 minutes a task, $35 an hour).
- After the draft run: may the scheduled run create these tasks on its own? Default no.

## What a run looks like

```
Impact, this run
  Found: 31 of 140 jobs red or yellow on the Nov 30 report (12 red, 19 yellow), 54 suggested actions
  Did:   27 tasks created for 6 people; 3 already open; 1 with nobody to give it to
  Saved: 2.3 h ($79)
```

Every task it creates starts with `[Albi AI: project-auditor-tasks]`, so you can find them in Albi.

## Against the standard

From *Restoration Millionaire*: tasks done on time, company-wide and per person, against the book's 80%.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", check the draft run, then schedule it for the morning after the auditor.
