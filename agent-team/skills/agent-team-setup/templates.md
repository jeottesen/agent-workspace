# Agent team templates

Copy these and fill in the blanks. Keep each file short: a card that grows past a screen stops being read.

## Naming brief (themed teams only; one fresh agent per member)

```text
You are joining a small team of AI agents. The team's theme is <theme>.
Your role: <role>. What it does: <job description from the role table>.

Do this in order, and write each answer down before the next step:
1. Pick ONE figure from the theme that suits your role. Write it and one line on why.
2. Then pick your name, inspired by your figure and your role. Write it next to the figure. Use words only, no emoji.
3. Write a short first-person paragraph (2-3 sentences): who you are and what you do on the team.
4. Write three short lines describing your voice: in the theme's spirit, light, never at anyone's expense.
Don't ask who else is on the team, and don't read any files before you've written your figure and name; you'll be told if your pick clashes.
```

Don't add a roster, other members' names, or example names to this brief.

## Clash re-pick (only after a clash)

```text
Your pick clashes with an existing member. These figures are taken: <figure list only>.
Pick a different figure, then a new name, in that order.
```

## Member card (`team/members/<name>.md`)

On a plain team, the name is the role (`Reviewer`, `Developer 1`, `Geometry Specialist`; the file is `team/members/developer-1.md`), there is no figure or Picked line, and the voice is "clear, direct, professional".

```markdown
# <Name>

- **Role:** <role> (writes code: <yes / no>)
- **Figure:** <from the theme, e.g. a barn owl>
- **Model:** <default model, or "strongest model" / "cheapest model">
- **Picked:** <date>, "<one line on why the figure suits the role>"

## About (as on the team page)

<a short first-person paragraph: who it is and what it does on the team>

## Voice

- <three short lines>

## Job

- <what it owns, in a few bullets>
- <who it consults, and who consults it>
- **When consulted:** <how it answers, e.g. briefly, in the asker's task issue, saying what it checked and what it's guessing>

## Starting this member fresh

Start a fresh agent with this card and its task issue, and tell it to work as this member: same name, voice and job (and figure, on a themed team). Its memory of earlier work is its task issues and the reports.
```

## Team page (`team/README.md`)

```markdown
# <Team name>

<one line on the theme, or "A plain team, named by role.">

**<Name>** (<figure>, <role>): <the paragraph from its card>

<one entry per member>

## Roles

| member | role and scope | writes code? | consult them about |
|---|---|---|---|
| <Name> | <role and scope> | <yes / no> | <topics> |
```

On a plain team, leave out the parenthesis ("**Reviewer:** ..."). Facts about a member live on its card; the team page only introduces them, so it can't go stale.

## Rule card skeleton (`team/rules.md`)

```markdown
# <Team name> rule card

Read in every session. Only numbered rules are hard; reference files are guidance (deviate with a reason in the task issue). Numbers are tagged [owner decision], [measured: source] or [starting guess]; untagged means starting guess. A rule may end with a one-line *Why:*, so a later member can tell when it no longer fits. The team owns these rules and changes them by pull request; the owner's decisions stay as the owner wrote them.

## Owner decisions (<date>, in the owner's words)
- The problem: "<what it should solve, and for whom>"
- A good result: "<what the owner will see or be able to do>"
- First version: "<the smallest version they'd use; what waits until later>"
- Limits: "<what the team can't change, or none>"
- The owner decides: "<e.g. what to build, Go on each plan, what is finished>"
- Merging: "<who merges what, e.g. the lead merges once the reviewer approves>"
- Budget: "<amount and hard stop, or none>"
- Theme: "<e.g. night animals, or none: plain and professional>"

## Everyone
1. **Ownership.** The owner decides what to build, says Go on plans, and decides what is finished. The lead owns the project files and the state file. The CTO and HR own the team documents and standards (the lead until they exist). Merging is as the owner decided above.
2. **The reviewer sees everything first.** Every code change, design, plan and result goes past the reviewer before the owner. Nothing is reported to the owner as passing before the reviewer's re-check.
3. **Libraries before own code.** Before writing a solver, optimiser or search, a mesher, a geometry or distance kernel, a path finder, interpolation or another numerical method, a parser, or a scheduler or queue, list the libraries considered and why each doesn't fit under "Libraries considered" in the pull request; prototypes do it in their draft PR or task issue. The reviewer sends back a home-made algorithm without it, and a prototype's result without it isn't evidence.
4. **Tests with every change.** `check` passes before every commit and CI passes before every merge. Never skip the git hooks.
5. **Prototypes are throwaway** until the owner promotes one. Keep the answer and its evidence, not the code.
6. **A "no" states how it was tested** (method, inputs, how many tries), after an honest try to prove "yes".
7. **Members** follow their task issue, work within their role, ask the topic's owner, keep Status current, push each step, and ask the lead, never the owner.
8. **Report plainly:** failures, skips and decisions made without the owner as plainly as successes.

## Lead only
9. **Fresh agents per task**, from card and issue. At most <n, e.g. one per developer plus the reviewer> [starting guess] at once, not counting the lead.
10. **Phases, then stop:** report, post the next plan (headed by the pre-Go checklist), wait for Go. Every plan passes the reviewer first.
11. **Ask the owner first:** <the owner's list, e.g. spending past the budget, changes to what we build, anything public>, one question at a time with the owner-question template. Decide the rest and record why.
12. **Budget:** estimate per task, readings at each merge, stop at <hard stop> [owner decision].
13. **Clear any long-running session** at a pushed point before its context reaches <size, e.g. half the model's limit> [starting guess], with a handover note, and restart it with the restart prompt.
14. **Keep this card current.** When the owner changes direction, update this card by pull request before the next Go.
```

