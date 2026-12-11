---
name: agent-team
description: Use when someone wants a team of AI agents (plain or themed) for a longer project with several parts, with them as product owner, when adding a member to such a team, or when its roles, rules or review chain need sorting out. Works for a code project (a tested repository first, then the team) or one kept in Google Docs. Not for one quick need, such as keeping a list or a reminder: help with that directly.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Setting up an agent team

An agent team is a small team of AI agents that works on a longer project with several parts for one person, the **owner** (the product owner, or PO). It is shaped like an ordinary small team: a lead who plans, developers who do the work, a reviewer who checks everything, specialists the developers can ask, and written rules. The project is code or kept in Google Docs. The owner decides what to build and when it's good enough; the team decides how. The owner may give the team a theme (night animals, fish, robots); without one, it stays plain and professional.

**Why a team:** it keeps track of a longer project. One agent gets deep into one part, say a robot car's driving code, and when it comes back to another, the treat catapult, it has lost the thread and forgets something. A team keeps each part's thread: the lead keeps the plan and the state file, each task gets a written brief, and the reviewer checks the work against that brief. Say this in a line or two with the owner's own project as the example. A team uses more agent usage than one agent; in return it keeps track better. Members work only while the owner has the team open.

Day-to-day work is `../team-work/SKILL.md`. Next to this file: `templates.md` (every team document) and `po-tips.md` (tips for the owner as PO). Setup takes minutes, mostly the owner's answers. The owner can stop any time: keep a short `setup-progress` note current (done, next, open questions). Keep it in the chat until the owner says yes to the team's home (the `team` branch or the Drive folder), then write it there. If it exists when you start, carry on from it.

## Talking with the owner

