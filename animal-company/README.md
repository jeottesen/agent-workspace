# Animal company kit

Run a small software team made of AI agents, where every member is an animal with a job: a lead who plans, a developer who writes the code, a reviewer who checks everything, and more as you need them. You're the boss, called the **product owner**: you say what to build, and the team works out how, with tested code and a few automatic checks.

The kit does two things:

1. **Sets up a team and a project**, as a guided conversation: your agent asks you one question at a time, looks at what your computer already has, explains each step in plain words, and does the setup with you.
2. **Helps the team work in the project afterwards:** plans, tasks, reviews, tests and handovers.

You don't need to know git or testing first. The setup explains both as it goes, and there's a short version of each below.

## What you need

- **An AI coding agent** that can read and write files and run commands on your computer (a terminal-based coding agent, or a coding agent in your editor). The kit isn't tied to one.
- **A computer** running Windows, macOS or Linux.
- **Optional:** a free GitHub account (or another code host such as GitLab), if you want your project online with automatic checks on every change. You can add it later.

That's it. You don't install anything else up front: the setup checks what your computer has and asks before installing anything.

## Get the kit

Download it to your computer: on the kit's page on GitHub, press **Code**, then **Download ZIP**, and unzip it somewhere you'll find again (or, if you have git, `git clone` it). Everything the kit needs is in the folder that holds this README.

The kit's skills are the two folders in `skills/`. A skill is a set of instructions your agent loads when it needs them.

- **If your agent supports skills** (folders with a `SKILL.md` file), copy both folders into its skills folder, or simply ask your agent: "copy the two folders in `<path to this kit>/skills` into your skills folder". For example, Claude Code reads skills from the `.claude/skills/` folder in your home folder (it's a hidden folder, which is why asking the agent is easier).
- **If it doesn't,** leave the kit where it is, and tell the agent where it is when you start (see the next step).

## Start the guided setup

Make an empty folder for your project, open your agent in it, and say:

> Use the animal-company-setup skill to set up a new animal company with me.

or, without skills:

> Read `<path to this kit>/skills/animal-company-setup/SKILL.md` and guide me through it.

The setup will ask what you want to build, look at your computer, pick tools that fit it, set up the project, show you a test passing and failing, help each team member pick its animal and name, and finish with the team's first plan for you to approve. Answer its questions, and say "yes" to its suggestions whenever you don't mind. You can stop at any point and pick it up later.

When the team is working, read [your guide as product owner](po-guide.md): one page on what you decide and what you leave to the team.

## Git in two minutes

**git** keeps every version of every file in your project, so you can always see what changed and go back.

- A **repository** ("repo") is your project folder plus its history.
- A **commit** is a saved snapshot with a short note on what changed. Lots of small commits are better than one big one.
- A **branch** is a separate copy to work on. `main` is the version that works; each change is made on its own branch, so a half-finished change never breaks `main`.
- A **pull request** (PR) asks to merge a branch into `main`. It shows exactly what changed, runs the checks, and is where the reviewer says yes or no.
- **Push** sends your commits to the code host; **pull** fetches other people's.

Your agents do the git work. You mostly read pull requests and say yes or no to plans.

## Tests in two minutes

A **test** is a tiny program that runs a piece of your code and checks the answer:

```python
def test_greets_by_name():
    assert greet("Sam") == "Hello, Sam!"
```

If someone later breaks `greet`, this test fails within seconds, long before you would have noticed. The team writes tests with every change, and a project fails its checks when too little of the code is tested (**coverage**; 80 % is a good start).

## The automatic checks

Every project gets the same few checks, whatever language it's written in. Your setup picks the programs that do them on your computer:

- **Format:** makes all the code look the same.
- **Lint:** spots likely mistakes without running the code.
- **Test:** runs the tests and checks coverage.
- **Secret scan:** stops passwords and keys from ever being saved into the project.

They run at three moments: after the agent edits a file, before every commit (git runs them, and a failing check stops the commit), and on every pull request on the code host (CI, for "continuous integration"). If a check fails, the team fixes it; nobody skips it. More detail: [the pipeline guide](skills/animal-company-setup/pipeline.md).

## What's in the kit

| file | for |
|---|---|
| `po-guide.md` | you: your side of the work as product owner |
| `skills/animal-company-setup/` | the guided setup, with templates for every team document, the pipeline guide and a worked example project |
| `skills/animal-company-work/` | how the team works day to day |

## Words you'll hear

- **Owner / product owner (PO):** you. You decide what to build and when it's finished.
- **Lead:** the team member who plans and reports to you.
- **Reviewer:** the member who checks every change and plan before you see it.
- **Card:** a member's one-page identity (animal, name, role, voice), so it can be restarted in a new session and still be itself.
- **Task issue:** one piece of work, written down with its goal and what "done" means.
- **Merge:** a change joining the main version of the project.
- **CI:** the checks the code host runs on every pull request.
