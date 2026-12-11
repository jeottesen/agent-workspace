---
name: agent-team-work
description: Use when working in a project run by an agent team (a team of AI agents with roles, plain or themed, set up with agent-team-setup), as any member or as the person guiding them: planning a phase, briefing or starting a member, doing a task, reviewing, merging, picking a tool for a task, handing over or recovering after a stop.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Working in an agent team project

The team, its rules and its tools were set up with `agent-team-setup`. This skill is the everyday loop. The project's own rule card (`team/rules.md`) comes first: where it and this skill differ, the rule card wins, because the team owns its rules and changes them as it learns.

It works with any coding agent that can read and write files and run commands. "Start a fresh agent" means whatever your agent offers: a subagent or a new session. Don't ask the owner to open chats. If your agent can't start one, do that part yourself as a separate pass, and say so: a review done that way isn't independent, so tell the owner before they rely on it.

## Talking with the owner

The owner may be new to git, tests and running a team, and learns by doing, not reading. Keep it a conversation: when a new idea comes up, ask once whether they'd like it explained or want to keep going. When they have to decide something, you may offer a tip on how a product owner usually answers, from `po-tips.md` next to this file, one tip at a time. Stop offering whatever they decline, until they ask. "Explanations to offer" in `../agent-team-setup/SKILL.md` has short plain explanations of the usual terms.

## Where things live

Code lives on `main`, and each change on its own branch. The team's documents live on the `team` branch, checked out as the `team/` folder (the setup skill's "Where the team's documents live" in `../agent-team-setup/SKILL.md`). Commit them from inside `team/`, and tell the owner which branch a change went to when it matters.

## The loop, for one piece of work

