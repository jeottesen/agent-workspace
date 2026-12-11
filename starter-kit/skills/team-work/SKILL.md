---
name: team-work
description: Use when working with an agent team on a longer project, code or kept in Google Docs (a team of AI agents with roles, plain or themed, set up with the agent-team skill), as any member or as the person guiding them: planning a phase, briefing or starting a member, doing a task, reviewing, merging, picking a tool for a task, handing over or recovering after a stop.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Working with an agent team

The team and its rules were set up with `../agent-team/SKILL.md`, a code project's tools with `../new-repo/SKILL.md`. This skill is the everyday loop. The project's rule card (`team/rules.md`) comes first: where it and this skill differ, the rule card wins, because the team changes its rules as it learns.

Talk with the owner as "Talking with the owner" in `../agent-team/SKILL.md` says, including what "start a fresh agent" means; a review done without one isn't independent, so tell the owner. Offer a tip from `../agent-team/po-tips.md` when they have to decide something.

## Where things live

Code lives on `main`, each change on its own branch. The team's notes live on the `team` branch, checked out as the `team/` folder ("Where the team's notes live" in `../agent-team/SKILL.md`); commit them from inside `team/`. Git's everyday commands are in `../new-repo/SKILL.md`; ask the lead before anything destructive.

**On a Docs team,** everything is in the owner's Drive folder, and the team works only there. There is no git: where this skill says commit or push, make sure the doc is written.

## The loop, for one piece of work

1. **The owner says what they want.** The lead turns it into a plan in `team/plans/`, headed by the pre-Go checklist (what it's for, permissions it may need, an estimate with a cut line, clear points, how a "no" will be proven): small tasks, each with one owner, its own branch and its own files where possible, and what "done" means.
2. **The reviewer passes the plan,** then the owner says "Go". The owner is asked only after the reviewer has passed it.
3. **Each task gets a task issue** (on the code host, a file in `team/tasks/` without one, or a doc in the `tasks` folder on a Docs team): goal, brief, budget, done-when, outputs, and a Status section the member keeps current. The issue is the member's brief and memory. Templates for this and everything else: `team/templates.md`.
4. **The member is started fresh** from its card and the task issue, and works on its own branch (`git switch -c <short-task-name>`). Tasks go to whichever developer is free, in any area; the brief names the specialists to ask, or the lead if the team has none for that field.
5. **Code and tests together.** Every change in behaviour gets a test; every bug fix gets a test that fails before the fix. After each edit, run `fmt <file>` and `lint <file>`. Commit small steps with a message saying what and why; the git hooks run `check` and `audit` (and refuse commits straight on `main`), and a failure is fixed, never skipped (`--no-verify` is off-limits).
6. **Push and open a pull request,** with what changed, why, how it was tested and, for any non-trivial algorithm, the libraries considered (rule 3 on the rule card).
7. **The reviewer reviews it** against the task brief, with CI green. Findings come back most serious first; the same member fixes them, and the reviewer re-checks. Nothing reaches the owner as "passing" before that re-check.
8. **Merge** as the owner decided at setup (by default the lead, once the reviewer approves), then delete the branch.
9. **The lead tells the owner** what changed, plainly: what works, what failed, what was skipped, what needs their decision.

**On a Docs team,** steps 4 to 8 have no branches, tests or pull requests. The member writes its change as suggestions or in a "Proposed" section, never straight into the owner's text; the reviewer checks it against the brief; whoever accepts changes (by default the lead) takes it in. The lead keeps the state doc current, so a fresh agent can pick up.

## Rules that matter every day

- **Libraries before own code** (rule 3 on the rule card, which a Docs team words for methods). Look at what the project already uses, then the field's standard tools, and ask the field's specialist (or the lead). "Avoids a dependency" is not a reason by itself. A few lines of textbook formula isn't an algorithm; a loop that iterates to an answer is.
- **The reviewer sees everything first:** every change, plan and result, before the owner.
- **Ask the topic's owner, don't guess.** A member about to rely on something outside its role asks one short question of the member who owns it (started fresh from its card) and records the question and answer in the task issue; the member answers the way its card's *When consulted* line says. A question is a consult; real work becomes a task.
- **Ask the lead, not the owner.** Members bring questions to the lead; the lead takes to the owner only what the owner decides, one question at a time, using the owner-question template (the question, why only they can answer, options, a pick, what waits on it).
- **Passing remarks are input.** Something the owner mentions in passing goes to whoever owns that topic, who decides. A requirement is what the owner calls one.
- **Report plainly.** Failures, skipped checks and decisions made without the owner are reported as plainly as successes.
- **Every result can be reproduced.** The command or script that produced a number lives in the repository, not in a temporary folder; on a Docs team, its sheet or source is in the folder.

## Tools are picked per task too

A Docs team's tools are Docs and Sheets; ask the owner before using anything else. On a code team, the tools chosen at setup are a start, written in `TOOLS.md` at the top of the project. When a task needs something new (a library, a test tool, a database) or a tool fails on this machine:

1. Check what the project and the machine already have, then the language's standard choice (`../new-repo/pipeline.md` lists common options per job).
2. Prefer a well-known tool over writing your own; that's the library rule again.
3. Ask the owner before installing anything on their machine or using a new app or connector. Adding a package to the project's own dependencies goes through the pull request like any change.
4. Record the choice and its reason in `TOOLS.md` and in the pull request.

If a tool can't be installed here, the git hooks fail closed and say so. A fallback that skips a check must be asked for and prints DEGRADED, and CI must still pass before merging.

## Running the team (the lead)

- **Fresh agents per task.** Start every member fresh from its card and its task issue. Don't keep a member running into its next task: its context only grows, and it carries the last task's details into the next. Within one task, keep the same agent for review fixes.
- **Cap the agents** running at once, not counting the lead (one per developer plus the reviewer is a good start), and set the order.
- **Phases.** Work in phases: a plan, the reviewer's pass, the owner's Go, the work, a stop. At the stop, report to the owner and post the next plan, then wait for Go.
- **Budget.** If usage costs money or has a limit, estimate each task, ask the owner for a reading at each finished task, cut a task that runs well over, and stop every task at a pushed point before the owner's hard stop.
- **Heavy jobs** (long simulations, big builds, searches) go through the lead, one at a time per machine, so they don't fight over it.

## Keep the state, hand over, recover

- **The state file** (`team/state.md`), written only by the lead: the current phase and its deadline, the budget so far, a Running table (what, who, command, where the output goes, what done looks like, the result), outages, and short timestamped log entries. Commit and push it (from inside `team/`) before starting anything it records, because a restart reads only what is pushed. Move finished phases to `team/state-archive.md` at each stop.
- **Keep the rules current.** When the owner changes direction, the rule card is updated past the reviewer before the next Go, so a passing change of mind doesn't get lost or harden by accident.
- **Planned clear.** When a long-running session's context grows large (well before the model's limit, for example half of it), it writes a handover note (what is running, what waits, the next step, what to read first; template in `team/templates.md`, saved as `team/handovers/<member>.md`), pushes everything, and is restarted fresh with the restart prompt from `team/templates.md`: it reads its card, the note and the end of the state file, says which model it's on, and has the restart logged (the lead logs it; anyone else asks the lead). Two long-running members (say the lead and the CTO) can restart each other.
- **Recovery.** After a crash or a usage-limit stop, the lead restarts itself with the restart prompt, reads the end of the state file and the open task issues' Status sections, checks every row of the Running table for work that stopped (each gets a line under Outages and is restarted or re-planned), and resumes from the last pushed point. Nothing lives only in a session's head.
