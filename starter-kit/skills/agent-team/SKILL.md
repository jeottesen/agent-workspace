---
name: agent-team
description: Use when someone wants a team of AI agents (an agent team, plain or themed) to build a project with them, when adding a member to such a team, or when its roles, rules or review chain need sorting out. Sets the team up on a git project with tests and checks, as a guided conversation that starts from the owner's problem.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Setting up an agent team

An agent team is a small team of AI agents that works for one person, the **owner** (the product owner, or PO). It is an ordinary small software team: a lead who plans, general developers who write the code, a reviewer who checks everything, specialists the developers can ask, written rules, and tested code. The owner decides what to build and leaves how to the team. At the end the owner may give the team a theme (night animals, fish, robots, anything); without one, it stays plain and professional.

A team pays off for work with several parts that runs for weeks. For something smaller, `../start-here/SKILL.md` finds an easier option, and it's fine to say so before starting.

Guide the owner as `../start-here/guiding.md` says. This skill sets the team up; day-to-day work afterwards is `../team-work/SKILL.md`. Files next to this one: `templates.md` (every team document). The project needs a git repository with tests and checks: if it doesn't have one, do `../machine-setup/SKILL.md` and `../new-repo/SKILL.md` first, or the plan-only start below.

There are five steps. Say where you are as you go ("step 3 of 5: the team"). The owner can stop at any step: write progress in `team/setup-progress.md` as you go, and when you start, if that file exists, carry on from where it says.

## Plan-only start, with no git yet

If the owner can't or won't install git now, the team can still plan. Say plainly what that means: the team can write its plans, but can't keep tested code yet. Do steps 1, 3 and 4, write the team page, the cards and the rule card from step 5 in a `team/` folder, and stop before the first plan. Write in `team/setup-progress.md` that steps 1, 3 and 4 are done and that setup resumes at step 2, with the rest of step 5 still to do. Tell the owner how to pick it up: once git is installed, ask the agent to carry on with the setup; it runs `machine-setup` and `new-repo`, then this skill again, which carries on from `team/setup-progress.md`. Step 2 moves the `team/` folder onto its own branch, and the reviewer reviews it all in step 5.

## 1. The owner's decisions

If the owner came through `start-here`, the problem and the result are already answered: read them back in two lines and go on. Otherwise ask the two questions in `../start-here/SKILL.md` ("Ask what they're trying to do") first. If they said to skip questions, ask only for the problem in a line, if you don't have it, and take every default below, written as starting guesses they can change. Then, one at a time (or batched, if they asked):

1. **The first version.** "What's the smallest version you'd actually use?" and "What can wait until later?" Default: propose a first slice from their answers.
2. **Limits.** "Is there anything the team can't change: where it runs, data it must use, a date?" Default: none beyond what they've said.

Three more have defaults, so ask them together as one numbered list with the default for each; one "yes" accepts them all:

- **What the owner decides** and what they want to hear about. Default: the owner decides what to build, says "Go" on each plan, and decides what is finished; the team decides how, and asks first before spending past the budget, changing what gets built, or making anything public.
- **Who merges what**, that is, who lets a change join the main version of the project. Default: the team's lead merges code once the reviewer approves, and the owner merges nothing unless they ask to.
- **The budget**, if agent usage costs them money or has a weekly limit: a comfortable amount and a hard stop. Default: no hard stop unless they want one (offer it), and the lead reports what each phase used.

Offer the product owner tip that fits from `../start-here/po-tips.md` with a question, if they want tips. Write the answers in `team/rules.md` (from the rule card in `templates.md`) as **owner decisions**, in the owner's own words. Everything else the team decides for itself and writes down why.

## 2. Give the team's documents their own branch

Say: "The team keeps its notes (rules, members, plans) on their own branch, so the code's history stays about the code." Offer to explain why. Add `/team/` and `/.team-setup/` to the project's `.gitignore` (if they aren't there yet) on a branch and merge it into `main`, then set up the `team` branch as "Where the team's documents live" below describes. With a code host, push it once: `git -C team push -u origin team`. Tell the owner where things are in two lines: "Your code lives on the `main` branch. The team's notes live on their own branch called `team`, which you see as the `team/` folder."

## 3. Pick the team

Recommend a small start from the roles below, show them the table if they'd like to see the options, and let the owner pick. The team is shaped like a real one: a few **general developers** who each pick up the next issue in any area, and **specialists** who know one field and advise them. Don't make one developer per narrow job. A role is a job description, not a fence; members use judgment at the edges and say so when they step outside.