1. **The owner says what they want.** The lead turns it into a plan in `team/plans/`, headed by the pre-Go checklist (what it's for, permissions it may need, an estimate with a cut line, clear points, how a "no" will be proven): small tasks, each with one owner, its own branch and its own files where possible, and what "done" means.
2. **The reviewer passes the plan,** then the owner says "Go". The owner is asked only after the reviewer has passed it.
3. **Each task gets a task issue** (on the code host, or a file in `team/tasks/` without one): goal, brief, budget, done-when, outputs, and a Status section the member keeps current. The issue is the member's brief and memory. Templates for this and everything else: `team/templates.md`.
4. **The member is started fresh** from its card and the task issue, and works on its own branch (`git switch -c <short-task-name>`). Code tasks go to whichever general developer is free (not on a task), in any area; the brief names the specialists to ask, or the lead if the team has none for that field.
5. **Code and tests together.** Every change in behaviour gets a test; every bug fix gets a test that fails before the fix. After each edit, run `fmt <file>` and `lint <file>`. Commit small steps with a message saying what and why; the git hooks run `check` and `audit` (and refuse commits straight on `main`), and a failure is fixed, never skipped (`--no-verify` is off-limits).
6. **Push and open a pull request,** with what changed, why, how it was tested and, for any non-trivial algorithm, the libraries considered (below).
7. **The reviewer reviews it,** with CI green. Findings come back most serious first; the same member fixes them, and the reviewer re-checks. Nothing reaches the owner as "passing" before that re-check.
8. **Merge** as the owner decided at setup (by default the lead, once the reviewer approves), then delete the branch.
9. **The lead tells the owner** what changed, plainly: what works, what failed, what was skipped, what needs their decision.

## Rules that matter every day

- **Libraries before own code.** Before writing a solver, optimiser or search, a mesher, a geometry or distance kernel, a path finder, interpolation or another numerical method, a parser, or a scheduler or queue, look for a library: what the project already uses, then the field's standard tools, and ask the field's specialist (or the lead, if there isn't one). Record each library considered and why it doesn't fit under "Libraries considered" in the pull request ("avoids a dependency" is not a reason by itself); prototypes record it in their draft PR or task issue. The reviewer sends back a home-made algorithm without that record, and a prototype's result without it isn't accepted as evidence. A few lines of textbook formula isn't an algorithm; a loop that iterates to an answer is.
- **The reviewer sees everything first:** every code change, design, plan and result, before the owner.
- **Ask the topic's owner, don't guess.** A member about to rely on something outside its role asks one short question of the member who owns it (started fresh from its card) and records the question and answer in the task issue; the member answers the way its card's *When consulted* line says. A question is a consult; real work becomes a task.
- **Ask the lead, not the owner.** Members bring questions to the lead; the lead takes to the owner only what the owner decides, one question at a time, using the owner-question template (the question, why only they can answer, options, a pick, what waits on it).
- **Passing remarks are input.** Something the owner mentions in passing goes to whoever owns that topic, who decides. A requirement is what the owner calls one.
- **Report plainly.** Failures, skipped checks and decisions made without the owner are reported as plainly as successes.
- **Every result can be reproduced.** The command or script that produced a number lives in the repository, not in a temporary folder.

## Tools are picked per task too

The tools chosen at setup are a start, written in `team/tools.md`. When a task needs something new (a library, a test tool, a database) or a tool fails on this machine:

1. Check what the project and the machine already have, then the language's standard choice (the setup skill's `pipeline.md` lists common options per job).
2. Prefer a well-known tool over writing your own; that's the library rule again.
3. Ask the owner before installing anything on their machine. Adding a package to the project's own dependencies goes through the pull request like any change.
4. Record the choice and its reason in `team/tools.md` and in the pull request.

If a tool can't be installed here, the git hooks fail closed and say so. A fallback that skips a check must be asked for and prints DEGRADED, and CI must still pass before merging.

## Running the team (the lead)

- **Fresh agents per task.** Start every member, developers included, fresh from its card and its task issue. Don't keep a member running into its next task: its context only grows, and long contexts often cost more than start-ups. Within one task, keep the same agent for review fixes. A member waiting idle for work costs money; start members when there is work.
- **Cap the agents** running at once, not counting the lead (one per developer plus the reviewer is a good start), and set the order.
- **Phases.** Work in phases: a plan, the reviewer's pass, the owner's Go, the work, a stop. At the stop, report to the owner and post the next plan, then wait for Go.
- **Budget.** If usage costs money or has a limit, estimate each task, ask the owner for a reading at each merge, cut a task that runs well over, and stop every task at a pushed point before the owner's hard stop.
- **Heavy jobs** (long simulations, big builds, searches) go through the lead, one at a time per machine, so they don't fight over it.

## Keep the state, hand over, recover

- **The state file** (`team/state.md`), written only by the lead: the current phase and its deadline, the budget so far, a Running table (what, who, command, where the output goes, what done looks like, the result), outages, and short timestamped log entries. Commit and push it (from inside `team/`) before starting anything it records, because a restart reads only what is pushed. Move finished phases to `team/state-archive.md` at each stop.
- **Keep the rules current.** When the owner changes direction, the rule card is updated by pull request before the next Go, so a passing change of mind doesn't get lost or harden by accident.
- **Planned clear.** When a long-running session's context grows large (well before the model's limit, for example half of it), it writes a handover note (what is running, what waits, the next step, what to read first; template in `team/templates.md`, saved as `team/handovers/<member>.md`), pushes everything, and is restarted fresh with the restart prompt from `team/templates.md`: it reads its card, the note and the end of the state file, says which model it's on, and has the restart logged (the lead logs it; anyone else asks the lead). Two long-running members (say the lead and the CTO) can restart each other.
- **Recovery.** After a crash or a usage-limit stop, the lead restarts itself with the restart prompt, reads the end of the state file and the open task issues' Status sections, checks every row of the Running table for work that stopped (each gets a line under Outages and is restarted or re-planned), and resumes from the last pushed point. Nothing lives only in a session's head.

## Git, the few commands a member needs

| to | run |
|---|---|
| start a task's branch from the latest `main` | `git switch main`, `git pull`, `git switch -c <name>` |
| see what changed | `git status`, `git diff` |
| save a step | `git add <files>`, `git commit -m "<what and why>"` |
| share the branch | `git push -u origin <name>` |
| catch up with `main` during a long task | `git switch main`, `git pull`, `git switch <name>`, `git merge --no-edit main` |
| merge a finished branch, with no code host | `git switch main`, `git merge --no-edit <name>`, `git branch -d <name>` |

Never rewrite history that is already pushed (no `git push --force` on a shared branch), never delete a lock file git left behind while another git command may be running, and ask the lead before anything destructive.