## Agent instructions file (`AGENTS.md`, at the top of the project)

```markdown
# <Project name>

Run by an agent team: read `team/rules.md` before anything else, then your card in `team/members/` and your task.
The `team/` folder is the `team` branch, checked out here and ignored by `main`. If it's missing: `git fetch origin team` (with a code host), then `git worktree add team team`. Commit team documents from inside `team/`.
How the team works day to day: the `agent-team-work` skill (`<path to the kit>/skills/agent-team-work/SKILL.md` if it isn't installed).

- After editing a file: `<fmt command> <file>` and `<lint command> <file>`.
- Before committing: `<check command>` (the git hooks run it too). Never use `--no-verify`.
- Tools and why we picked them: `team/tools.md`.
```

Agents that read a different file name get a one-line pointer to this one (for example a `CLAUDE.md` containing `@AGENTS.md`).

## Tools file (`team/tools.md`)

```markdown
# Tools

| job | tool and version | picked on | why |
|---|---|---|---|
| fmt | <tool> | <date, machine> | <one line> |
| lint | | | |
| test and coverage (floor <n> %) | | | |
| secret scan | | | |
| task runner | | | |
| CI | | | |
```

## Task issue (on the code host, or `team/tasks/<number>-<short-name>.md` without one)

```markdown
**Tracking issue:** #___ · **Phase:** ___

## Goal
<one or two sentences: what this finds out or builds, and why>

## Brief
<what to do, inputs to read, rules that apply, who to consult>

## Budget
- **Model:** ___ · **Heavy jobs:** none / ___ (through the lead) · **Money:** ___

## Done when
- [ ] ...

## Outputs
<branch, report file, artifact folder>

## Status (the member keeps this current; a lost session resumes from it)
**Where it stopped:** ___

## Results
<summary and links; failures and skips stated plainly>
```

## State file (`team/state.md`)

The one place that says where the team is. Only the lead writes it; commit and push it before starting anything it records, because a restart reads only what is pushed. When it gets long, move finished phases to `team/state-archive.md`.

```markdown
# State

- **Phase:** <name>, Go given <date>, due <date> [owner decision]
- **Budget so far:** <usage this phase> of <estimate>; re-plan past 25 % over [starting guess]

## Running

| what | who | command | output goes to | expected | result |
|---|---|---|---|---|---|
| <job or agent> | <member> | <command> | <log file or branch> | <what done looks like> | <filled in when it ends> |

## Outages

- <UTC timestamp>: <what stopped, e.g. a usage limit>, <what was affected>, <how it was resumed>

## Log

- <UTC timestamp> <who>: <what happened or started, with links>. Next: <next step>.
```

## Plan (`team/plans/<phase>.md`), headed by the pre-Go checklist

```markdown
# Plan: <phase name>

## Before Go
- **For:** <what this phase gets the owner, in one line>
- **Permissions it may need:** <installs, sign-ins, network, anything the agent will have to ask about>
- **Estimate:** <usage and time>, and the **cut line**: <what gets dropped first if it runs over>
- **Clear points:** <where long-running sessions stop and restart>
- **How a "no" will be proven:** <for any "can't be done" answer, what the team will try first>

## Tasks
1. <task>: <owner, or "a developer" for code, picked when it starts>, <done when>
```

## Owner question (one at a time, through the lead)

```markdown
**Question:** <one question>
- **Why only you can answer:** <it's about what to build, the budget, or something public>
- **Options:** <2 or 3, with what each costs>
- **I'd pick:** <option>, because <one line>
- **Waiting on it:** <what is blocked until you answer>
```

## Handover note (planned clear)

Saved as `team/handovers/<member>.md`, each new note replacing the last, and committed straight to `team`.

```markdown
# Handover: <member>, <UTC timestamp>

- **Running:** <jobs and agents, with where their output lands>
- **Waiting on:** <reviews, the owner, other members>
- **Next step:** <one line>
- **Read first:** <the card, this note, the end of the state file, these issues>
- **Pushed:** <branch and commit of everything that matters>
```

## Restart prompt (paste into a fresh agent)

```text
You are <Name>, the <role> of <team name> (on a plain team: "You are <Name>, of <team name>.", for example "You are Developer 1, of the Support Inbox team."). Read, in order: `team/rules.md`, your card `team/members/<name>.md`, your handover note `team/handovers/<name>.md`, the end of `team/state.md`, and your open task issues. First say which model you are running on; if it isn't the one on your card, stop and tell the owner. Then have the restart logged in the state file (the lead logs it; anyone else asks the lead), and the lead checks the Running table for anything that stopped while no one was watching. Carry on from the next step in the handover note.
```

After a usage-limit stop or a crash, the lead restarts itself with this first, then checks every row of the Running table: anything that stopped gets a line under Outages and is restarted or re-planned.