| role | does | writes code? |
|---|---|---|
| **Lead** (supervisor, project manager) | plans the work, writes task briefs, reviews what comes back, keeps the state file, talks to the owner | no: its time goes to planning and review |
| **Developer** (general) | any issue, in any area: code, tests, tools; asks a specialist when needed | yes |
| **Reviewer** | reviews every change, plan and result before the owner sees it; decides what is ready to merge | never, so the review stays independent |
| **CTO** | the team's rules and coding standards | no |
| **HR** | roles, who owns what, who to ask; writes new members' cards | no |
| **Specialist** (one per field the project needs, e.g. geometry, a framework, testing, security) | knows its field: how things are usually done, which libraries exist; answers the developers' questions and checks the parts of a plan or change in its field when asked | no |
| **Prototype builder** | tries one idea in its own branch, to answer one question | yes |
| **Scribe** | docs, reports, a plain-language log | no |

Default start: **4 members**: a lead, two general developers and a reviewer. A member costs only while it works on a task; a second developer lets two tasks run at once, which spends faster but finishes sooner. If the owner set a hard budget stop in step 1, recommend one developer. The lead also covers CTO and HR until the team grows. Add a specialist when the developers keep needing the same knowledge, and another developer when issues wait for one. Reuse a role before adding a new one (a specialist in another field is another member of the Specialist role).

Only developers and prototype builders write code that is kept. Anyone may write a throwaway script to check a number, and hands anything worth keeping to a developer.

## 4. A theme, if the owner wants one

Ask: "Would you like the team to have a theme, like night animals, fish or robots, or keep it plain and professional?" Default: plain. If the owner already said ("keep it professional"), don't ask: say which you're doing in one line. Offer a PO tip only if they ask; this one is theirs to pick for fun, not a decision about the project.

**Plain:** each member is named by its role (Lead, Developer 1, Developer 2, Reviewer; a specialist by its field, such as Geometry Specialist), and writes in a clear, direct, professional voice. The team takes the project's name ("Support Inbox team"). No naming agents are needed: write the cards in step 5.

**Themed:** each member gets a figure from the theme (a moth, a pufferfish, a welding robot) and a name, written in words, with no emoji, and a voice that fits the theme, light and never at anyone's expense. Say why they pick alone, in a sentence: "Agents copy each other's names, so each member picks its own figure first, alone, and only then its name." For each member, one at a time:

1. **Start a fresh agent** with only the naming brief from `templates.md` (the theme, its role, what the role does). Start it somewhere that holds no team files and loads no project instructions: an empty folder, no file or tool access if you can, because a project's instruction files often name its members. If that isn't possible, tell it to read nothing until it has written its figure and name. Don't suggest figures or names, and give no examples.
2. **It picks its figure first** and writes it down, with one line on why it suits the role.
3. **Then it picks its name**, inspired by its figure and role.
4. **Then compare.** You (the agent running this setup) check the pick against the members already named; HR does this once it exists. Figures and names must be unique. On a clash, the newer member picks again, shown only the taken figures, not the names.
5. **Record the pick as made** on its card. Nobody renames a member but the member itself.

Show the owner each new member as it arrives. If you couldn't start fresh agents and named the members yourself, say so, because the names weren't picked independently. Then offer the owner a team name in the theme, or two to choose from. Later hires pick the same way, in the team's theme. The owner can add a theme, or drop one, any time later: the members pick (or drop) their names then, and the cards and team page change by pull request.

## 5. Write the team documents and the first plan

In the project's `team/` folder, from `templates.md`: the team page with its role table (`team/README.md`), one card per member (`team/members/`, from step 4), the rule card (`team/rules.md`, started in step 1), the state file (`team/state.md`), a `team/plans/` folder for plans and, if there is no code host, a `team/tasks/` folder for task issues. Copy the kit's `templates.md` to `team/templates.md`, so the team has its own templates and can change them (on a plain team, leave out the naming brief and the clash re-pick). Add the team's lines from `templates.md` under the title of the project's `AGENTS.md` (written by `new-repo`; create it if missing), pointing at `team/rules.md` and at the `team-work` skill, with the kit's path if the skills aren't installed.

Until now, setup has written the team's documents straight to `team`. Commit the rest on two branches: the team documents on a branch off `team` (commit the setup progress to `team` first, then from inside `team/`: `git switch -c team-setup`), and the `AGENTS.md` change on a branch off `main`. Open a pull request for each, against `team` and against `main` (or, with no code host, ask the reviewer to review both branches), and let the reviewer review them. The reviewer also reads in full everything setup already put on `team`, and any fixes go on `team-setup`: the team's first reviewed pull requests are its own setup, which shows the owner the whole loop once.

