# Install an Albi skill

The skills live at https://github.com/Albiware/albi-ai-skills. Every assistant below reads from there.

Each skill is one Markdown file, `SKILL.md`, inside a folder named after the skill. Most assistants want
that folder; some take the plain file.

## Before you start

1. Connect Albi to your assistant: <https://mcp.albiware.com>.
2. Decide which skills you want. The list is in [README.md](README.md).

## The easy way: one prompt

Open your assistant, attach the skill file (or use this repository's link), paste the prompt below, send it.
The assistant installs the skill if it can, or gives you the exact clicks for your product.

```
Set up the Albi skills for me, so they stay available in my future chats.

Source: the attached file, or this repository: https://github.com/Albiware/albi-ai-skills
If I gave a repository link: fetch it, read INSTALL.md and skills.json, and do the steps below for every
skill I name, or for all of them if I named none. If I attached a file, it is one skill.

Each skill is an Agent Skill: a Markdown file named SKILL.md with a name and description at the top and
instructions below. Do not change it. Take the files only from a named Albi release
(https://github.com/Albiware/albi-ai-skills/releases); this repository's main branch only ever holds the newest one. Run no installer, package command or script to install them; saving the file is all it takes.

1. Work out which product you are running in and what you can do here: fetch a URL, write files, save a
   skill, ask me with choices.
2. If you can save skills yourself, do it now, then check each one is there:
   - A coding assistant with file access (Claude Code, Codex, Cursor, GitHub Copilot, Qwen Code, Gemini CLI,
     Antigravity, Devin and similar): for each skill make a folder named after it in your user skills folder
     (~/.claude/skills, ~/.agents/skills, ~/.cursor/skills, ~/.copilot/skills, ~/.qwen/skills,
     ~/.gemini/skills, ~/.config/devin/skills, whichever is yours) and save the file in it as SKILL.md,
     unchanged.
   - ChatGPT: create a skill from each file and offer me the install.
   - Grok, QwenWork, Microsoft Copilot: save each one as a skill the way your product does.
3. If you cannot save them yourself, give me only the clicks for this product, and if you can make files,
   make the package it needs:
   - Claude (web, desktop, Cowork): Plugins, Add, Add marketplace, enter Albiware/albi-ai-skills, Add. Or
     download the ready ZIP of each skill,
     https://github.com/Albiware/albi-ai-skills/releases/download/v1.2.0/<skill>.zip, then Customize, Skills,
     Upload. Give me those links; do not build ZIPs yourself.
   - Gemini (web or Mac): Customize, Skills, Create, Upload the file.
   - Microsoft Copilot: Plugins, Add, Upload the file. Microsoft 365 Copilot Chat: Agents, More agents, Add,
     Upload skill.
   - ChatGPT, if step 2 did not work: Plugins, Skills, Add, Upload.
   - QwenWork: Extensions, Skills, Install Skill.
   - Anything else: keep the file in this chat and follow it here.
4. Check that the Albi connector is available to you. If it is not, tell me in one line to connect Albi at
   https://mcp.albiware.com, and stop.
5. Report one line per skill: "installed and checked", "needs these clicks from you", "active in this chat
   only", or "not possible here". Never say installed unless you checked it is there.
6. When the skills are in place, say "ready" and ask me which one to set up first. I will say "run setup".
```

## Steps for the assistant

An assistant that lands on this repository from a link follows the numbered steps in the prompt above. The
skills are listed in `skills.json`; each entry gives the folder and the file. Install every skill the person
asked for, check it is in place, and report one line per skill. Do not change the files. Do not run a skill's
setup until the person says "run setup".

## By hand, if you prefer

### Chat assistants

| Assistant | Steps |
|---|---|
| **ChatGPT** | Paste the file into a chat and say "create a skill from this and install it". Or: **Plugins** in the sidebar, **Skills** tab, **Add**, **Upload from your computer**, pick the ZIP of the folder. |
| **Claude** (claude.ai, desktop, Cowork) | Download the skill's ZIP from the [1.2.0 release](https://github.com/Albiware/albi-ai-skills/releases/tag/v1.2.0) and check it against the release's `SHA256SUMS`. **Customize**, **Skills**, **+**, **Upload**, pick the ZIP. Needs a paid plan. Claude cannot save a skill from a chat, so this step is yours. |
| **Gemini** (web or Mac app) | **Customize**, **Skills**, **Create**, **Upload**, pick the file itself. |
| **Grok** | Open **Skills** and upload the file. Or paste it into a chat and say "save this as a skill". |
| **Microsoft Copilot** | **Plugins**, **Add**, **Upload**, pick the file itself. |
| **Microsoft 365 Copilot Chat** | **Agents**, **More agents**, **Add**, **Upload skill**, pick the file itself. |
| **QwenWork** | **Extensions**, **Skills**, **Install Skill**, pick the file, or send it this repository's link. |

### Coding assistants (terminal and editor)

Put the skill folder in the assistant's skills folder. It is read the next time the assistant starts.

| Assistant | Folder |
|---|---|
| **Claude Code** | `/plugin marketplace add Albiware/albi-ai-skills` then `/plugin install albi-ai-skills`, or `~/.claude/skills/<skill>/SKILL.md` |
| **Codex** | `~/.agents/skills/<skill>/SKILL.md` |
| **Cursor** | `~/.cursor/skills/<skill>/SKILL.md` |
| **GitHub Copilot** | `~/.copilot/skills/<skill>/SKILL.md`, or `copilot skill add <path to the file>` |
| **Qwen Code** | `~/.qwen/skills/<skill>/SKILL.md` |
| **Gemini CLI**, **Antigravity** | `~/.gemini/skills/<skill>/SKILL.md` |
| **Devin** | `~/.config/devin/skills/<skill>/SKILL.md` |

Codex, Cursor, GitHub Copilot, Qwen Code and Devin all read `~/.agents/skills/` too, so one folder there
serves all of them.

### Any other assistant

Paste the whole file into a new chat and say "run setup". The skill works for that chat.

## For the whole company

A prompt installs skills for the one person running it. To give every seat the skills at once, an admin adds
this repository where the product takes one, after reviewing the release it adds:

| Product | Where |
|---|---|
| ChatGPT workspace | Admin settings, plugins marketplace, import `github.com/Albiware/albi-ai-skills` |
| Claude Team and Enterprise | Admin settings, Skills, add the skills for the organization |
| Claude Code, Codex, Cursor, GitHub Copilot | Add `Albiware/albi-ai-skills` as a marketplace in the team settings file |
| Microsoft 365 | Microsoft 365 admin center, deploy the skill files |

## Then

Say **"run setup"** once per skill. It reads your Albi setup, asks only what it cannot find, shows a draft run,
and saves your answers. Say **"run"** to run it. Every write to Albi shows a preview first and waits for your
yes.

## ZIPs for upload-only assistants

`scripts/package-zips.sh` builds one ZIP per skill in `dist/`. Each ZIP holds the skill folder with its
`SKILL.md`, which is what Claude and Gemini take on upload, and a `SHA256SUMS` file. Every release carries both as
assets, at `https://github.com/Albiware/albi-ai-skills/releases/download/v<version>/<skill>.zip`. Install only from
a named release, and check the ZIP against that release's `SHA256SUMS` (`shasum -a 256 -c SHA256SUMS`).
