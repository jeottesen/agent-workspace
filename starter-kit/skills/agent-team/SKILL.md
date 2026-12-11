---
name: agent-team
description: Use when someone wants a team of AI agents (an agent team, plain or themed) to work on something with them, in documents or in code, when adding a member to such a team, or when its roles, rules or review chain need sorting out. Starts from the owner's problem, says plainly why a team helps and what it costs, and sets up a repository with tests only when the team writes code.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Setting up an agent team

An agent team is a small team of AI agents that works for one person, the **owner** (the product owner, or PO). It is shaped like an ordinary small team: a lead who plans, general helpers (developers, on a code team) who do the work, a reviewer who checks everything, specialists the helpers can ask, and written rules. The owner decides what to do and leaves how to the team. At the end the owner may give the team a theme (night animals, fish, robots, anything); without one, it stays plain and professional.

A team can work in **documents** (a training and meal plan, a research report) or in **code** (with git, tests and checks). It pays off for several goals or parts, or work that runs for weeks. For something smaller, `../start-here/SKILL.md` finds an easier option; say so before starting.

**Say why, and what it costs,** if the owner hasn't heard it yet, in a sentence or two with their own work as the example: a member for each part, a reviewer who checks their work before the owner sees it, a lead who keeps track; in return, more setup, and more agent usage: each member working on a task uses about what one chat doing it would, so a team of four can use several times as much as one agent. On a plan with a usage limit that means reaching it sooner; when paying per use, a bigger bill. Members work only when the owner starts them or opens the team, so say what keeps it going (for example, a weekly check-in the owner opens).

Guide the owner as `../start-here/guiding.md` says. This skill sets the team up; day-to-day work is `../team-work/SKILL.md`. Next to this file: `templates.md` (every team document). The owner can stop any time: keep `team/setup-progress.md` current (what's done, what's next), and if it exists when you start, carry on from it.

## Documents or code

Ask, unless it's plain: "Will the team write code, or work in documents?"

- **A document team** needs nothing installed. Its notes (rules, cards, plans, state) go in a `team/` folder where you were started, or, if the owner prefers and a doc tool is connected, in a folder there that they name. The work itself goes where the owner wants it. Skip everything below about git, branches, tests and pull requests.
- **A code team** needs a git repository with tests and checks: if there isn't one, do `../machine-setup/SKILL.md` and `../new-repo/SKILL.md` first. If git can't be installed yet, start as a document team in a `team/` folder and say plainly what that means: the team can plan, but can't keep tested code. Once git is in, `new-repo` keeps `team/` out of `main`, and you move it onto the `team` branch (below) and have the reviewer read it all.

## The owner's decisions

If the owner came through `start-here`, read the problem and the result back in two lines and go on. Otherwise talk it through first, as "Talk it through" in `../start-here/SKILL.md` says. If they said to skip questions, ask only for the problem in a line, and take every default below as a starting guess they can change. Then, one at a time:

1. **The first version.** "What's the smallest version you'd actually use?" and "What can wait?" Default: a first slice from their answers.
2. **Limits.** "Is there anything the team can't change: where it runs, data it must use, a date?" Default: none beyond what they've said.

Three more have defaults, so ask them together as one numbered list; one "yes" accepts them all:

- **What the owner decides** and wants to hear about. Default: the owner decides what to do, says "Go" on each plan, and decides what is finished; the team decides how, and asks first before spending past the budget, changing what gets done, or making anything public.
- **Who approves finished work:** on a code team, who merges a change into the main version. Default: the lead, once the reviewer approves; the owner only if they ask to.
- **The budget**, if agent usage costs them money or has a limit: a comfortable amount and a hard stop. Default: no hard stop unless they want one (offer it), and the lead reports what each phase used.

Offer the product owner tip that fits from `../start-here/po-tips.md` with a question, if they want tips. Write the answers in `team/rules.md` (from the rule card in `templates.md`) as **owner decisions**, in the owner's own words. Everything else the team decides for itself and writes down why.

On a code team, give the team's notes their own branch now, as "Where a code team's documents live" says; what you've written so far moves with it.

## Pick the team

Recommend a small start, show the table if they'd like the options, and let the owner pick. **General helpers** each pick up the next task in any area; **specialists** know one field and advise them. Don't make one helper per narrow job. A role is a job description, not a fence.

| role | does | does the work itself? |
|---|---|---|
| **Lead** | plans the work, writes task briefs, reviews what comes back, keeps the state file, talks to the owner | no: planning and review |
| **Helper** (a developer, on a code team) | any task in any area: a section of a document, or code, tests and tools; asks a specialist when needed | yes |
| **Reviewer** | reviews every change, plan and result before the owner sees it | never, so the review stays independent |
| **CTO** | the team's rules and standards | no |
| **HR** | roles, who owns what, who to ask; writes new members' cards | no |
| **Specialist** (one per field: training, nutrition, a framework, mechanics, security) | knows its field and what already exists; answers the helpers' questions and checks the parts of a plan or change in its field | no |
| **Prototype builder** | tries one idea on its own, to answer one question | yes, throwaway |
| **Scribe** | reports and a plain-language log | no |

Default start: **4 members**: a lead, two helpers and a reviewer. A member costs only while it works; a second helper runs two tasks at once, spending faster and finishing sooner. With a hard budget stop, recommend one helper. On a document team with distinct fields (training and food), one helper and a specialist per field often fits better. The lead covers CTO and HR until the team grows. Add a specialist when helpers keep needing the same knowledge, another helper when tasks wait for one.