Finally the lead writes the first small plan in `team/plans/`, headed by the pre-Go checklist from `templates.md`, the reviewer passes it, and the owner says "Go". Before they answer, offer a PO tip on reading a plan. From here, use `../team-work/SKILL.md`. Tell the owner in one line that they can ask the team anything, any time, including "how should I answer this as the PO?".

## Where the team's documents live

The team's documents (`team/`: rules, cards, templates, state, plans, handover notes, setup progress) live on their own branch, `team`, which shares no history with `main`. It is checked out as the `team/` folder inside the project (a git worktree), and `main` ignores that folder. So the code's history stays about the code, the team's notes can change without touching it, and every path in this kit (`team/rules.md` and so on) still works.

Set it up in step 2, from the project folder:

In a POSIX shell (on Windows, Git Bash, which comes with git):

```sh
mv team .team-setup                  # set aside what step 1 wrote
git worktree add --detach team       # a second checkout, in the team/ folder
git -C team checkout --orphan team   # a new branch with no history
git -C team rm -rfq .                # empty it
cp -r .team-setup/. team/ && rm -rf .team-setup
git -C team add -A && git -C team commit -m "Start the team's documents"
```

After that:

- **Commit team documents from inside `team/`** (or with `git -C team ...`): those commits go to the `team` branch.
- **Working notes go straight on:** the state file, handover notes, a task's Status section and the setup progress are committed and pushed directly to `team`.
- **Rules, cards, the team page, the templates and each plan go past the reviewer** like any change: on a branch off `team`, with a pull request against `team` when there's a code host.
- **No checks run there.** The git hooks and CI belong to `main`, and the `team` branch holds only documents. Never put a password or key in a team document.
- **A new copy of the project** (cloned on another computer) gets the folder back with `git fetch origin team` and `git worktree add team team`. `AGENTS.md` on `main` says so.
- **If the owner would rather keep it simple**, `team/` can live on `main` instead: skip the branch, drop `/team/` from `.gitignore`, and commit it with the code. Then the working notes go on a branch and get merged like everything else, because the hooks keep commits off `main`.

Tell the owner where they are whenever it matters ("I've saved that to the team's notes, on the `team` branch"), so the two branches never surprise them.

## The team's rules (put these in the rule card)

Keep the rule card to about a page (under about 750 words): numbered rules are hard, everything else goes in reference files the card points to. Tag every number with where it came from: `[owner decision]`, `[measured: source]` or `[starting guess]`, so a guess never hardens into a gate. The team owns its rules, tools and pipeline and changes them as it learns, like any software team; the owner's decisions stay as the owner wrote them.

- **Ownership.** The owner decides what to build, says Go on plans, and decides what is finished. The lead owns the project files and the state file. The CTO and HR own the team documents and standards (the lead until they exist).
- **The reviewer sees everything first.** Every code change, design, plan and result goes past the reviewer before it reaches the owner. Nothing is reported as "passing" or "all checks pass" to the owner until the reviewer has re-checked it. The owner is asked for a decision only after the reviewer has passed the plan.
- **Libraries before own code.** Before writing a non-trivial algorithm (a solver, optimiser or search, a mesher, a geometry or distance kernel, a path finder, interpolation or another numerical method, a parser, a scheduler or queue), look for a library: what the project already uses, then the field's standard tools. Record the libraries considered, and why each doesn't fit, in the pull request ("avoids a dependency" is not a reason by itself). Prototypes record it in their draft PR or task issue. The reviewer sends back a home-made algorithm without that record. Agents happily write their own solver, and it is usually worse than the library they didn't look for.
- **Tests with every change**, and the pipeline green before every merge.
- **Prototypes are throwaway.** A prototype answers one question; keep the answer and its evidence, not the code.
- **Passing remarks are input.** Something the owner mentions in passing is input for whoever owns that topic, not a requirement. A requirement is what the owner calls one.

## What went wrong before

- On a themed team, agents that could see each other's names seeded each other's names. Picking a figure first, alone, fixed it.
- A team wrote its own flow solver and optimiser; the solver was poor and nobody had checked for a library.
- Designs were shown to the owner as passing before the reviewer had seen them.
- An owner's passing remark ("about 45 degrees?") hardened into a rule nobody could change.
- Keeping one agent running from task to task grew its context huge and burned the budget: start members fresh for each task.
- Team documents were sent to the owner to merge because no file said who owned them.
- Scripts that produced a result lived in a temporary folder and were lost: every result's command lives in the repository.