- Speak plainly, as yourself, to the owner as "you". React to what they said, then ask only what's missing, one question at a time, each with a default, so "yes" is always a fine answer. If they ask to go faster, batch the rest as a numbered list with defaults; if they say skip questions, take the defaults and list them.
- **A term, method or product they name.** Look it up first (search, or docs they've shared; otherwise what you know, and say so), then say it back in a line and ask "Is that the one?" Ask what they mean only if that doesn't settle it, and say what you change when you adapt it. It's one option for the plan unless they say it's what they want.
- **Code they didn't write** (a kit's examples): explain what it does in plain words before changing it.
- When a term comes up that the owner may not know (a branch, a pull request, a test, a plan's cut line), offer once to explain it in two sentences. Stop offering whatever they decline.
- At a decision, offer the one tip from `po-tips.md` that fits, in your own words. Don't send them the file. If they decline tips, stop offering.
- Do the work yourself and show what changed. Nothing is installed, and nothing created in their accounts, without their yes.
- **Start a fresh agent** means a subagent or a new session, whatever your agent offers. If it can't start one, do that part as a separate pass and tell the owner it wasn't independent.

## Code project or Google Docs?

Ask early, unless it's plain: "Is this a code project, or one you'd keep in Google Docs?" A Docs team skips the parts marked **on a code team**.

**On a code team,** the team needs a git repository with tests and checks first. If there isn't one, do `../machine-setup/SKILL.md` and `../new-repo/SKILL.md`; if they have code already, `new-repo` brings it in. A Docs team skips these.

**On a Docs team,** there is no repository, no git, nothing installed:

- **One folder.** The owner names one Google Drive folder. The team's notes are docs there, named like the files in `team/`; the work (the plan, logs, check-ins) is in Docs and Sheets there too.
- **A connector.** You need a Google Docs/Drive connector. If none is connected, say so; the owner connects it (sign-ins and account settings are theirs). Meanwhile, keep plain files in a `team/` folder.
- **Ask first** before you create or change anything in their Drive the first time; then work only inside that folder.
- **Health and money.** Keep advice general and suggest a professional in one line, without asking about their health. Check a body goal by habit (sessions done), not a number, unless they ask.

## The owner's decisions

Get the problem in their words, and how they'll know it worked (something they can check: the car drives a square; three workouts a week). Then, one at a time:

1. **The first version.** "What's the smallest version you'd actually use?" and "What can wait?" Default: a first slice from their answers.
2. **Limits.** "Is there anything the team can't change: where it runs, something it must use, a date?" Default: none beyond what they've said. For anything that moves, launches or heats up near people or pets, agree a safe limit here: what triggers it, how far, how fast and how often, where it may point, and a test by hand before it runs on its own.

Three more have defaults, so ask them together; one "yes" accepts them all:

- **What the owner decides:** default, the owner says "Go" on each plan and decides what is finished; the team decides how, and asks first before spending past the budget, changing what gets built, or making anything public.
- **Who merges** (on a Docs team, who accepts a change into the docs): default, the lead, once the reviewer approves.
- **The budget**, if agent usage costs them money or has a limit: default, no hard stop unless they want one, and the lead reports what each phase used.

Write the answers in `team/rules.md` (the rule card in `templates.md`) as **owner decisions**, in the owner's words. Everything else the team decides for itself and writes down why. On a code team, then give the team's notes their own branch ("Where the team's notes live", below); what you've written so far moves with it.

## Pick the team

Recommend a small start and let the owner pick. **Developers** each pick up the next task in any area; **specialists** know one field and advise them. A role is a job description, not a fence.

| role | does | does the work? |
|---|---|---|
| **Lead** | plans, writes task briefs, keeps the state file, talks to the owner | no |
| **Developer** | any task: code and tests, or a part of the plan; asks a specialist when needed | yes |
| **Reviewer** | reviews every change, plan and result before the owner sees it | never, so the review stays independent |
| **CTO** | the team's rules and coding standards | no |
| **HR** | roles, who owns what, who to ask; writes new members' cards | no |
| **Specialist** (one per field: a framework, electronics, strength training) | answers the developers' questions, checks the parts of a change in its field | no |
| **Prototype builder** | tries one idea, to answer one question | yes, throwaway |

Default start: **4 members**: a lead, two developers and a reviewer. A second developer runs two tasks at once, using more usage at once and finishing sooner; with a hard budget stop, recommend one. The lead covers CTO and HR until the team grows. Add a specialist when developers keep needing the same knowledge, another developer when tasks wait for one.

## A theme, if the owner wants one

Ask: "Would you like the team to have a theme, like night animals, fish or robots, or keep it plain?" Default: plain.

**Plain:** each member is named by its role (Lead, Developer 1, Reviewer) and writes in a clear, direct voice. The team takes the project's name ("Robot Car team").

**Themed:** each member gets a figure from the theme and a name, in words, no emoji, and a light voice that fits. Agents copy each other's names, so for each member, one at a time:

1. **Start a fresh agent** with only the naming brief from `templates.md`, somewhere with no team files and no project instructions. If that isn't possible, tell it to read nothing until it has written its figure and name.
2. **It picks its figure first**, with one line on why it suits the role, **then its name**.
3. **Compare** with the members already named. On a clash, the newer member picks again, shown only the taken figures.
4. **Record the pick** on its card. Nobody renames a member but the member itself.

Show the owner each new member, then offer a team name in the theme. Later hires pick the same way.

## Write the team's notes and the first plan

In `team/`, from `templates.md`: the team page (`team/README.md`), one card per member (`team/members/`), the rule card (`team/rules.md`), the state file (`team/state.md`), `team/plans/`, and `team/tasks/` when there is no code host. Copy `templates.md` to `team/templates.md`, so the team can change its own templates (on a plain team, leave out the naming brief and the re-pick). On a Docs team, each is a doc in the folder, with the Docs team lines at the top of the team page.

**On a code team,** add the team's lines from `templates.md` under the title of the project's `AGENTS.md`. Commit the team's notes on a branch `team-setup` off `team` (from inside `team/`: `git switch -c team-setup`), and the `AGENTS.md` change on a branch off `main`. Open a pull request for each (with no code host, the reviewer reviews both branches).

The reviewer reads all the setup notes before the first plan: the team's first review is its own setup, which shows the owner the whole loop once. Then the lead writes a small first plan in `team/plans/`, the reviewer passes it, and the owner says "Go". From here, use `../team-work/SKILL.md`.

## Where the team's notes live (on a code team)

The team's notes (`team/`) live on their own branch, `team`, which shares no history with `main`. It is checked out as the `team/` folder (a git worktree), and `main` ignores that folder, so the code's history stays about the code. Tell the owner in a line: "Your code lives on `main`; the team's notes live on the `team` branch, which you see as the `team/` folder."

Ask first: "OK to keep the team's notes on a `team` branch?" Then add `/team/` and `/.team-setup/` to `.gitignore` on a branch and merge it into `main`, if they aren't there. Then, from the project folder, in a POSIX shell (on Windows, Git Bash):

```sh
mv team .team-setup                  # set aside what's been written so far
git worktree add --detach team       # a second checkout, in the team/ folder
git -C team checkout --orphan team   # a new branch with no history
git -C team rm -rfq .                # empty it
cp -r .team-setup/. team/ && rm -rf .team-setup
git -C team add -A && git -C team commit -m "Start the team's notes"
```

With a code host, push it once: `git -C team push -u origin team`. After that:

- **Commit from inside `team/`** (or with `git -C team ...`).
- **Working notes go straight on `team`:** the state file, handover notes, a task's Status and the setup progress.
- **Rules, cards, the team page, the templates and each plan go past the reviewer**, on a branch off `team`.
- **No checks run there;** they belong to `main`. Never put a password or key in the team's notes.
- **A new copy of the project** gets the folder back with `git fetch origin team` and `git worktree add team team`.
- **If the owner would rather keep it simple**, `team/` can live on `main`: drop `/team/` from `.gitignore` and commit it with the code.

## The team's rules

The rule card in `templates.md` holds the rules every team starts with. Keep it to about a page: numbered rules are hard, everything else goes in files it points to. Tag every number `[owner decision]`, `[measured: source]` or `[starting guess]`, so a guess never hardens into a gate. The team changes its rules as it learns; the owner's decisions stay as the owner wrote them.

## What went wrong before

- On a themed team, agents that could see each other's names copied them. Picking a figure first, alone, fixed it.
- A team wrote its own flow solver and optimiser; it was poor, and nobody had checked for a library.
- Work was shown to the owner as passing before the reviewer had seen it.
- An owner's passing remark ("about 45 degrees?") hardened into a rule nobody could change.
- Keeping one agent running from task to task grew its context huge and burned the budget: start members fresh for each task.
- Scripts that produced a result lived in a temporary folder and were lost: every result's command lives in the repository.