Only helpers and prototype builders make work that is kept. Anyone may write a throwaway script to check a number, and hands anything worth keeping to a helper.

## A theme, if the owner wants one

Ask: "Would you like the team to have a theme, like night animals, fish or robots, or keep it plain and professional?" Default: plain. If they already said, say which in one line. This one is theirs to pick for fun; offer a PO tip only if asked.

**Plain:** each member is named by its role (Lead, Helper 1 or Developer 1, Reviewer, Nutrition Specialist) and writes in a clear, direct, professional voice. The team takes the work's name ("Fitness Plan team").

**Themed:** each member gets a figure from the theme and a name, in words, no emoji, and a voice that fits, light and never at anyone's expense. Say why they pick alone: "Agents copy each other's names, so each member picks its own figure first, alone, and only then its name." For each member, one at a time:

1. **Start a fresh agent** with only the naming brief from `templates.md`, somewhere that holds no team files and loads no project instructions (an empty folder, no file or tool access if you can). If that isn't possible, tell it to read nothing until it has written its figure and name. Suggest no figures or names.
2. **It picks its figure first** and writes it down, with one line on why it suits the role, **then its name**.
3. **Compare** with the members already named (HR does this once it exists). Figures and names must be unique; on a clash, the newer member picks again, shown only the taken figures.
4. **Record the pick** on its card. Nobody renames a member but the member itself.

Show the owner each new member. If you couldn't start fresh agents and named them yourself, say so. Then offer a team name in the theme. Later hires pick the same way. The owner can add or drop a theme later: the members pick or drop their names then.

## Write the team documents and the first plan

In the team's folder, from `templates.md`: the team page (`team/README.md`), one card per member (`team/members/`), the rule card (`team/rules.md`), the state file (`team/state.md`), `team/plans/`, and `team/tasks/` for task issues when there is no code host. Copy `templates.md` to `team/templates.md`, so the team can change its own templates (on a plain team, leave out the naming brief and the clash re-pick).

**A code team** also gets the team's lines from `templates.md` under the title of the project's `AGENTS.md` (create it if missing), pointing at `team/rules.md` and the `team-work` skill. Setup so far wrote straight to `team`; commit the rest on two branches: the team documents on `team-setup` off `team` (commit the setup progress to `team` first, then from inside `team/`: `git switch -c team-setup`), and the `AGENTS.md` change on a branch off `main`. Open a pull request for each (with no code host, ask the reviewer to review both branches).

**On every team,** the reviewer reads all the setup documents in full before the first plan, and fixes go back through the reviewer: the team's first review is its own setup, which shows the owner the whole loop once.

Then the lead writes a small first plan in `team/plans/`, headed by the pre-Go checklist, the reviewer passes it, and the owner says "Go". Offer a PO tip on reading a plan. From here, use `../team-work/SKILL.md`. Tell the owner they can ask the team anything, any time, including "how should I answer this as the PO?".

## Where a code team's documents live

The team's documents (`team/`) live on their own branch, `team`, which shares no history with `main`. It is checked out as the `team/` folder inside the project (a git worktree), and `main` ignores that folder. So the code's history stays about the code, and every path in this kit (`team/rules.md` and so on) still works. Tell the owner in two lines: "Your code lives on `main`. The team's notes live on their own branch, `team`, which you see as the `team/` folder."

Add `/team/` and `/.team-setup/` to `.gitignore` on a branch and merge it into `main`, if they aren't there. Then, from the project folder, in a POSIX shell (on Windows, Git Bash, which comes with git):

```sh
mv team .team-setup                  # set aside what's been written so far
git worktree add --detach team       # a second checkout, in the team/ folder
git -C team checkout --orphan team   # a new branch with no history
git -C team rm -rfq .                # empty it
cp -r .team-setup/. team/ && rm -rf .team-setup
git -C team add -A && git -C team commit -m "Start the team's documents"
```

With a code host, push it once: `git -C team push -u origin team`. After that:

- **Commit team documents from inside `team/`** (or with `git -C team ...`).
- **Working notes go straight on:** the state file, handover notes, a task's Status section and the setup progress are committed and pushed directly to `team`.
- **Rules, cards, the team page, the templates and each plan go past the reviewer:** on a branch off `team`, with a pull request against `team` when there's a code host.
- **No checks run there;** they belong to `main`. Never put a password or key in a team document.
- **A new copy of the project** gets the folder back with `git fetch origin team` and `git worktree add team team`.
- **If the owner would rather keep it simple**, `team/` can live on `main`: skip the branch, drop `/team/` from `.gitignore`, and commit it with the code, working notes on a branch like everything else.

## The team's rules

The rule card in `templates.md` holds the rules every team starts with; on a document team, leave out the ones about tests and the git hooks. Keep the card to about a page: numbered rules are hard, everything else goes in reference files it points to. Tag every number `[owner decision]`, `[measured: source]` or `[starting guess]`, so a guess never hardens into a gate. The team owns its rules and changes them as it learns; the owner's decisions stay as the owner wrote them.

## What went wrong before

- On a themed team, agents that could see each other's names seeded each other's names. Picking a figure first, alone, fixed it.
- A team wrote its own flow solver and optimiser; it was poor, and nobody had checked for a library.
- Designs were shown to the owner as passing before the reviewer had seen them.
- An owner's passing remark ("about 45 degrees?") hardened into a rule nobody could change.
- Keeping one agent running from task to task grew its context huge and burned the budget: start members fresh for each task.
- Team documents were sent to the owner to merge because no file said who owned them.
- Scripts that produced a result lived in a temporary folder and were lost: every result's command lives in the repository.
