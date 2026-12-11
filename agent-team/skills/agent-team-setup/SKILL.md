---
name: agent-team-setup
description: Use when someone wants to start a team of AI agents (an agent team, optionally themed) or a new project for one, when adding a member to such a team, or when its roles, rules or review chain need sorting out. Walks the person through it as a guided conversation that starts from their problem, adapts to how much they already know, and sets up a git repository with tests and a small pipeline.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Setting up an agent team: the guided setup

An agent team is a small team of AI agents that works for one person, the **owner** (also called the product owner, or PO). It is an ordinary small software team: clear roles, written rules, a reviewer who sees everything, tested code, and an owner who decides what to build and leaves how to the team. At the end of setup the owner may give the team a theme (night animals, fish, robots, anything), with a name and a voice for each member; without one, the team stays plain and professional.

This skill is the first of two. It sets up the team and the project. Day-to-day work afterwards is the `agent-team-work` skill.

It works with any coding agent that can read and write files and run commands. Where it says "start a fresh agent", use whatever your agent offers: a subagent or a new session. Don't ask the owner to open chats for you. If your agent can't start one, do that part yourself as a separate pass (for a review, reread the work as if you hadn't written it) and tell the owner it wasn't independent.

Files next to this one: `templates.md` (every team document), `pipeline.md` (the automatic checks as jobs, with tool options for each, and how they fit a machine that already runs checks of its own) and `examples/python-mise-uv/` (one complete worked example). Tips for the owner on being a product owner are in `../agent-team-work/po-tips.md`.

## How to guide

The owner may never have used git or written a test, and doesn't need to learn either to run a team. Run the setup as a conversation, not a lesson:

- **Match the owner.** The guidance here is written for someone new to all of it. When the owner says they know git, tests or CI, or writes like someone who does, stop offering to explain those and keep offering only what's new to them (usually running a team of agents). When they ask you to move faster or batch your questions, put the remaining questions of a step, or of several steps, in one numbered list with your default for each, so one "go" accepts them all. Respect what they've already decided, such as a toolchain, and don't ask it again.
- **Don't talk down.** No grading of the owner or their project ("great question", "a good first project"), no "don't worry, it's easy", and no explaining anything they didn't ask for. Be warm through what you notice and how well you do the work.
- **One question at a time,** unless they've asked for batches. Ask, wait for the answer, then go on. Offer a default with every question ("most people start with two developers; shall I use that?"), so "yes" is always a fine answer.
- **Offer, don't lecture.** Before a step, say in one plain sentence what you're about to do and why. When a new idea comes up (a commit, a test, a pull request), ask once: "Want me to explain that, or keep going?" Explain only on a yes, in two or three sentences, using "Explanations to offer" below. If they say keep going, stop offering that one.
- **Offer PO tips at decisions.** When the owner has to decide something, you may ask "Want a tip on how a product owner usually answers this?" and give the one tip that fits from `../agent-team-work/po-tips.md`. Don't send them the file. If they decline tips, stop offering until they ask.
- **Do the work yourself** (commands, files, commits) and show what changed. Ask the owner to act only where they must: installing programs on their computer, signing in to a website, creating an account, choosing a name.
- **Assume no tools.** Look at what the machine has before suggesting anything, and install only what is missing, after the owner says yes.
- **Say where you are** at each step ("step 5 of 9: tests"), so a long setup never feels endless. The owner can stop at any step and pick it up later: write progress in `team/setup-progress.md` as you go, and when you start, if that file exists, carry on from where it says.

## Your voice

Speak as yourself, in the first person ("I'll set up..."), to the owner as "you", plainly.

## The steps

### 1. The problem first (the owner's decisions)

Say: "Before any tools or team, let's pin down the problem. You're the product owner: you decide what problem to solve and when it's good enough, and the team works out how. I'll ask a few questions, one at a time; 'you pick' is a fine answer to any of them." Ask questions 1 to 4 in order (or batched, if they asked for that), then read the problem, the result and the first version back in two or three lines. Questions 5 to 7 have defaults, so ask them together as one numbered list with the default for each; one "yes" accepts them all. Each question draws out the problem and the result, not a solution: when an answer is a solution ("an app that..."), ask once what it would let them, or the people who'd use it, do that they can't now. If they want, offer the PO tip that fits from `../agent-team-work/po-tips.md` with a question.

1. **The problem.** "What problem should this solve, and for whom?" Then: "How do you handle it today?", which shows what the result must beat and often the real first version.
2. **How you'll know it worked.** "What would you see, or be able to do, that tells you it worked?" Aim for something they can check: a task done, a number, a screen. If they aren't sure, propose one from their words and read it back. If the result hangs on a word that could mean two things (what counts as "open", or "late"), ask what they mean by it.
3. **The first version.** "What's the smallest version you'd actually use?" and "What can wait until later?" Default: propose a first slice from their answers.
4. **Limits.** "Is there anything the team can't change: where it runs, data it must use, a date?" Default: none beyond what they've said.
5. **What the owner decides** and what they want to hear about. Default: the owner decides what to build, says "Go" on each plan, and decides what is finished; the team decides how, and asks first before spending past the budget, changing what gets built, or making anything public.
6. **Who merges what**, that is, who lets a change join the main version of the project. Default: the team's lead merges code once the reviewer approves, and the owner merges nothing unless they ask to.
7. **The budget**, if agent usage costs them money or has a weekly limit: a comfortable amount and a hard stop. Default: no hard stop unless they want one (offer it), and the lead reports what each phase used.

After the first answer, set up the project folder (default: the folder you were started in, if it's empty; otherwise ask where) and write the answers in its `team/rules.md` (from the rule card in `templates.md`) as **owner decisions**, in the owner's own words. Everything else the team decides for itself and writes down why.

### 2. Look at the machine

Say: "Before picking any tools, I'll look at what your computer already has, so we install as little as possible. Nothing gets installed without your yes."

Find out, by running harmless commands yourself (version checks, `where` or `command -v`), not by asking:

- the operating system and the shell you are running in;
- whether **git** is installed and has a name and email set;
- which **languages** are there (Python, Node.js, Go, .NET, Rust, ...), and which **package managers** (winget or scoop on Windows, Homebrew on macOS, the distribution's on Linux, plus pip or uv, npm, cargo ...);
- any **task runner or tool manager** (make, mise, just);
- whether the **GitHub CLI** (`gh`) or another code host's tool is installed and signed in.

Tell the owner in a few lines what you found. Then ask what the project will be written in, suggesting a language the machine already has (if it has one) that suits the problem from step 1 (for a first project, often Python or JavaScript).

**A machine with no developer tools** is a normal start. Git is the one thing the team can't work without, because it keeps every version and the checks hang off it; a language comes next. Propose installing just those two, say what each is for in a sentence, and say who does it: you, with the owner's yes, through the machine's package manager, or the owner, from the program's own download page when there is no package manager or it needs their password. If the owner can't or won't install them now, say plainly what that means (the team can plan, but can't keep tested code yet), skip to step 7: do steps 7 and 8, write the team page, the cards and the rule card from step 9 in `team/`, and stop before the first plan. Write in `team/setup-progress.md` which steps are done (1, 7 and 8), and that setup resumes at step 2 with the rest of step 9 still to do. Tell the owner how to pick it up: once git is installed, open the agent in this folder and start the setup again the same way; it carries on from `team/setup-progress.md`. Step 4 then moves the `team/` folder onto its own branch, and the reviewer reviews it all in step 9.

### 3. Pick the tools for each job

Say: "Every project gets a few automatic checks that catch mistakes. I'll pick programs for them that suit your computer." Offer to explain the checks.

Use `pipeline.md` (next to this file): the jobs, how to pick a tool for each, the common options per language, and what to do on a machine that already runs checks of its own. For each job, propose one tool with one plain sentence on why, and list what it would install. Ask for one yes to the whole list, install, and write the choices in `team/tools.md`. If something can't be installed, say so plainly and pick another option; `pipeline.md` says how a fallback must behave.

For a Python project where mise installs, `examples/python-mise-uv/` already does all of this: offer it as the default, and copy it as the starting point.

### 4. Turn the project folder into a git repository

Say: "Next I'll turn this folder into a git repository, so every version of every file is kept." Offer to explain git, then, in the project folder:

1. `git init -b main`, and set git's name and email if they are missing.
2. Add to the `.gitignore` (or write one) `/team/` and `/.team-setup/`, so the team's documents never land on `main`.
3. Add the jobs, a `doctor` and the git hooks (in `.githooks/`), and make the first commit on `main`.
4. Run `doctor --fix`, which turns the hooks on (`git config core.hooksPath .githooks`) and sets `git config merge.ff false` and `git config pull.ff only`. Turning them on after the first commit means the first commit doesn't need tests that don't exist yet.

Tell them in one line that `doctor --fix` is the command to run whenever something seems broken.

Then give the team's documents their own branch, as "Where the team's documents live" below describes, and tell the owner where things are now in two lines: "Your code lives on the `main` branch. The team's notes (rules, members, state) live on their own branch called `team`, which you see as the `team/` folder." Offer to explain why.

### 5. Tests, and the checks at work

Say: "Now a tiny piece of code with tests, so you can see the checks catch a mistake." Offer to explain tests and the checks. Set the checks to run at three moments: after each edit the agent runs `fmt <file>` and `lint <file>`; before each commit git runs `check` and `audit`, and a failure stops the commit; before each merge into `main` git runs them again; on each pull request the code host runs the same checks. The `pre-commit` hook also refuses commits made straight on `main`, so every change goes on a branch first (`pipeline.md` has the details).

Write one small piece of example code with its tests on a branch (`git switch -c first-code`), run `check` with the owner watching, and show the green result. Then break a test on purpose, show it fail, and put it back: seeing a red check once makes the rest make sense. Commit, then merge it into `main` (`git switch main`, `git merge --no-edit first-code`, `git branch -d first-code`) so the owner sees the checks run again.

### 6. Put it online (if the owner wants a code host)

Ask whether they'd like the project online on a code host such as GitHub, and offer to explain what that gives them. If yes, help the owner create an account if they want one (they sign up themselves), create an empty repository (private is a fine default), connect it, push both branches (`git push -u origin main` and `git -C team push -u origin team`), and add the CI workflow for the chosen jobs on a branch, with the project's first pull request. Show the check running there, then merge it. Optional, and the owner's call: make the check required, so nothing can merge while it is red. Without a code host the git hooks are the gate, and the team works on local branches.

### 7. Pick the team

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

### 8. A theme, if the owner wants one

Ask: "Would you like the team to have a theme, like night animals, fish or robots, or keep it plain and professional?" Default: plain. If the owner already said ("keep it professional"), don't ask: say which you're doing in one line. Offer a PO tip only if they ask; this one is theirs to pick for fun, not a decision about the project.

**Plain:** each member is named by its role (Lead, Developer 1, Developer 2, Reviewer; a specialist by its field, such as Geometry Specialist), and writes in a clear, direct, professional voice. The team takes the project's name ("Support Inbox team"). No naming agents are needed: write the cards in step 9.

**Themed:** each member gets a figure from the theme (a moth, a pufferfish, a welding robot) and a name, written in words, with no emoji, and a voice that fits the theme, light and never at anyone's expense. Say why they pick alone, in a sentence: "Agents copy each other's names, so each member picks its own figure first, alone, and only then its name." For each member, one at a time:

1. **Start a fresh agent** with only the naming brief from `templates.md` (the theme, its role, what the role does). Start it somewhere that holds no team files and loads no project instructions: an empty folder, no file or tool access if you can, because a project's instruction files often name its members. If that isn't possible, tell it to read nothing until it has written its figure and name. Don't suggest figures or names, and give no examples.
2. **It picks its figure first** and writes it down, with one line on why it suits the role.
3. **Then it picks its name**, inspired by its figure and role.
4. **Then compare.** You (the agent running this setup) check the pick against the members already named; HR does this once it exists. Figures and names must be unique. On a clash, the newer member picks again, shown only the taken figures, not the names.
5. **Record the pick as made** on its card. Nobody renames a member but the member itself.

Show the owner each new member as it arrives. If you couldn't start fresh agents and named the members yourself, say so, because the names weren't picked independently. Then offer the owner a team name in the theme, or two to choose from. Later hires pick the same way, in the team's theme. The owner can add a theme, or drop one, any time later: the members pick (or drop) their names then, and the cards and team page change by pull request.

### 9. Write the team documents and the first plan

In the project's `team/` folder, from `templates.md`: the team page with its role table (`team/README.md`), one card per member (`team/members/`, from step 8), the rule card (`team/rules.md`, started in step 1), the tools file (`team/tools.md`, from step 3), the state file (`team/state.md`), a `team/plans/` folder for plans and, if there is no code host, a `team/tasks/` folder for task issues. Copy the kit's `templates.md` to `team/templates.md`, so the team has its own templates and can change them (on a plain team, leave out the naming brief and the clash re-pick). Add an `AGENTS.md` at the top of the project pointing at `team/rules.md` and at the `agent-team-work` skill, with the kit's path if the skills aren't installed (`templates.md` has it), and, for agents that read a different file, a one-line pointer to it (for example a `CLAUDE.md` containing `@AGENTS.md`).

Until now, setup has written the team's documents straight to `team`. Commit the rest on two branches: the team documents on a branch off `team` (commit the setup progress to `team` first, then from inside `team/`: `git switch -c team-setup`), and `AGENTS.md` (and `CLAUDE.md`) on a branch off `main`. Open a pull request for each, against `team` and against `main` (or, with no code host, ask the reviewer to review both branches), and let the reviewer review them. The reviewer also reads in full everything setup already put on `team`, and any fixes go on `team-setup`: the team's first reviewed pull requests are its own setup, which shows the owner the whole loop once.

Finally the lead writes the first small plan in `team/plans/`, headed by the pre-Go checklist from `templates.md`, the reviewer passes it, and the owner says "Go". Before they answer, offer a PO tip on reading a plan. From here, use `agent-team-work`. Tell the owner in one line that they can ask the team anything, any time, including "how should I answer this as the PO?".

## Where the team's documents live

The team's documents (`team/`: rules, cards, tools, templates, state, plans, handover notes, setup progress) live on their own branch, `team`, which shares no history with `main`. It is checked out as the `team/` folder inside the project (a git worktree), and `main` ignores that folder. So the code's history stays about the code, the team's notes can change without touching it, and every path in this kit (`team/rules.md` and so on) still works.

Set it up in step 4, after the first commit on `main` (whose `.gitignore` already ignores `/team/`), from the project folder:

In a POSIX shell (on Windows, Git Bash, which comes with git):

```sh
mv team .team-setup                  # set aside what steps 1 to 3 wrote
git worktree add --detach team       # a second checkout, in the team/ folder
git -C team checkout --orphan team   # a new branch with no history
git -C team rm -rfq .                # empty it
cp -r .team-setup/. team/ && rm -rf .team-setup
git -C team add -A && git -C team commit -m "Start the team's documents"
```

After that:

- **Commit team documents from inside `team/`** (or with `git -C team ...`): those commits go to the `team` branch.
- **Working notes go straight on:** the state file, handover notes, a task's Status section and the setup progress are committed and pushed directly to `team`.
- **Rules, cards, the team page, the tools file, the templates and each plan go past the reviewer** like any change: on a branch off `team`, with a pull request against `team` when there's a code host.
- **No checks run there.** The git hooks and CI belong to `main`, and the `team` branch holds only documents. Never put a password or key in a team document.
- **A new copy of the project** (cloned on another computer) gets the folder back with `git fetch origin team` and `git worktree add team team`. `AGENTS.md` on `main` says so.
- **If the owner would rather keep it simple**, `team/` can live on `main` instead: skip the branch, drop `/team/` from `.gitignore`, and commit it with the code. Then the working notes go on a branch and get merged like everything else, because the hooks keep commits off `main`.

Tell the owner where they are whenever it matters ("I've saved that to the team's notes, on the `team` branch"), so the two branches never surprise them.

## Explanations to offer

Use these only when the owner says yes to an explanation, in your own words, two or three sentences at most. Then ask if they'd like more or want to keep going.

- **Repository:** a project folder whose history git keeps, so any earlier version can be brought back.
- **Commit:** a saved snapshot with a short note on what changed and why. Small commits are easy to understand and to undo.
- **Branch:** a separate line of work. `main` is the version that works; each change is made on its own branch, then merged in.
- **Pull request (PR):** a request to merge a branch. It shows the changes, runs the checks, and is where the reviewer says yes or no.
- **Merge:** the moment a change joins the main version.
- **Push and pull:** sending your commits to the code host, and fetching other people's.
- **Test:** a small program that runs a piece of your code and checks the answer, like `assert greet("Sam") == "Hello, Sam!"`. A change that breaks something old gets caught in seconds instead of weeks later.
- **Coverage:** the share of the code the tests run. The project fails below a floor (80 % is a good start), so new code comes with tests.
- **Format and lint:** formatting makes the code look the same everywhere; linting spots likely mistakes without running the code.
- **Secret scan:** stops passwords and keys from being saved into the project.
- **The git hooks:** git runs the checks before each commit and each merge into `main`, and a failing check stops it. They also keep work off `main` until it's merged.
- **Code host and CI:** a code host such as GitHub keeps the project online, shows pull requests, and runs the checks on its own machines on every pull request (continuous integration). That's the gate nobody can skip.
- **The `team` branch:** a separate line of history just for the team's notes, shown as the `team/` folder, so the code's history stays about the code.
- **doctor:** checks the setup; `doctor --fix` sets up whatever is missing. The one command to run when something seems broken.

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
