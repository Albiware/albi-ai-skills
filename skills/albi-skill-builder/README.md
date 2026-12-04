# Albi Skill Builder

The skill that writes Albi skills. Describe a job you want done through Albi, answer a few questions, and it
gives you one complete skill file in the same shape as every other skill here: ready to install, with setup,
guardrails, previews on every write and an impact block.

## Why

Every restoration company has its own repeatable jobs: a report the owner wants on Fridays, a reminder for
equipment out past ten days, a list for the Monday meeting. Writing a reliable skill by hand means knowing
the Albi tools, their exact names and arguments, the permissions behind them, the hourly limits, and the
rules that keep a skill from doing harm. The builder knows all of that and applies it the same way every
time.

## What it does

- Asks what the skill should do, for whom, when it runs, and what it may write. At most five questions, each
  with choices and a default.
- Reads the live Albi tool catalogue and uses only tool and argument names that exist today.
- Writes the skill in the standard shape: Role, Context, Command, Output, Guardrails, Instructions, Clarifying
  questions. Setup detects before it asks. Every write goes through a preview. Every run ends with an impact
  block.
- Runs a checklist on the result: tool names, permissions, line and length limits, forbidden actions.
- Tests a skill on request: runs it as its assistant would, with every write stopped at the preview, and hands
  you the steps a person must do.
- Changes or extends an existing skill without losing its saved settings.

## What it never does

- Write to Albi. It writes skill files.
- Invent a tool, an argument or a permission. Anything not in the catalogue is left out and named.
- Produce a skill that sends to a customer, changes a job status, deletes, invoices or closes.
- Name a test or internal environment in a skill.

## Who it is for

Anyone who wants a new Albi skill: an Albi customer with a repeatable job, or the Albi team.

## When it runs

On demand. Say what you want: "I want a skill that reminds the techs about equipment out past ten days".

## What it needs

| Need | Detail |
|---|---|
| Albi | AI Agents add-on, and the Albi connector attached to your assistant |
| Permissions | Read access, to load the tool catalogue and your company's vocabulary for the draft |
| A file | Somewhere the assistant can write the finished skill |

## Setup asks you

Nothing up front. Each build asks only what the job needs: the trigger, the audience, the schedule, the
writes allowed, the delivery tool, and the figures for the impact block.

## Install

See [INSTALL.md](../../INSTALL.md). The skill file is [SKILL.md](SKILL.md). After installing, describe the
skill you want.
