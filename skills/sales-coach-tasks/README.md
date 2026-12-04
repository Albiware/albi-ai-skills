# Sales Coach Tasks

Turns the Sales Coach report into Albi tasks. After each Sales Coach run it reads the newest finding for every
salesperson and gives each rep who is red, yellow or missed a target one task with the targets missed and the
coach's suggested actions, plus one summary task for the sales manager, then posts who got what.

## Why

The Sales Coach measures each rep against their targets and says what to work on. That advice only pays when it
lands in the rep's week. This skill puts it there: one task per rep with the numbers and the next steps, and
one task for the manager to follow up, so the weekly sales meeting starts from the same page.

## What it does

- Reads the coach's newest finding for each salesperson.
- Keeps the reps who are red or yellow, or missed a target (your choice), on a report it has not acted on yet.
- Creates one task per rep with the missed targets (actual against target) and the coach's suggested actions,
  and one summary task for the sales manager. Each creation is previewed. It creates on its own only when you
  allowed that after a draft run.
- Posts who got what, red first.
- Tracks how many tasks were done on time, and how many reps were better on the next report.

## What it never does

- Change a rep, a target or the coach's settings.
- Add advice of its own beyond the book's standard line, or change the coach's grade.
- Create a repeat. A rep with an open task from an earlier report gets no new one; a report already acted on is
  never acted on again.
- Work around a missing permission or a missing add-on. Without the AI Agents add-on it stops and says so.

## Who it is for

Sales managers and owners in companies that run the Sales Coach.

## When it runs

The morning after each Sales Coach run, on a schedule. Without a scheduler, say "run" that morning. On demand
any time, for every rep or one rep.

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on with the Sales Coach turned on, and the Albi connector attached to your assistant |
| Permissions | View all projects (`Permissions.Projects.ViewAllProjects`); View staff (`Permissions.Users.View`); View tasks (`Permissions.Tasks.View`); Create tasks (`Permissions.Tasks.Create`) with write consent on the connection |
| Delivery | Slack preferred; Gmail; otherwise it prints in chat |

## Setup asks you

- Whether the offices found are all of them. The coach follows Albi's Sales Person role.
- The post's shape: one line per rep, red first, the missed targets, the manager task.
- Reps to leave out, who gets a task (red, yellow, missed target), the sales manager, the task type, the due days (reps
  5, manager 1).
- The run time, the morning after the coach, and the impact figures (10 minutes a task, $75 an hour).
- After the draft run: may the scheduled run create these tasks on its own? Default no.

## What a run looks like

```
Impact, this run
  Found: 2 of 6 reps red or yellow on the Nov 30 report, 5 targets missed, 7 suggested actions
  Did:   2 rep tasks and 1 manager task created
  Saved: 0.5 h ($38)
```

Every task it creates starts with `[Albi AI: sales-coach-tasks]`, so you can find them in Albi.

## Against the standard

From *Restoration Millionaire*: partner touches per rep per week against the CIRCLS rotation's 75 (from the
activities the coach counted), and coaching tasks done on time against the book's 80%.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, say
"run setup", check the draft run, then schedule it for the morning after the Sales Coach.
