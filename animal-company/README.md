# Animal company kit

Run a small software team made of AI agents, where every member is an animal with a job: a lead who plans, a developer who writes the code, a reviewer who checks everything, and more as you need them. You're the boss, the **product owner**: you say what to build, and the team works out how.

You don't need to know git or testing. Your agent sets everything up with you in a chat, and offers to explain anything along the way.

## What you need

- **An AI coding agent** that can read and write files and run commands on your computer. The kit isn't tied to one.
- **A computer** running Windows, macOS or Linux. Nothing else up front: the setup checks what you have and asks before installing anything.

## Start

1. **Get the kit.** On the kit's GitHub page, press **Code**, then **Download ZIP**, and unzip it somewhere you'll keep it (your projects point to it there).
2. **Make an empty folder** for your project and open your agent in it.
3. **Say:**

   > Read `<path to this kit>/skills/animal-company-setup/SKILL.md` and set up an animal company with me.

That's it. The agent asks one question at a time, suggests an answer you can just say yes to, and does the work. Whenever something's new, it asks whether you'd like it explained or would rather keep going. Ask it anything, any time: "what's a pull request?", "how should I answer this as the PO?", "why do we need tests?"

Once the team is set up, keep talking to it in the same way. The setup leaves a note in your project that tells your agent how the team works, so next time just open your agent in the project folder and say what you'd like to do.

**Tip:** if your agent supports skills (folders with a `SKILL.md` file), ask it to copy the two folders in `skills/` into its own skills folder, so it finds them on its own next time. Then you can just say "set up an animal company with me".

## What's in the kit

| folder | for |
|---|---|
| `skills/animal-company-setup/` | the guided setup, with templates for the team's documents, a guide to the automatic checks, and a worked example project |
| `skills/animal-company-work/` | how the team works day to day, and the product owner tips your agent offers you |
