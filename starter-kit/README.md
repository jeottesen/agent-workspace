# Starter kit

Skills that set up a small team of AI agents for a longer project with several parts: **code** (a repository with tests and a pipeline, say a small web app with a backend, a frontend and a deploy pipeline) or kept in **Google Docs** (say a home renovation plan: budget, schedule and contractors). You are the product owner: you decide what to build and when it's good enough; the team decides how.

**Why a team:** it keeps each part on track. One agent gets deep into one part, say the backend, and when it comes back to another, the frontend, it has lost the thread and forgets something. A team keeps each part's thread: the lead keeps the plan and a state file, each task gets a written brief, and a reviewer checks the work against that brief before you see it. A team uses more agent usage than one agent; in return it keeps track better.

## Start

1. **Get the kit.** On the repository's GitHub page, press **Code**, then **Download ZIP**, and unzip it somewhere you'll keep it. The kit is the `starter-kit` folder inside.
2. **Open your agent** in your project's folder, or an empty one (any agent that can read and write files and run commands; for Google Docs, one with a Google Drive connector).
3. **Say:**

   > Read `<path to this kit>/skills/agent-team/SKILL.md`. I want to build a small web app for my book club: a reading list, a vote on the next book, and reminders.

   Or: "...I want to plan our kitchen renovation in Google Docs." For just a code project with tests, no team, point it at `skills/new-repo/SKILL.md` instead.

If your agent supports skills (folders with a `SKILL.md`), copy the folders in `skills/` into its skills folder, and it finds them on its own. If you use Claude, you can instead install these and the repository's coding standards in one go, as a plugin: the [main README](../README.md#installing-in-claude-as-a-plugin) shows how.

Later, open your agent and say what you'd like. The project's `AGENTS.md`, or the team page in the Docs folder, tells it how to work there.

## The parts

| skill | does |
|---|---|
| `machine-setup` | code only: checks your computer for git and a language, and installs only what's missing, with your yes |
| `new-repo` | code only: git, tests and automatic checks, optionally on GitHub with CI; a tested Python example |
| `agent-team` | sets up the team: a lead, developers, a reviewer, specialists; plain or themed; code or Google Docs |
| `team-work` | how the team plans, works, reviews and hands over, day to day |
| `evals/` | fixed test cases for the kit, run the same way after every change; don't show them to an agent being tested |
