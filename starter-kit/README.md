# Starter kit

Skills that help an AI agent work out what you actually need, then set up only that: an answer, an app or tool you already have, a small script, a tested project, or a small team of AI agents, working in documents or in code.

Start with the problem, in your own words: "I want a workout plan I'll actually stick to", "I can't keep track of which dogs I've walked", "I have an Arduino car kit and no idea what it's doing". The agent talks it through with you: what you've tried, what you already have (the apps and integrations it can see, your hardware, your code), and whether you want a better routine or something built. Then it offers what fits, easiest first, and builds the one you pick. A bigger option, such as a team, is offered only when it helps, with why and what it costs.

You don't need to know git or testing, or have any developer tools. The agent asks before installing anything or changing your apps, and offers to explain anything new.

## Start

1. **Get the kit.** On the kit's GitHub page, press **Code**, then **Download ZIP**, and unzip it somewhere you'll keep it.
2. **Open your agent** in an empty folder (any agent that can read and write files and run commands, on Windows, macOS or Linux).
3. **Say:**

   > Read `<path to this kit>/skills/start-here/SKILL.md`. I can't keep track of which dogs I've walked and when.

   If you already know exactly what you want ("set up a Python project with checks"), say that instead, and it gets on with it.

If your agent supports skills (folders with a `SKILL.md`), ask it to copy the folders in `skills/` into its own skills folder. Then it finds them on its own.

Next time, open your agent in the project folder and say what you'd like. If the kit set up a project, its `AGENTS.md` tells the agent how to work there.

## The parts

Each part works alone, so you can start any of them by name.

| skill | does |
|---|---|
| `start-here` | talks your problem through and offers what fits, using what you have |
| `machine-setup` | gets your computer ready: git, a language, a board's tools; only what's missing |
| `new-repo` | puts new or existing code in a project with git, tests and automatic checks; a tested Python example |
| `agent-team` | sets up a team of AI agents, in documents or code: a lead, helpers, a reviewer, specialists; plain or themed |
| `team-work` | how the team plans, works, reviews and hands over, day to day |
